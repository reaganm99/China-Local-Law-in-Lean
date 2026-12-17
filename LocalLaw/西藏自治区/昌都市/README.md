# 昌都市地方性法规

[返回西藏自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 364 / 364 个可计条号，其中 356 条涉及具体规则，另有 8 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [昌都市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1)

索引公布日 2025-05-30，施行日 2025-06-01。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规以及其他相关立法活动，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](昌都市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本条例适用于市人大及其常委会的有关地方立法活动 -/
inductive LegislativeActor where
  | congress | standingCommittee | other
  deriving DecidableEq
inductive LegislativeActivity where
  | enact | amend | repeal | interpret | relatedLegislation | unrelated
  deriving DecidableEq
def legislationCovered (actor : LegislativeActor) (activity : LegislativeActivity) : Bool :=
  actor != .other && activity != .unrelated
theorem committeeInterpretationCovered : legislationCovered .standingCommittee .interpret = true := by decide
example : legislationCovered .congress .repeal = true := by decide
example : legislationCovered .other .enact = false := by decide
```

</details>

> 第二十三条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以根据市人民代表大会及其常务委员会审议时提出的意见进行修改后，按照本条例规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程。

[第 23 条 · 未获通过的法规案 · 查看 Lean 形式化](昌都市地方立法条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过的法规案。提案人认为必须制定时，可依审议意见修改并按程序重新提出，议程由有权会议决定 -/
def mayResubmit (failedVote consideredNecessary revisedForReview followedProcedure : Bool) : Bool :=
  failedVote && consideredNecessary && revisedForReview && followedProcedure
inductive AgendaAuthority where
  | presidium | chairpersonsMeeting | proposer
  deriving DecidableEq
def mayDecideAgenda (authority : AgendaAuthority) : Bool := authority != .proposer
theorem properProcedureRequired (failed necessary revised : Bool) :
    mayResubmit failed necessary revised false = false := by simp [mayResubmit]
example : mayResubmit true true true true = true := by decide
example : mayResubmit true true false true = false := by decide
example : mayDecideAgenda .presidium = true := by decide
example : mayDecideAgenda .proposer = false := by decide
```

</details>

### [昌都市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787)

索引公布日 2020-09-30，施行日 2020-12-01。

> 第一条　为了促进昌都市城市绿化事业的发展，改善生态环境、美化生活环境、增进人民身心健康，根据《中华人民共和国城乡规划法》《城市绿化条例》等法律法规,结合本市实际制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](昌都市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举本条例旨在实现的目标 -/
inductive GreeningPurpose where
  | developUrbanGreening | improveEcology | beautifyLivingEnvironment | improveHealth | regulateTax
  deriving DecidableEq
def isGreeningPurpose (purpose : GreeningPurpose) : Bool :=
  purpose != .regulateTax
theorem ecologicalImprovementIsPurpose : isGreeningPurpose .improveEcology = true := by decide
example : isGreeningPurpose .improveHealth = true := by decide
example : isGreeningPurpose .regulateTax = false := by decide
```

</details>

> 第三十二条　百年以上树龄的树木，稀有、珍贵树木，具有历史价值或重要纪念意义的树木，均属古树名木。
> 五十年至一百年树龄的树木属于古树后续资源。

[第 32 条 · 古树名木及后续资源 · 查看 Lean 形式化](昌都市城市绿化条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木及后续资源。按树龄与特殊价值区分保护对象 -/
def ancientOrNotableTree (age : Nat) (rare precious historical commemorative : Bool) : Bool :=
  decide (100 ≤ age) || rare || precious || historical || commemorative
def futureAncientTree (age : Nat) : Bool := decide (50 ≤ age ∧ age ≤ 100)
theorem centenarianTreeQualifies (age : Nat) (h : 100 ≤ age) :
    ancientOrNotableTree age false false false false = true := by
  simp [ancientOrNotableTree, h]
example : futureAncientTree 50 = true := by decide
example : futureAncientTree 49 = false := by decide
example : ancientOrNotableTree 20 false false true false = true := by decide
example : ancientOrNotableTree 99 false false false false = false := by decide
```

</details>

### [昌都市市容环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b)

索引公布日 2021-04-02，施行日 2021-06-01。

> 第七条　公安、交通运输、住建、水利、自然资源、生态环境、市场监督管理、卫生健康、林业和草原、防疫、编译等部门应当按照各自职责，做好市容环境卫生管理工作。

[第 7 条 · 列明部门的职责分工 · 查看 Lean 形式化](昌都市市容环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明部门的职责分工。本条列明的部门应按照各自职责开展市容环境卫生管理。 -/
def hasSanitationManagementDuty (listedDepartment assignedFunction : Bool) : Bool :=
  listedDepartment && assignedFunction

theorem assignedFunctionRequired :
    hasSanitationManagementDuty true false = false := by decide

example : hasSanitationManagementDuty true true = true := by decide
example : hasSanitationManagementDuty false true = false := by decide
```

</details>

> 第三十六条　在公共场所禁止以下行为：
> （一）随地吐痰、便溺；
> （二）乱丢瓜果皮核、烟蒂、纸屑、口香糖、包装物等废弃物；
> （三）乱倒垃圾、污水、粪便等；
> （四）在露天场所或者垃圾收集容器内焚烧树叶、垃圾等；
> （五）乱丢废弃电池、荧光灯管、显示屏等有毒有害物质；
> （六）向花坛、绿化带、窖井等丢弃或者倾倒废弃物；
> （七）向河渠、湖泊等丢弃或者倾倒废弃物；
> （八）法律、法规、规章规定的其他影响市容环境卫生的行为。

[第 36 条 · 公共场所禁止事项 · 查看 Lean 形式化](昌都市市容环境卫生管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所禁止事项。公共场所实施本条所列行为，包括随地吐痰及向河渠、湖泊倾倒废弃物，触发本条禁止。 -/
inductive SanitationConduct where
  | spit | dumpIntoWater | otherListed | outsideList

def prohibitedPublicConduct (publicPlace : Bool) (conduct : SanitationConduct) : Bool :=
  publicPlace && (match conduct with
  | .spit | .dumpIntoWater | .otherListed => true
  | .outsideList => false)

theorem spittingInPublicProhibited : prohibitedPublicConduct true .spit = true := by decide

example : prohibitedPublicConduct true .dumpIntoWater = true := by decide
example : prohibitedPublicConduct false .spit = false := by decide
```

</details>

> 第三十七条　对城市生产生活垃圾逐步做到分类收集、综合利用并无害化处理。

[第 37 条 · 逐步推进的城市垃圾处理目标 · 查看 Lean 形式化](昌都市市容环境卫生管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逐步推进的城市垃圾处理目标。城市生产生活垃圾的目标包括分类收集、综合利用及无害化处理。 -/
def wasteTargetsMet (sorted utilized harmless : Bool) : Bool :=
  sorted && utilized && harmless

theorem targetRequiresComprehensiveUse : wasteTargetsMet true false true = false := by decide

example : wasteTargetsMet true true true = true := by decide
example : wasteTargetsMet false true true = false := by decide
```

</details>

> 第四十一条　工业垃圾、医用垃圾以及易燃、易爆、剧毒、放射性等有毒、有害废弃物，相关单位和个人应当按照国家有关规定妥善处置，不得混入生活垃圾收集站和垃圾消纳场所处理。

[第 41 条 · 列明废弃物的处置场所限制 · 查看 Lean 形式化](昌都市市容环境卫生管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明废弃物的处置场所限制。工业垃圾等本条列明废弃物不得混入生活垃圾收集站或垃圾消纳场所处理。 -/
inductive DisposalLocation where
  | householdCollection | wasteReceivingSite | other

def prohibitedWasteMixing (coveredWaste : Bool) (location : DisposalLocation) : Bool :=
  coveredWaste && (match location with
  | .householdCollection | .wasteReceivingSite => true
  | .other => false)

theorem industrialWasteMixingProhibited :
    prohibitedWasteMixing true .householdCollection = true := by decide

example : prohibitedWasteMixing true .wasteReceivingSite = true := by decide
example : prohibitedWasteMixing false .householdCollection = false := by decide
```

</details>

### [昌都市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3)

索引公布日 2023-12-01，施行日 2024-01-01。

> 第三十一条　对不文明行为，相关执法机关和行政执法人员可以依法采用拍照、录像、视频监控、询问笔录等方式予以取证。

[第 31 条 · 第三十一条取证权限的主体和适用条件 · 查看 Lean 形式化](昌都市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十一条取证权限的主体和适用条件。对不文明行为，相关执法机关和行政执法人员可以依法取证。将依法取证作为外部判据 -/
inductive Article31Actor where
  | relevantEnforcementAuthority
  | administrativeEnforcementOfficer
  | other

def article31MayCollect (actor : Article31Actor)
    (concernsUncivilConduct lawful : Bool) : Bool :=
  match actor with
  | .relevantEnforcementAuthority | .administrativeEnforcementOfficer =>
    concernsUncivilConduct && lawful
  | .other => false

theorem article31_coveredActorMayCollect (actor : Article31Actor)
    (covered : actor = .relevantEnforcementAuthority ∨
      actor = .administrativeEnforcementOfficer) :
    article31MayCollect actor true true = true := by
  rcases covered with rfl | rfl <;> rfl

example : article31MayCollect .administrativeEnforcementOfficer true true = true := rfl
example : article31MayCollect .relevantEnforcementAuthority true false = false := rfl
example : article31MayCollect .administrativeEnforcementOfficer false true = false := rfl
example : article31MayCollect .other true true = false := rfl
```

</details>

### [昌都市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9)

索引公布日 2025-07-28，施行日 2025-09-01。

> 第八条　下列区域为禁采区：
> （一）饮用水水源保护区、自然保护区、风景名胜区、湿地公园、森林公园、地质公园和水产种质资源保护区核心区以及其他生态保护红线规定的区域；
> （二）河道防洪工程、河道整治工程、水库枢纽、水文监测设施、水环境监测设施、涵闸以及取水、排水、水电站等工程及其附属设施的安全保护范围；
> （三）公路、桥梁、浮桥、过河电缆、管道、隧道等工程及其附属设施的安全保护范围；
> （四）河道顶冲段、险工、险段、护堤地、地质灾害危险区域；
> （五）法律法规禁止采砂的其他区域。

[第 8 条 · 生态保护类和其他依法禁止采砂区域 · 查看 Lean 形式化](昌都市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护类和其他依法禁止采砂区域。条文列出的生态保护区域及法律法规另行禁止采砂的区域属于禁采区。 -/
inductive SelectedExtractionZone where
  | drinkingWaterProtection | natureReserve | otherListedEcological | otherwiseLegallyProhibited | outsideScope

def selectedZoneProhibitsExtraction : SelectedExtractionZone → Bool
  | .drinkingWaterProtection | .natureReserve | .otherListedEcological | .otherwiseLegallyProhibited => true
  | .outsideScope => false

theorem drinkingWaterZoneProhibitsExtraction :
    selectedZoneProhibitsExtraction .drinkingWaterProtection = true := by decide

example : selectedZoneProhibitsExtraction .natureReserve = true := by decide
example : selectedZoneProhibitsExtraction .outsideScope = false := by decide
```

</details>

> 第九条　下列时段为禁采期：
> （一）主汛期；
> （二）河道水位达到或者超过防洪警戒水位时；
> （三）采砂存在明显安全隐患时；
> （四）法律法规禁止采砂的其他时段。

[第 9 条 · 禁采期的认定条件 · 查看 Lean 形式化](昌都市河道采砂管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁采期的认定条件。主汛期、河道水位达到或超过防洪警戒水位、采砂存在明显安全隐患或法律法规另行禁止，均触发禁采期。 -/
def inExtractionMoratorium (mainFloodSeason obviousHazard otherLegalBan : Bool)
    (waterLevel warningLevel : Int) : Bool :=
  mainFloodSeason || decide (warningLevel ≤ waterLevel) || obviousHazard || otherLegalBan

theorem warningLevelEqualityProhibitsExtraction (level : Int) :
    inExtractionMoratorium false false false level level = true := by
  simp [inExtractionMoratorium]

example : inExtractionMoratorium true false false 9 10 = true := by decide
example : inExtractionMoratorium false false false 9 10 = false := by decide
```

</details>

### [昌都市爱国卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b)

索引公布日 2020-09-30，施行日 2020-09-30。

> 第二条　爱国卫生工作是指以强化社会公共卫生意识，预防和控制疾病，减少危害健康因素，改善卫生环境，倡导文明卫生习惯，提高人民健康水平为目的，由政府组织，全社会参与的社会卫生活动。

[第 2 条 · 社会卫生活动的组织与参与 · 查看 Lean 形式化](昌都市爱国卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会卫生活动的组织与参与。爱国卫生工作由政府组织并有全社会参与 -/
def meetsPatrioticSanitationOrganization (governmentOrganized communityWideParticipation : Bool) : Bool :=
  governmentOrganized && communityWideParticipation
theorem governmentOrganizationRequired (participation : Bool) :
    meetsPatrioticSanitationOrganization false participation = false := by rfl
example : meetsPatrioticSanitationOrganization true true = true := by decide
example : meetsPatrioticSanitationOrganization true false = false := by decide
```

</details>

> 第九条　各级爱国卫生促进中心的主要职责是：
> （一）执行爱卫会的决议，拟订爱国卫生工作年度计划和专项工作安排并组织实施；
> （二）组织开展本辖区内环境卫生、单位和居民区卫生、村镇卫生、除病防害、农村改水改厕及健康教育等爱国卫生各项工作的督导、检查和评比；
> （三）总结交流爱国卫生工作并开展应用技术的推广工作；
> （四）组织动员社会全体成员参加爱国卫生活动和开展全民健康教育活动；
> （五）组织协调有关部门制定重大疫情、中毒事故等公共卫生突发事件的防范措施和应急对策；
> （六）组织开展消灭病媒生物的活动；
> （七）进行爱国卫生工作宣传、培训、技术指导，对各部门、各单位爱国卫生工作进行检查、考核，组织开展业务培训；
> （八）协调与自治区及各地市爱国卫生工作关系；
> （九）完成市爱卫会交办的其他爱国卫生方面的工作。

[第 9 条 · 促进中心一般行政职责 · 查看 Lean 形式化](昌都市爱国卫生管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 促进中心一般行政职责。执行决议，拟订和实施计划，并开展动员、检查考核及工作协调 -/
inductive CenterAdministrativeTask where
  | implementCommitteeDecisions | planAndImplementAnnualAndSpecialWork
  | mobilizePublic | publicityTrainingAndAssessment | coordinateAcrossRegions
  | assignedCommitteeWork | issueBusinessLicenses
  deriving DecidableEq
def centerAdministrativeResponsibility (task : CenterAdministrativeTask) : Bool :=
  task != .issueBusinessLicenses
theorem annualPlanningIsResponsibility :
    centerAdministrativeResponsibility .planAndImplementAnnualAndSpecialWork = true := by decide
example : centerAdministrativeResponsibility .mobilizePublic = true := by decide
example : centerAdministrativeResponsibility .issueBusinessLicenses = false := by decide
```

</details>

> 第十二条　本市实行以下爱国卫生制度：
> （一）每年四月爱国卫生活动月制度；
> （二）周末卫生清扫日制度；
> （三）各单位、各个体经营户、车站、停车场、建筑工地等实行"包卫生（文明）、包秩序、包绿化、包整洁、包设施""门前五包"制度；
> （四）爱国卫生义务劳动制度；
> （五）爱国卫生检查评比制度。

[第 12 条 · 活动月及周末清扫制度 · 查看 Lean 形式化](昌都市爱国卫生管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动月及周末清扫制度。每年四月为活动月并设周末卫生清扫日 -/
inductive SanitationCalendarDuty where
  | activityMonth | weekendCleaning
def sanitationCalendarApplies (duty : SanitationCalendarDuty) (month : Nat) (weekend : Bool) : Bool :=
  match duty with
  | .activityMonth => decide (month = 4)
  | .weekendCleaning => weekend && decide (1 ≤ month ∧ month ≤ 12)
theorem weekdaysDoNotTriggerWeekendCleaning (month : Nat) :
    sanitationCalendarApplies .weekendCleaning month false = false := by rfl
example : sanitationCalendarApplies .activityMonth 4 false = true := by decide
example : sanitationCalendarApplies .activityMonth 5 true = false := by decide
```

</details>

> 第十六条　禁止生产、销售、使用不符合产品安全卫生质量标准和国家禁止使用的卫生杀虫药剂和器械。

[第 16 条 · 药剂和器械的生产销售使用禁令 · 查看 Lean 形式化](昌都市爱国卫生管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 药剂和器械的生产销售使用禁令。不符合安全卫生质量标准或属国家禁用的卫生药剂器械禁止生产销售使用 -/
def nonconformingSanitationProductsProhibited (coveredSanitationProduct meetsSafetyHygieneStandards nationallyProhibited produces sells uses : Bool) : Bool :=
  coveredSanitationProduct && (!meetsSafetyHygieneStandards || nationallyProhibited) && (produces || sells || uses)

theorem nonconformingSanitationProductsProhibitedBoundary :
    nonconformingSanitationProductsProhibited true true true true true true = true ∧ nonconformingSanitationProductsProhibited true true false true true true = false := by decide

example : nonconformingSanitationProductsProhibited true true true true true true = true := by decide
example : nonconformingSanitationProductsProhibited true true false true true true = false := by decide
```

</details>

> 第三十三条　本条例所称的卫生杀灭病媒生物药剂，是指用于环境卫生，国家允许使用的原药。按一定配方制出的高效、低毒、低残留的杀灭病媒生物的药品，主要包括粉剂、乳剂、溶液、缓释剂、气雾剂、驱避剂等。

[第 33 条 · 环境卫生用途和国家许可的术语条件 · 查看 Lean 形式化](昌都市爱国卫生管理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生用途和国家许可的术语条件。卫生杀灭病媒生物药剂应具有环境卫生用途，使用国家允许的原药并符合条列产品特性 -/
def statutorySanitationProductDefinition (environmentalHygienePurpose nationallyAllowedActiveProduct meetsStatutoryEfficacyAndSafetyProfile : Bool) : Bool :=
  environmentalHygienePurpose && nationallyAllowedActiveProduct && meetsStatutoryEfficacyAndSafetyProfile

theorem statutorySanitationProductDefinitionBoundary :
    statutorySanitationProductDefinition true true true = true ∧ statutorySanitationProductDefinition true true false = false := by decide

example : statutorySanitationProductDefinition true true true = true := by decide
example : statutorySanitationProductDefinition true true false = false := by decide
```

</details>

> 第三十四条　本条例自公布之日起施行

[第 34 条 · 施行起点 · 查看 Lean 形式化](昌都市爱国卫生管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。自档案索引记载的公布日施行 -/
def sanitationAfterCommencement (yyyymmdd : Nat) : Bool := decide (20200930 ≤ yyyymmdd)
theorem sanitationRuleStartsOnPublication : sanitationAfterCommencement 20200930 = true := by decide
example : sanitationAfterCommencement 20201001 = true := by decide
example : sanitationAfterCommencement 20200929 = false := by decide
```

</details>

### [昌都市红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784)

索引公布日 2026-07-31，施行日 2026-10-01。

> 第三条　本条例所称红色资源，是指中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的，具有历史价值、纪念意义、教育意义的下列物质资源和精神资源：
> （一）重要机构、会议、事件、战役、战斗的旧址或者遗址；
> （二）重要人物的故居、旧居、活动地或者墓地；
> （三）烈士陵园和纪念堂馆、雕塑、广场等纪念设施或者场所；
> （四）重要档案、文献、手稿、实物、声像资料；
> （五）具有重要影响的口述记忆、回忆录；
> （六）其他需要保护传承的物质资源和精神资源。

[第 3 条 · 红色资源的构成 · 查看 Lean 形式化](昌都市红色资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源的构成。资源在所列历史阶段由党领导各族人民形成并具备法定价值及类型 -/
inductive RedResourceKind where
  | site | significantPersonPlace | memorial | archiveOrArtifact | oralHistoryOrMemoir
  | otherRequiringPreservation | other
  deriving DecidableEq
def qualifiesAsRedResource (statutoryPeriod producedUnderPartyLeadership hasStatutoryValue : Bool)
    (kind : RedResourceKind) : Bool :=
  statutoryPeriod && producedUnderPartyLeadership && hasStatutoryValue && (kind != .other)
theorem statutoryValueRequired (period leadership : Bool) (kind : RedResourceKind) :
    qualifiesAsRedResource period leadership false kind = false := by
  simp [qualifiesAsRedResource]
example : qualifiesAsRedResource true true true .archiveOrArtifact = true := by decide
example : qualifiesAsRedResource true true true .other = false := by decide
```

</details>

> 第三十一条　国家机关、人民团体、企业事业单位、基层群众性自治组织等，根据实际在“七一”、国庆节、建军节、西藏百万农奴解放纪念日等重要节点，组织开展红色宣传教育活动。

[第 31 条 · 重要节点的宣传教育 · 查看 Lean 形式化](昌都市红色资源保护传承条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要节点的宣传教育。所列机关团体和组织结合实际在重要节点开展宣传教育 -/
inductive EducationOccasion where
  | julyFirst | nationalDay | armyDay | emancipationCommemoration | otherImportant | ordinary
  deriving DecidableEq
def redEducationRequired (coveredOrganization appropriate : Bool) (occasion : EducationOccasion) : Bool :=
  coveredOrganization && appropriate && (occasion != .ordinary)
theorem nationalDayEducationCovered : redEducationRequired true true .nationalDay = true := by decide
example : redEducationRequired true true .julyFirst = true := by decide
example : redEducationRequired true true .ordinary = false := by decide
```

</details>

> 第三十二条　档案馆、博物馆、纪念馆、图书馆等收藏研究单位，结合公众需求开展专题展览、公益讲座、媒体宣传、阅读推广等活动。
> 具备开放条件的不可移动红色资源按照有关规定，免费或者优惠向公众开放。

[第 32 条 · 不可移动红色资源开放 · 查看 Lean 形式化](昌都市红色资源保护传承条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动红色资源开放。具备开放条件的不可移动红色资源按有关规定向公众免费或优惠开放 -/
def requiresReducedOrFreeAccess (immovable readyToOpen : Bool) : Bool := immovable && readyToOpen
def meetsPublicAccessPrice (free discounted : Bool) : Bool := free || discounted
theorem eligibleImmovableResourceHasAccessRule :
    requiresReducedOrFreeAccess true true = true := by decide
example : meetsPublicAccessPrice false true = true := by decide
example : meetsPublicAccessPrice false false = false := by decide
example : requiresReducedOrFreeAccess true false = false := by decide
```

</details>

> 第三十七条　本条例自2026年10月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [昌都市芒康盐井古盐田保护条例](https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477)

索引公布日 2023-04-08，施行日 2023-06-01。

> 第七条　芒康盐井古盐田保护区域分为保护范围和建设控制地带。
> 芒康盐井古盐田保护范围包括盐井盐田和盐民旧居，占地面积42.74公顷，建控高度12米。盐井盐田包括纳西村盐田（溪同卡盐田）、上盐井村盐田（色曲龙—雅卡盐田）背靠山体内脊线以外5米，加达盐田背靠山体约海拔2305米等高线，以及纳西村盐田（溪同卡盐田）、上盐井村盐田（色曲龙—雅卡盐田）、加达盐田及澜沧江水域，面积41.3公顷；盐民旧居包括现盐民旧居及水磨集中区域，占地面积1.44公顷。
> 芒康盐井古盐田建设控制地带为北至加达盐田保护范围南界，东至澜沧江西岸（枯水季节），南至加达村所在台地南缘，西至现加达村所在台地东缘，占地面积8.17公顷，建控高度12米。

[第 7 条 · 保护范围及建设控制地带的建控高度 · 查看 Lean 形式化](昌都市芒康盐井古盐田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围及建设控制地带的建控高度。两类区域均设十二米建控高度。 -/
inductive SaltHeritageZone where
  | protectedArea | constructionControl

def saltHeritageHeightLimit : SaltHeritageZone → Nat
  | .protectedArea | .constructionControl => 12

theorem zonesShareHeightLimit :
    saltHeritageHeightLimit .protectedArea = saltHeritageHeightLimit .constructionControl := by decide

example : saltHeritageHeightLimit .protectedArea ≤ 12 := by decide
example : ¬ 13 ≤ saltHeritageHeightLimit .constructionControl := by decide
```

</details>

> 第九条　在芒康盐井古盐田保护范围内，禁止从事下列活动：
> （一）擅自进行建设工程或者爆破、钻探、挖掘等作业；
> （二）采沙、采石、开荒、伐木等；
> （三）损毁芒康盐井古盐田供水、供电、消防、监控等设施；
> （四）存放易燃、易爆、易腐蚀等危及芒康盐井古盐田安全的物品；
> （五）倾倒、焚烧垃圾，排放废水、废气、废渣和其他污染物；
> （六）违规设置广告牌；
> （七）其他可能影响芒康盐井古盐田安全及其环境的。

[第 9 条 · 保护范围内的采沙、违规广告牌等禁止事项 · 查看 Lean 形式化](昌都市芒康盐井古盐田保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的采沙、违规广告牌等禁止事项。在保护范围内采沙、采石、开荒、伐木或违规设置广告牌，触发本条禁止。 -/
inductive SelectedSaltHeritageConduct where
  | sandRemoval | stoneExtraction | landClearing | logging | unlawfulBillboard | other

def selectedConductProhibited (protectedArea : Bool) (conduct : SelectedSaltHeritageConduct) : Bool :=
  protectedArea && (match conduct with
  | .sandRemoval | .stoneExtraction | .landClearing | .logging | .unlawfulBillboard => true
  | .other => false)

theorem sandRemovalInProtectedAreaProhibited :
    selectedConductProhibited true .sandRemoval = true := by decide

example : selectedConductProhibited true .unlawfulBillboard = true := by decide
example : selectedConductProhibited false .sandRemoval = false := by decide
```

</details>

> 第十四条　芒康盐井古盐田保护范围内的消防通道、机动车道和参观路线应当保持畅通，任何单位和个人不得堵塞和侵占。

[第 14 条 · 保护范围内机动车道及参观路线的通行 · 查看 Lean 形式化](昌都市芒康盐井古盐田保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内机动车道及参观路线的通行。在保护范围内堵塞或者侵占机动车道或参观路线，触发本条禁止。 -/
inductive PublicSaltHeritageRoute where
  | motorVehicle | visitor | other

def prohibitedRouteInterference (protectedArea : Bool) (route : PublicSaltHeritageRoute)
    (blocked occupied : Bool) : Bool :=
  protectedArea && (blocked || occupied) && (match route with
  | .motorVehicle | .visitor => true
  | .other => false)

theorem visitorRouteObstructionProhibited :
    prohibitedRouteInterference true .visitor true false = true := by decide

example : prohibitedRouteInterference true .motorVehicle false true = true := by decide
example : prohibitedRouteInterference true .visitor false false = false := by decide
```

</details>

### [昌都市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f)

索引公布日 2025-07-28，施行日 2025-09-01。

> 第三条　饮用水水源地根据供水规模分为集中式饮用水水源地和分散式饮用水水源地。
> 集中式饮用水水源地，是指进入输水管网送到用户和具有一定供水规模的在用、备用和规划水源地。
> 分散式饮用水水源地，是指供水小于一定规模的在用、备用和规划水源地。

[第 3 条 · 集中式饮用水水源地的分类条件 · 查看 Lean 形式化](昌都市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式饮用水水源地的分类条件。在用、备用和规划水源地进入输水管网送到用户且达到一定供水规模时，满足集中式分类条件。 -/
def isCentralized (deliveredByNetwork meetsScale : Bool) : Bool :=
  deliveredByNetwork && meetsScale

theorem centralizedRequiresDelivery :
    isCentralized false true = false := by decide

example : isCentralized true true = true := by decide
example : isCentralized true false = false := by decide
```

</details>

> 第十八条　市、县（区）人民政府水行政主管部门在分散式饮用水水源保护范围内采取必要的保护和污染防治措施：
> （一）河流、湖库型水源，取水点应当尽量靠近河流中泓线、湖库中心或者距离河岸、湖边较远的地方；
> （二）采用相对封闭的水井；
> （三）在泉水水源附近建设引泉池，设立人畜分离的饮水模式。

[第 18 条 · 分散式饮用水水源保护范围内的行政职责 · 查看 Lean 形式化](昌都市饮用水水源地保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分散式饮用水水源保护范围内的行政职责。在该保护范围内，市和县（区）人民政府水行政主管部门承担保护和污染防治职责。 -/
inductive WaterAuthorityLevel where
  | city | countyOrDistrict | other
  deriving DecidableEq

def hasDispersedProtectionDuty (level : WaterAuthorityLevel) (withinArea : Bool) : Bool :=
  withinArea && (decide (level = .city) || decide (level = .countyOrDistrict))

theorem cityWaterAuthorityInScope :
    hasDispersedProtectionDuty .city true = true := by decide

example : hasDispersedProtectionDuty .countyOrDistrict true = true := by decide
example : hasDispersedProtectionDuty .countyOrDistrict false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [昌都市地方立法条例](原文/昌都市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](昌都市地方立法条例.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 12 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 13 条 · 协调关系核对](条文补录2701.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 明确事项核对](条文补录3001.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 17 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 19 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 20 条 · 办理程度核对](条文补录2501.lean#L26) · [第 21 条 · 分句条件义务](条文补录601.lean#L14) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [23](昌都市地方立法条例.lean#L28) · [第 24 条 · 办理程度核对](条文补录2501.lean#L39) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 26 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 27 条 · 派员职责核对](条文补录2801.lean#L13) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 32 条 · 过半数](条文补录101.lean#L13) · [第 33 条 · 条件许可行为](条文补录901.lean#L12) · [第 34 条 · 条件义务](条文补录401.lean#L28) · [第 35 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 36 条 · 并列行为核对](条文补录2301.lean#L12) · [第 37 条 · 条件许可行为](条文补录901.lean#L25) · [第 38 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 39 条 · 派员职责核对](条文补录2801.lean#L26) · [第 40 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 41 条 · 条件义务](条文补录401.lean#L41) · [第 42 条 · 条件义务](条文补录401.lean#L54) · [第 43 条 · 决定审批主体](条文补录2201.lean#L12) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 过半数](条文补录101.lean#L39) · [第 46 条 · 可选办理方式](条文补录3101.lean#L26) · [第 47 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 48 条 · 义务](行为规范001.lean#L20) · [第 49 条 · 期限余量](数值规则.lean#L11) · [第 50 条 · 阶段义务](条文补录501.lean#L15) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 53 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 54 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 55 条 · 报告报送要求](条文补录2401.lean#L11) · [第 56 条 · 义务](行为规范001.lean#L24) · [第 57 条 · 条件义务](条文补录401.lean#L67) · [第 58 条 · 条件义务](条文补录401.lean#L80) · [第 59 条 · 主体许可行为](条文补录901.lean#L38) · [第 60 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 61 条 · 加强工作](条文补录1701.lean#L12) · [第 62 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 63 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 64 条 · 加强工作](条文补录1701.lean#L25) · [第 65 条 · 何时开始施行](条文补录001.lean#L14) |
| [昌都市城市绿化条例](原文/昌都市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787) | 33 | [1](昌都市城市绿化条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 组织开展活动](条文补录1701.lean#L38) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 并列行为核对](条文补录2301.lean#L26) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 9 条 · 比例下限](条文补录101.lean#L53) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 11 条 · 阶段义务](条文补录501.lean#L28) · [第 12 条 · 须事先取得批准](条文补录1301.lean#L13) · [第 13 条 · 阶段义务](条文补录501.lean#L41) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 普遍禁止](条文补录701.lean#L14) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 17 条 · 鼓励事项](条文补录1501.lean#L12) · [第 18 条 · 办理管理主体](条文补录2201.lean#L25) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L93) · [第 21 条 · 义务](行为规范001.lean#L31) · [第 22 条 · 禁止行为](条文补录001.lean#L27) · [第 23 条 · 制定编制主体](条文补录2201.lean#L38) · [第 24 条 · 义务](行为规范001.lean#L35) · [第 25 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 26 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 27 条 · 罚款区间](条文补录001.lean#L47) · [第 28 条 · 倍数罚款](条文补录101.lean#L74) · [第 29 条 · 责令事项核对](条文补录2601.lean#L12) · [第 30 条 · 罚款区间](数值规则.lean#L26) · [第 31 条 · 处分对象及认定核对](条文补录14802.lean#L11) · [32](昌都市城市绿化条例.lean#L25) · [第 33 条 · 何时开始施行](条文补录001.lean#L61) |
| [昌都市市容环境卫生管理条例](原文/昌都市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [7](昌都市市容环境卫生管理条例.lean#L11) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 9 条 · 义务](行为规范001.lean#L42) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L106) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 18 条 · 禁止](行为规范001.lean#L46) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 须事先取得批准](条文补录1301.lean#L52) · [第 21 条 · 清单义务适用](条文补录2001.lean#L27) · [第 22 条 · 分句条件义务](条文补录601.lean#L40) · [第 23 条 · 必经手续要求](条文补录3501.lean#L13) · [第 24 条 · 义务](行为规范001.lean#L50) · [第 25 条 · 义务](行为规范001.lean#L54) · [第 26 条 · 标准规范核对](条文补录1401.lean#L13) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 28 条 · 同句分段核对禁止与禁止](条文补录14804.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L58) · [第 30 条 · 阶段义务](条文补录501.lean#L54) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 32 条 · 义务](行为规范001.lean#L62) · [第 33 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 35 条 · 主语或事项与履行记录](条文补录14803.lean#L12) · [36](昌都市市容环境卫生管理条例.lean#L25) · [37](昌都市市容环境卫生管理条例.lean#L51) · [第 38 条 · 并列行为核对](条文补录2301.lean#L40) · [第 39 条 · 并列行为核对](条文补录2301.lean#L54) · [第 40 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [41](昌都市市容环境卫生管理条例.lean#L64) · [第 42 条 · 及时办理](条文补录1201.lean#L13) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 44 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 45 条 · 义务](行为规范001.lean#L66) · [第 46 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 47 条 · 标准规范核对](条文补录1401.lean#L26) · [第 48 条 · 并列行为核对](条文补录2301.lean#L68) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 50 条 · 普遍禁止](条文补录701.lean#L27) · [第 51 条 · 普遍禁止](条文补录701.lean#L40) · [第 52 条 · 义务](行为规范001.lean#L70) · [第 53 条 · 义务](行为规范001.lean#L74) · [第 54 条 · 义务](行为规范001.lean#L78) · [第 55 条 · 义务](行为规范001.lean#L82) · [第 56 条 · 并列行为核对](条文补录2301.lean#L82) · [第 57 条 · 义务](行为规范001.lean#L86) · [第 58 条 · 工作日数余量](条文补录001.lean#L74) · [第 59 条 · 罚款区间](条文补录001.lean#L88) · [第 60 条 · 罚款区间](条文补录001.lean#L114) · [第 61 条 · 罚款区间](数值规则.lean#L42) · [第 62 条 · 罚款区间](条文补录001.lean#L132) · [第 63 条 · 罚款区间](条文补录001.lean#L145) · [第 64 条 · 同版引条前件](条文补录10201.lean#L12) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 66 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 67 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 68 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 69 条 · 何时开始施行](条文补录14401.lean#L14) |
| [昌都市文明行为促进条例](原文/昌都市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 及时办理](条文补录1201.lean#L26) · [第 8 条 · 明示途径核对](条文补录2701.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L93) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 20 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 21 条 · 阶段禁止](条文补录501.lean#L67) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 23 条 · 加强工作](条文补录1701.lean#L51) · [第 24 条 · 义务](行为规范001.lean#L97) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 27 条 · 鼓励事项](条文补录1501.lean#L40) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 29 条 · 主体许可行为](条文补录901.lean#L51) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [31](昌都市文明行为促进条例.lean#L11) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 34 条 · 条件义务](条文补录401.lean#L119) · [第 35 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 36 条 · 何时开始施行](条文补录001.lean#L158) |
| [昌都市河道采砂管理条例](原文/昌都市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 规划方案核对](条文补录1401.lean#L39) · [第 7 条 · 分项义务](条文补录301.lean#L31) · [8](昌都市河道采砂管理条例.lean#L11) · [9](昌都市河道采砂管理条例.lean#L34) · [第 10 条 · 并列义务](条文补录401.lean#L132) · [第 11 条 · 并列行为核对](条文补录2301.lean#L96) · [第 12 条 · 分项义务](条文补录301.lean#L55) · [第 13 条 · 决定审批主体](条文补录2201.lean#L51) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 数量上限](条文补录101.lean#L92) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 19 条 · 及时办理](条文补录1201.lean#L39) · [第 20 条 · 阶段禁止](条文补录501.lean#L80) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 22 条 · 分项义务](条文补录301.lean#L78) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 26 条 · 加强工作](条文补录1701.lean#L77) · [第 27 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 29 条 · 任一情形](条文补录001.lean#L171) · [第 30 条 · 倍数罚款](条文补录101.lean#L104) · [第 31 条 · 倍数罚款](条文补录101.lean#L119) · [第 32 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 33 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L190) |
| [昌都市爱国卫生管理条例](原文/昌都市爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](昌都市爱国卫生管理条例.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 并列主体义务核对](条文补录14805.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L104) · [第 6 条 · 义务](行为规范001.lean#L108) · [第 7 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [9](昌都市爱国卫生管理条例.lean#L23) · [第 10 条 · 主语或事项与履行记录](条文补录14803.lean#L30) · [第 11 条 · 各级职责](条文补录701.lean#L66) · [12](昌都市爱国卫生管理条例.lean#L49) · [第 13 条 · 参加职责核对](条文补录2801.lean#L65) · [第 14 条 · 前件合读与履行义务](条文补录16001.lean#L11) · [第 15 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [16](昌都市爱国卫生管理条例.lean#L90) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 18 条 · 义务](行为规范001.lean#L112) · [第 19 条 · 义务](行为规范001.lean#L116) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 22 条 · 义务与禁止](条文补录601.lean#L53) · [第 23 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 24 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 25 条 · 任一情形](条文补录001.lean#L203) · [第 26 条 · 罚款区间](数值规则.lean#L55) · [第 27 条 · 限定方式与履行义务](条文补录13801.lean#L62) · [第 28 条 · 任一情形](条文补录001.lean#L218) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 两条可选路径核对](条文补录14801.lean#L11) · [第 32 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [33](昌都市爱国卫生管理条例.lean#L104) · [34](昌都市爱国卫生管理条例.lean#L70) |
| [昌都市红色资源保护传承条例](原文/昌都市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [3](昌都市红色资源保护传承条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 9 条 · 登记备案要求](条文补录2401.lean#L24) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 数量下限](条文补录101.lean#L133) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 并列公开核对](条文补录2301.lean#L110) · [第 16 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 17 条 · 立即办理](条文补录1201.lean#L65) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 19 条 · 分项义务](条文补录301.lean#L99) · [第 20 条 · 条件义务](条文补录401.lean#L158) · [第 21 条 · 禁止行为](条文补录001.lean#L233) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 23 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 26 条 · 层级履行核对](条文补录4701.lean#L28) · [第 27 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 28 条 · 加强工作](条文补录1701.lean#L90) · [第 29 条 · 及时办理](条文补录1201.lean#L78) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L27) · [31](昌都市红色资源保护传承条例.lean#L35) · [32](昌都市红色资源保护传承条例.lean#L49) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 34 条 · 罚款上限](条文补录101.lean#L148) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 36 条 · 处理依据转引核对](条文补录13701.lean#L47) · [37](施行日期.lean#L1) |
| [昌都市芒康盐井古盐田保护条例](原文/昌都市芒康盐井古盐田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 并列三项任务](条文补录1101.lean#L26) · [7](昌都市芒康盐井古盐田保护条例.lean#L11) · [第 8 条 · 普遍禁止](条文补录701.lean#L92) · [9](昌都市芒康盐井古盐田保护条例.lean#L30) · [第 10 条 · 规划方案核对](条文补录1401.lean#L65) · [第 11 条 · 制定文件](条文补录1601.lean#L103) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 13 条 · 义务](行为规范001.lean#L123) · [14](昌都市芒康盐井古盐田保护条例.lean#L56) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 适应关系核对](条文补录2701.lean#L38) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 18 条 · 规定要求核对](条文补录1401.lean#L78) · [第 19 条 · 罚款上限](条文补录101.lean#L159) · [第 20 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 22 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 23 条 · 何时开始施行](条文补录001.lean#L252) |
| [昌都市饮用水水源地保护条例](原文/昌都市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L119) · [3](昌都市饮用水水源地保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 层级履行核对](条文补录4701.lean#L43) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 8 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 9 条 · 并列三项任务](条文补录1101.lean#L39) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 11 条 · 并列时效核对](条文补录2301.lean#L124) · [第 12 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 13 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 14 条 · 制定编制主体](条文补录2201.lean#L64) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 17 条 · 普遍禁止](条文补录701.lean#L118) · [18](昌都市饮用水水源地保护条例.lean#L27) · [第 19 条 · 禁止行为](条文补录001.lean#L265) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 21 条 · 分项禁止](条文补录301.lean#L136) · [第 22 条 · 禁止行为](条文补录001.lean#L283) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 25 条 · 周期办理](条文补录1201.lean#L91) · [第 26 条 · 组织活动](条文补录1701.lean#L116) · [第 27 条 · 层级履行核对](条文补录4701.lean#L58) · [第 28 条 · 层级履行核对](条文补录4701.lean#L73) · [第 29 条 · 罚款区间](条文补录001.lean#L304) · [第 30 条 · 罚款区间](数值规则.lean#L72) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 33 条 · 何时开始施行](条文补录001.lean#L317) |
| [昌都市人民代表大会常务委员会讨论决定重大事项的规定](原文/昌都市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a6d4e0770831) | 待核 | [原文第 77 行](原文/昌都市人民代表大会常务委员会讨论决定重大事项的规定.md?plain=1#L77) · [节选 · 行为要求](条文节选.lean#L8) |
