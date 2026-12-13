# 东营市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 852 / 852 个可计条号，其中 834 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [东营市全民健身条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46)

索引公布日 2025-11-21，施行日 2026-01-01。

> 第四十八条　市、县（区）人民政府每届任期内至少向本级人民代表大会或者其常务委员会报告一次全民健身工作。

[第 48 条 · 市及县（区）政府的全民健身工作报告 · 查看 Lean 形式化](东营市全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市及县（区）政府的全民健身工作报告。每届任期内至少向本级人民代表大会或其常务委员会报告一次全民健身工作 -/
def meetsFitnessReportingDuty (reportsToSameLevelCongress reportsToItsStandingCommittee : Nat) : Bool :=
  decide (1 ≤ reportsToSameLevelCongress + reportsToItsStandingCommittee)

theorem eitherSameLevelRecipientSuffices :
    meetsFitnessReportingDuty 1 0 = true ∧ meetsFitnessReportingDuty 0 1 = true := by decide

example : meetsFitnessReportingDuty 0 0 = false := by decide
example : meetsFitnessReportingDuty 0 1 = true := by decide
example : meetsFitnessReportingDuty 2 3 = true := by decide
```

</details>

### [东营市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016)

索引公布日 2017-10-11，施行日 2018-05-01。

> 第十六条　养犬登记证每年签注一次。养犬人继续养犬的，应当在养犬登记证注明的登记有效期届满前十五日内，携带犬只及其有效的免疫证明，到公安机关或者其委托的其他行政机关办理签注手续。

[第 16 条 · 全条，涵盖年度签注频次及续养签注的适用对象、办理期间、携带事项和办理机关 · 查看 Lean 形式化](东营市养犬管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条，涵盖年度签注频次及续养签注的适用对象、办理期间、携带事项和办理机关。养犬登记证每年签注一次。继续养犬的养犬人须在登记有效期届满前十五日内，携带犬只及有效免疫证明，到公安机关或其委托的其他行政机关办理签注。以距证载届满日的整日差表示办理日期。 -/
def annualEndorsementCompliant (endorsementsInYear : Nat) : Prop :=
  endorsementsInYear = 1

theorem one_endorsement_satisfies_annual_frequency :
    annualEndorsementCompliant 1 := rfl

example : annualEndorsementCompliant 1 := rfl

example : ¬ annualEndorsementCompliant 0 := by
  unfold annualEndorsementCompliant
  decide

example : ¬ annualEndorsementCompliant 2 := by
  unfold annualEndorsementCompliant
  decide

inductive EndorsementOffice where
  | publicSecurity
  | entrustedAdministrative
  | other
  deriving DecidableEq

def endorsementRequirements (continuesKeepingDog : Bool)
    (daysUntilExpiry : Int) (bringsDog bringsValidImmunizationProof : Bool)
    (office : EndorsementOffice) : Prop :=
  continuesKeepingDog = true ∧ 1 ≤ daysUntilExpiry ∧ daysUntilExpiry ≤ 15 ∧
    bringsDog = true ∧ bringsValidImmunizationProof = true ∧
    (office = .publicSecurity ∨ office = .entrustedAdministrative)

theorem endorsementRequirements_iff
    (daysUntilExpiry : Int) (bringsDog bringsValidImmunizationProof : Bool)
    (office : EndorsementOffice) :
    endorsementRequirements true daysUntilExpiry bringsDog bringsValidImmunizationProof office ↔
      1 ≤ daysUntilExpiry ∧ daysUntilExpiry ≤ 15 ∧
        bringsDog = true ∧ bringsValidImmunizationProof = true ∧
        (office = .publicSecurity ∨ office = .entrustedAdministrative) := by
  simp [endorsementRequirements]

example : endorsementRequirements true 15 true true .entrustedAdministrative := by
  unfold endorsementRequirements
  decide

example : endorsementRequirements true 1 true true .publicSecurity := by
  unfold endorsementRequirements
  decide

example : ¬ endorsementRequirements true 16 true true .publicSecurity := by
  unfold endorsementRequirements
  decide

example : ¬ endorsementRequirements true 0 true true .publicSecurity := by
  unfold endorsementRequirements
  decide

example : ¬ endorsementRequirements true 15 true false .publicSecurity := by
  unfold endorsementRequirements
  decide

example : ¬ endorsementRequirements true 15 true true .other := by
  unfold endorsementRequirements
  decide
```

</details>

> 第二十三条　携带外来犬只进入重点管理区的，应当遵守重点管理区的养犬规定，自进入之日起停留十五日以上的，应当办理临时养犬登记。

[第 23 条 · 临时养犬登记 · 查看 Lean 形式化](东营市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时养犬登记。外来犬只进入重点管理区并自进入日起停留十五日以上，须办理临时登记 -/
def temporaryDogRegistrationRequired (broughtInFromOutside keyManagementArea : Bool)
    (daysSinceEntry : Nat) : Prop :=
  broughtInFromOutside = true ∧ keyManagementArea = true ∧ 15 ≤ daysSinceEntry

theorem temporaryDogRegistrationAtFifteenDays (daysSinceEntry : Nat)
    (hDays : 15 ≤ daysSinceEntry) :
    temporaryDogRegistrationRequired true true daysSinceEntry :=
  ⟨rfl, rfl, hDays⟩

example : temporaryDogRegistrationRequired true true 15 :=
  temporaryDogRegistrationAtFifteenDays 15 (by decide)

example : ¬ temporaryDogRegistrationRequired true true 14 := by
  unfold temporaryDogRegistrationRequired
  decide

example : ¬ temporaryDogRegistrationRequired true false 20 := by
  unfold temporaryDogRegistrationRequired
  decide
```

</details>

> 第三十七条　养犬人因违反本条例规定被没收犬只的，由登记机关注销其养犬登记证，并在一年内不得申请办理养犬登记证。

[第 37 条 · 没收后的证件注销和申办限制 · 查看 Lean 形式化](东营市养犬管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 没收后的证件注销和申办限制。因违反本条例而被没收犬只的，登记机关注销证件，养犬人在一年内不得申办 -/
def dogPermitCancellationRequired (confiscatedForOrdinanceViolation : Bool) : Prop :=
  confiscatedForOrdinanceViolation = true

def dogPermitApplicationBarred (confiscatedForOrdinanceViolation : Bool)
    (withinOneYearAfterConfiscation : Bool) : Prop :=
  dogPermitCancellationRequired confiscatedForOrdinanceViolation ∧
    withinOneYearAfterConfiscation = true

theorem confiscationTriggersCancellationAndFirstYearBar
    (confiscatedForOrdinanceViolation withinOneYearAfterConfiscation : Bool)
    (hConfiscation : confiscatedForOrdinanceViolation = true)
    (hWithinYear : withinOneYearAfterConfiscation = true) :
    dogPermitCancellationRequired confiscatedForOrdinanceViolation ∧
      dogPermitApplicationBarred confiscatedForOrdinanceViolation
        withinOneYearAfterConfiscation :=
  ⟨hConfiscation, ⟨hConfiscation, hWithinYear⟩⟩

example : dogPermitApplicationBarred true true := by
  unfold dogPermitApplicationBarred dogPermitCancellationRequired
  decide

example : ¬ dogPermitApplicationBarred true false := by
  unfold dogPermitApplicationBarred dogPermitCancellationRequired
  decide
```

</details>

### [东营市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c)

按索引 2025-03-21 公布版本，2025-03-21 施行。

> 第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](东营市制定地方性法规条例.lean#L13)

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

### [东营市危险废物管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第一条　为了加强危险废物管理，防治环境污染，保障公众健康，维护生态安全，推进生态文明建设，服务和保障黄河流域生态保护和高质量发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的管理和环境保护 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的管理和环境保护。加强危险废物管理并防治环境污染属于立法目的 -/
def wasteGovernancePurpose (strengthensWasteManagement preventsPollution : Bool) : Bool :=
  strengthensWasteManagement && preventsPollution

theorem wasteGovernancePurposeExample : wasteGovernancePurpose true true = true := by decide

example : wasteGovernancePurpose true true ≠ false := by decide
example : wasteGovernancePurpose true false = false := by decide
```

</details>

> 第二条　本市行政区域内危险废物的监督管理和污染防治，适用本条例。法律、法规对危险废物的监督管理和污染防治另有规定的，从其规定。
> 本条例所称危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的固体废物，包括固态、半固态、液态和置于容器中的气态废物。

[第 2 条 · 地域适用与另有规定 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用与另有规定。在本市的监督管理或污染防治事项适用本条例，但法律、法规另有规定的从其规定 -/
def localWasteRuleApplies (inCity oversight pollutionPrevention specialProvision : Bool) : Bool :=
  inCity && (oversight || pollutionPrevention) && !specialProvision

theorem localWasteRuleAppliesExample : localWasteRuleApplies true false true false = true := by decide

example : localWasteRuleApplies true false true false ≠ false := by decide
example : localWasteRuleApplies true false true true = false := by decide
```

</details>

> 第三条　危险废物的监督管理和污染防治应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责，遵循减量化、资源化、无害化的原则，加强产生、收集、贮存、运输、利用、处置等全过程管控。

[第 3 条 · 全过程管控的首尾环节 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全过程管控的首尾环节。全过程管控包括产生和处置 -/
def coversWasteControlEndpoints (generation disposal : Bool) : Bool :=
  generation && disposal

theorem coversWasteControlEndpointsExample : coversWasteControlEndpoints true true = true := by decide

example : coversWasteControlEndpoints true true ≠ false := by decide
example : coversWasteControlEndpoints true false = false := by decide
```

</details>

> 第六条　市、县（区）人民政府应当坚持绿色发展理念，合理调整产业结构、能源结构，全面推行清洁生产，发展循环经济，实施危险废物全过程管控，降低危险废物对生态环境的影响，推动“无废城市”建设。

[第 6 条 · 市县政府全过程管控及无废城市建设 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府全过程管控及无废城市建设。市、县区政府的工作包括全过程管控和推动无废城市建设 -/
def localWasteGovernanceMeasures (wholeProcessControl promotesWasteFreeCity : Bool) : Bool :=
  wholeProcessControl && promotesWasteFreeCity

theorem localWasteGovernanceMeasuresExample : localWasteGovernanceMeasures true true = true := by decide

example : localWasteGovernanceMeasures true true ≠ false := by decide
example : localWasteGovernanceMeasures false true = false := by decide
```

</details>

> 第十二条　市生态环境主管部门应当会同发展改革、工业和信息化、公安、住房和城乡建设管理、交通运输、农业农村、卫生健康、大数据等部门建立本市危险废物全过程管理系统，在重点环节和关键节点推行应用电子地磅、视频监控、电子标签等集成智能手段，实现危险废物产生、收集、贮存、转移、利用、处置的全过程监控和信息化追溯。

[第 12 条 · 联合建立管理系统 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合建立管理系统。市生态环境主管部门应会同有关部门建立本市危险废物全过程管理系统 -/
def jointSystemEstablishment (municipalEnvironmentLead coordinatesDepartments : Bool) : Bool :=
  municipalEnvironmentLead && coordinatesDepartments

theorem jointSystemEstablishmentExample : jointSystemEstablishment true true = true := by decide

example : jointSystemEstablishment true true ≠ false := by decide
example : jointSystemEstablishment true false = false := by decide
```

</details>

> 第十四条　建设对生态环境有影响的产生、贮存、利用、处置危险废物的项目，应当依法进行生态环境影响评价。
> 建设项目中的危险废物污染防治设施，应当与主体工程同时设计、同时施工、同时投产使用。危险废物污染防治设施应当符合经批准的生态环境影响报告书、生态环境影响报告表的要求，不得擅自拆除或者闲置。

[第 14 条 · 污染防治设施三同时 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染防治设施三同时。设施和主体工程须同时设计、施工并投产使用 -/
def facilitiesSynchronised (design construction commissioning : Bool) : Bool :=
  design && construction && commissioning

theorem facilitiesSynchronisedExample : facilitiesSynchronised true true true = true := by decide

example : facilitiesSynchronised true true true ≠ false := by decide
example : facilitiesSynchronised true true false = false := by decide
```

</details>

> 第二十八条　道路危险化学品运输企业或者单位，应当选择符合条件的机构对常压罐体进行清洗（置换）作业。
> 常压罐体清洗场所的运营管理单位，应当选用先进的清洁生产和密闭化工艺，将污染物集中收集、规范处理，不得将不符合排放标准的清洗废水或者残液、残渣等污染物倾倒、排放。

[第 28 条 · 清洗机构选择 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清洗机构选择。道路危险化学品运输企业或单位须选择符合条件的常压罐体清洗机构 -/
def qualifiedCleaningProvider (roadHazardousGoodsOperator providerQualified : Bool) : Bool :=
  !roadHazardousGoodsOperator || providerQualified

theorem qualifiedCleaningProviderExample : qualifiedCleaningProvider true true = true := by decide

example : qualifiedCleaningProvider true true ≠ false := by decide
example : qualifiedCleaningProvider true false = false := by decide
```

</details>

> 第三十条　船舶污染物接收单位接收船舶产生的危险废物，或者贮存过程中产生危险废物的，按照危险废物产生单位管理。

[第 30 条 · 船舶污染物接收单位归类 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶污染物接收单位归类。接收船舶危险废物或在贮存中产生危险废物的接收单位按危险废物产生单位管理 -/
def receiverManagedAsGenerator (receivingUnit acceptsShipHazardousWaste generatesDuringStorage : Bool) : Bool :=
  receivingUnit && (acceptsShipHazardousWaste || generatesDuringStorage)

theorem receiverManagedAsGeneratorExample : receiverManagedAsGenerator true false true = true := by decide

example : receiverManagedAsGenerator true false true ≠ false := by decide
example : receiverManagedAsGenerator true false false = false := by decide
```

</details>

> 第三十二条　乡镇人民政府、街道办事处应当按照职责开展日常巡查，发现涉及危险废物问题的，及时向生态环境、公安等有关部门报告。

[第 32 条 · 日常巡查中的及时报告 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常巡查中的及时报告。乡镇政府与街道办事处发现涉及危险废物的问题须及时向有关部门报告 -/
def inspectionReportingSatisfied (localInspectionBody discoveredIssue promptlyReportedToRelevantDepartment : Bool) : Bool :=
  !(localInspectionBody && discoveredIssue) || promptlyReportedToRelevantDepartment

theorem inspectionReportingSatisfiedExample : inspectionReportingSatisfied true true true = true := by decide

example : inspectionReportingSatisfied true true true ≠ false := by decide
example : inspectionReportingSatisfied true true false = false := by decide
```

</details>

> 第三十三条　涉及危险废物的非法填埋场地的治理，由市、县（区）人民政府负责组织实施。有明确责任人的，由相关责任人负责处置，并承担产生的费用；相关责任人拒不处置的，由市、县（区）人民政府负责组织处置，相应的处置费用依法向责任人追偿。无法确定责任人的，处置费用由市、县（区）人民政府承担。

[第 33 条 · 非法填埋场地处置费用追偿 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非法填埋场地处置费用追偿。明确责任人拒不处置时，政府组织处置，处置费用依法向责任人追偿 -/
def remediationCostRecovery (responsiblePartyKnown refusedDisposal governmentOrganisesDisposal : Bool) : Bool :=
  responsiblePartyKnown && refusedDisposal && governmentOrganisesDisposal

theorem remediationCostRecoveryExample : remediationCostRecovery true true true = true := by decide

example : remediationCostRecovery true true true ≠ false := by decide
example : remediationCostRecovery false true true = false := by decide
```

</details>

> 第三十五条　违反本条例规定，生态环境主管部门和其他负有危险废物污染防治监督管理职责的部门，在危险废物污染防治工作中，滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上级人民政府有关部门责令改正，对负有责任的领导人员和直接责任人员依法给予处分。

[第 35 条 · 有关部门违法的责令改正 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门违法的责令改正。监管部门在污染防治工作中滥用职权、玩忽职守或者徇私舞弊的，应责令改正 -/
def correctiveOrderTriggered (oversightDepartment inPollutionPreventionWork abuse neglect favouritism : Bool) : Bool :=
  oversightDepartment && inPollutionPreventionWork && (abuse || neglect || favouritism)

theorem correctiveOrderTriggeredExample : correctiveOrderTriggered true true false true false = true := by decide

example : correctiveOrderTriggered true true false true false ≠ false := by decide
example : correctiveOrderTriggered true false true true true = false := by decide
```

</details>

> 第三十八条　本条例中高风险危险废物主要包括以下几类：
> （一）常温常压下易燃易爆的危险废物；
> （二）含有剧毒化学品的危险废物；
> （三）含有砷、汞、铅、镉、铬以及铊、锑等重金属的危险废物，不包括含汞灯管、含汞开关、含汞温度计、未拆解的废铅蓄电池；
> （四）腐蚀性危险废物；
> （五）反应性危险废物；
> （六）按照相关法律法规标准应当纳入高风险危险废物管理的其他废物。
> 前款所称含有剧毒化学品、重金属的危险废物，是指按照国家规定的鉴别方法和鉴别标准，相关物质为主要有害成分的危险废物。

[第 38 条 · 依其他法律法规标准纳入高风险管理 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依其他法律法规标准纳入高风险管理。依相关法律法规标准应纳入高风险危险废物管理的其他废物也在本条所列范围 -/
def otherHighRiskCategory (otherWaste classifiedByApplicableRules : Bool) : Bool :=
  otherWaste && classifiedByApplicableRules

theorem otherHighRiskCategoryExample : otherHighRiskCategory true true = true := by decide

example : otherHighRiskCategory true true ≠ false := by decide
example : otherHighRiskCategory true false = false := by decide
```

</details>

> 第三十九条　符合豁免要求的危险废物，按照国家相关规定实行豁免管理。

[第 39 条 · 豁免管理的适用 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L177)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 豁免管理的适用。符合豁免要求的危险废物按照国家相关规定实行豁免管理 -/
def nationalExemptionApplies (hazardousWaste meetsExemptionConditions : Bool) : Bool :=
  hazardousWaste && meetsExemptionConditions

theorem nationalExemptionAppliesExample : nationalExemptionApplies true true = true := by decide

example : nationalExemptionApplies true true ≠ false := by decide
example : nationalExemptionApplies true false = false := by decide
```

</details>

> 第四十条　本条例自2025年5月1日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](东营市危险废物管理条例.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按正文写明的2025年5月1日设日期下界，使用有效日期的年月日整数编码；索引日期另载。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterTextCommencement (yyyymmdd : Nat) : Bool :=
  decide (20250501 ≤ yyyymmdd)

theorem commencementDayIncluded : onOrAfterTextCommencement 20250501 = true := by decide

example : onOrAfterTextCommencement 20250430 = false := by decide
example : onOrAfterTextCommencement 20250502 = true := by decide
```

</details>

### [东营市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005)

索引公布日 2017-12-05，施行日 2018-01-01。

> 第五条　市、县人民政府统一行使本行政区域内的城乡规划管理权，市、县城乡规划主管部门负责本行政区域内的城乡规划管理具体工作。
> 根据工作需要在市辖区、开发区（园区）依法设立的市城乡规划主管部门的派出机构，按照规定职责承担城乡规划管理具体工作。
> 发展改革、国土资源、住房城乡建设、交通运输、水利、海洋与渔业、卫生计生、环境保护、城市管理、工商行政管理（市场监管）、人民防空等部门和乡（镇）人民政府、街道办事处按照各自职责，依法做好城乡规划管理的相关工作。

[第 5 条 · 城乡规划主管部门派出机构的具体管理工作 · 查看 Lean 形式化](东营市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡规划主管部门派出机构的具体管理工作。派出机构依法设立后，在规定职责范围内承担具体管理工作 -/
def article5BranchHandles (lawfullyEstablished withinAssignedDuties : Bool) : Bool :=
  lawfullyEstablished && withinAssignedDuties

theorem article5_assigned_duties_required (lawfullyEstablished : Bool) :
    article5BranchHandles lawfullyEstablished false = false := by
  simp [article5BranchHandles]

example : article5BranchHandles true true = true := by decide
example : article5BranchHandles false true = false := by decide
```

</details>

> 第二十条　建设项目的规划管理实行建设项目选址、建设用地规划许可（含临时）、建设工程规划许可（含临时）、乡村建设规划许可、建设工程竣工规划核实等制度。

[第 20 条 · 建设项目规划管理的许可制度 · 查看 Lean 形式化](东营市城乡规划条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目规划管理的许可制度。判断原文明列的规划许可类型，建设用地与建设工程规划许可各包含临时许可 -/
inductive PlanningProcedure where
  | siteSelection
  | landUsePermit (temporary : Bool)
  | constructionProjectPermit (temporary : Bool)
  | ruralConstructionPermit
  | completionVerification

def article20ExplicitPlanningPermit : PlanningProcedure → Bool
  | .landUsePermit _ | .constructionProjectPermit _ | .ruralConstructionPermit => true
  | .siteSelection | .completionVerification => false

theorem article20_temporary_land_permit_included :
    article20ExplicitPlanningPermit (.landUsePermit true) = true := by decide

example : article20ExplicitPlanningPermit (.constructionProjectPermit true) = true := by decide
example : article20ExplicitPlanningPermit .completionVerification = false := by decide
```

</details>

### [东营市城镇容貌和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第三条　城镇容貌和环境卫生管理工作，实行统一领导、分级负责、公众参与、社会监督的原则。

[第 3 条 · 城镇容貌和环境卫生管理原则 · 查看 Lean 形式化](东营市城镇容貌和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇容貌和环境卫生管理原则。以逐项布尔值记录条文明示的要求，合取检查是否全部满足 -/
def article3Applicable (unifiedLeadership tieredResponsibility publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && publicParticipation && socialOversight

theorem article3_without_socialOversight_fails (unifiedLeadership tieredResponsibility publicParticipation : Bool) :
    article3Applicable unifiedLeadership tieredResponsibility publicParticipation false = false := by
  simp [article3Applicable, Bool.and_assoc]

example : article3Applicable true true true true = true := by decide
example : article3Applicable true true true false = false := by decide
```

</details>

> 第三十条　城镇绿地应当定时进行养护，保持植物生长良好，叶面洁净美观，无明显病虫害、枯枝死树、地皮空秃、垃圾杂物。

[第 30 条 · 城镇绿地定时养护和维护状态 · 查看 Lean 形式化](东营市城镇容貌和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇绿地定时养护和维护状态。以逐项布尔值记录条文明示的要求，合取检查是否全部满足 -/
def article30Applicable (regularMaintenance healthyGrowth cleanFoliage noObviousPests noDeadBranchesOrTrees noBarePatches noLitter : Bool) : Bool :=
  regularMaintenance && healthyGrowth && cleanFoliage && noObviousPests && noDeadBranchesOrTrees && noBarePatches && noLitter

theorem article30_without_regularMaintenance_fails (healthyGrowth cleanFoliage noObviousPests noDeadBranchesOrTrees noBarePatches noLitter : Bool) :
    article30Applicable false healthyGrowth cleanFoliage noObviousPests noDeadBranchesOrTrees noBarePatches noLitter = false := by
  simp [article30Applicable]

example : article30Applicable true true true true true true true = true := by decide
example : article30Applicable false true true true true true true = false := by decide
```

</details>

> 第五十二条　本条例自2026年8月15日起施行。

[第 52 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [东营市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第四十二条　禁止生产、销售或者燃放不符合质量标准的烟花爆竹。任何单位和个人不得在市、县（区）人民政府禁止的时段和区域内燃放烟花爆竹。

[第 42 条 · 烟花爆竹质量标准及地方禁放范围 · 查看 Lean 形式化](东营市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟花爆竹质量标准及地方禁放范围。生产、销售、燃放不符合质量标准的烟花爆竹均受禁止。燃放行为还受市、县（区）人民政府划定的禁止时段和区域约束 -/
inductive FireworkActivity where
  | production
  | sale
  | discharge

def fireworkActivityProhibited (activity : FireworkActivity)
    (meetsQualityStandard inProhibitedTime inProhibitedArea : Bool) : Bool :=
  !meetsQualityStandard || match activity with
  | .production | .sale => false
  | .discharge => inProhibitedTime && inProhibitedArea

theorem conformingDischargeProhibitedInDesignatedTimeAndArea :
    fireworkActivityProhibited .discharge true true true = true := by decide

example : fireworkActivityProhibited .sale false false false = true := by decide
example : fireworkActivityProhibited .production false false false = true := by decide
example : fireworkActivityProhibited .discharge false false false = true := by decide
example : fireworkActivityProhibited .discharge true false true = false := by decide
example : fireworkActivityProhibited .discharge true true false = false := by decide
example : fireworkActivityProhibited .sale true true true = false := by decide
```

</details>

### [东营市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe)

索引公布日 2024-01-23，施行日 2024-01-23。

> 第三十条　公安机关应当依法制止和查处违反社会治安管理、网络安全、扰乱公共秩序的不文明行为和违法行为。

[第 30 条 · 全文 · 查看 Lean 形式化](东营市文明行为促进条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。公安机关依法制止和查处涉及治安、网络安全或公共秩序的列举行为。 -/
def policeCivicEnforcement30 (police lawfulAuthority publicSecurityViolation networkSecurityViolation disruptsPublicOrder : Bool) : Bool := police && lawfulAuthority && (publicSecurityViolation || networkSecurityViolation || disruptsPublicOrder)
theorem policeCivicEnforcement30Positive : policeCivicEnforcement30 true true false false true = true := rfl
example : policeCivicEnforcement30 true true false false true = true := rfl
example : policeCivicEnforcement30 false true true false true = false := rfl
```

</details>

> 第三十四条　市场监督管理、物价、商务、旅游等主管部门应当各负其责，加强工作协调配合，加强合法、诚信经营宣传，依法高效处理纠纷，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。

[第 34 条 · 违法经营行为查处 · 查看 Lean 形式化](东营市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法经营行为查处。相关主管部门依其职责依法查处欺诈消费者等违法经营行为 -/
def unlawfulBusinessEnforcementRequired (withinDepartmentRemit consumerFraud
    otherUnlawfulBusinessConduct : Bool) : Prop :=
  withinDepartmentRemit = true ∧
    (consumerFraud = true ∨ otherUnlawfulBusinessConduct = true)

theorem consumerFraudWithinRemitRequiresEnforcement (withinDepartmentRemit
    otherUnlawfulBusinessConduct : Bool) (hRemit : withinDepartmentRemit = true) :
    unlawfulBusinessEnforcementRequired withinDepartmentRemit true
      otherUnlawfulBusinessConduct :=
  ⟨hRemit, Or.inl rfl⟩

example : unlawfulBusinessEnforcementRequired true true false :=
  consumerFraudWithinRemitRequiresEnforcement true false rfl

example : ¬ unlawfulBusinessEnforcementRequired false true false := by
  unfold unlawfulBusinessEnforcementRequired
  decide
```

</details>

> 第三十七条　公共场所排队区域根据需要合理设置“一米线”等文明引导标识。
> 机场、火车站、汽车站、客运码头、医疗机构、大型商场等公共场所和女职工人数较多的用人单位，应当按照规定配置母婴室。

[第 37 条 · 公共场所排队引导及母婴室配置 · 查看 Lean 形式化](东营市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所排队引导及母婴室配置。公共场所排队区域按需要设置文明引导标识，条文涵盖的公共场所及女职工人数较多的用人单位按规定配置母婴室 -/
def queueGuidanceRequired (publicQueueArea guidanceNeeded : Bool) : Prop :=
  publicQueueArea = true ∧ guidanceNeeded = true

def nursingRoomRequired (coveredPublicVenue employerWithManyWomenEmployees : Bool) : Prop :=
  coveredPublicVenue = true ∨ employerWithManyWomenEmployees = true

theorem coveredVenueWithQueueGuidanceNeedHasBothDuties
    (publicQueueArea guidanceNeeded employerWithManyWomenEmployees : Bool)
    (hQueue : publicQueueArea = true) (hNeed : guidanceNeeded = true) :
    queueGuidanceRequired publicQueueArea guidanceNeeded ∧
      nursingRoomRequired true employerWithManyWomenEmployees :=
  ⟨⟨hQueue, hNeed⟩, Or.inl rfl⟩

example : queueGuidanceRequired true true ∧ nursingRoomRequired true false :=
  coveredVenueWithQueueGuidanceNeedHasBothDuties true true false rfl rfl

example : ¬ queueGuidanceRequired true false := by
  unfold queueGuidanceRequired
  decide

example : nursingRoomRequired false true := by
  unfold nursingRoomRequired
  decide
```

</details>

### [东营市海上交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380)

索引公布日 2023-12-04，施行日 2024-03-01。

> 第五十四条　海上军事管辖区和军用船舶、海上设施的内部海上交通安全管理，军用航标的设立和管理，以及为军事目的进行作业或者水上水下活动的管理，不适用本条例。

[第 54 条 · 条例适用范围的排除事项 · 查看 Lean 形式化](东营市海上交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围的排除事项。本条列明三类不适用本条例的管理事项。本模型仅判断是否落入本条排除范围 -/
def excludedByArticle54 (listedInternalTrafficManagement
    militaryNavigationMarkEstablishmentOrManagement militaryPurposeActivityManagement : Bool) : Bool :=
  listedInternalTrafficManagement || militaryNavigationMarkEstablishmentOrManagement ||
    militaryPurposeActivityManagement

theorem listedManagementMatterIsExcluded (internalTraffic navigationMarks activity : Bool)
    (listed : internalTraffic = true ∨ navigationMarks = true ∨ activity = true) :
    excludedByArticle54 internalTraffic navigationMarks activity = true := by
  rcases listed with h | h | h <;> simp [excludedByArticle54, h]

example : excludedByArticle54 true false false = true := by decide
example : excludedByArticle54 false true false = true := by decide
example : excludedByArticle54 false false true = true := by decide
example : excludedByArticle54 false false false = false := by decide
```

</details>

### [东营市海岸带保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第二十条　海岸带一般保护区内新建化工项目，除应当按照国家和省有关规定进入化工园区外，还应当根据海岸带保护要求合理设计安全生产流程，严格执行灾害防御措施和污染排放控制标准的规定。

[第 20 条 · 一般保护区内新建化工项目的入园要求 · 查看 Lean 形式化](东营市海岸带保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般保护区内新建化工项目的入园要求。同时位于海岸带一般保护区且属于新建化工项目的，依国家和省有关规定进入化工园区。本模型只核查入园要求 -/
def passesParkCheck (inGeneralProtectionZone newChemicalProject inParkAsRequired : Bool) : Bool :=
  !(inGeneralProtectionZone && newChemicalProject) || inParkAsRequired

theorem failsParkCheckWhenRequired :
    passesParkCheck true true false = false := by decide

example : passesParkCheck true true true = true := by decide
example : passesParkCheck false true false = true := by decide
example : passesParkCheck true false false = true := by decide
example : passesParkCheck true true false = false := by decide
```

</details>

### [东营市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4)

索引公布日 2025-09-29，施行日 2025-11-01。

> 第一条　为了加强湿地保护与管理，维护湿地生态功能和生物多样性，保障生态安全，促进黄河流域生态保护和高质量发展，根据《中华人民共和国湿地保护法》《山东省湿地保护条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的湿地保护管理与生态功能 · 查看 Lean 形式化](东营市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的湿地保护管理与生态功能。加强湿地保护与管理并维护湿地生态功能属于立法目的 -/
def wetlandProtectionPurpose (protectionAndManagement preservesEcologicalFunctions : Bool) : Bool :=
  protectionAndManagement && preservesEcologicalFunctions

theorem wetlandProtectionPurposeExample : wetlandProtectionPurpose true true = true := by decide

example : wetlandProtectionPurpose true true ≠ false := by decide
example : wetlandProtectionPurpose false true = false := by decide
```

</details>

> 第十五条　市、县（区）自然资源和规划部门应当会同有关部门，按照国家有关规定定期开展本行政区域内湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查。

[第 15 条 · 湿地资源定期调查评价 · 查看 Lean 形式化](东营市湿地保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地资源定期调查评价。自然资源和规划部门会同有关部门，在本行政区域定期开展调查评价 -/
def regularWetlandSurvey (withinJurisdiction periodic jointlyWithRelevantDepartments : Bool) : Bool :=
  withinJurisdiction && periodic && jointlyWithRelevantDepartments

theorem regularWetlandSurveyExample : regularWetlandSurvey true true true = true := by decide

example : regularWetlandSurvey true true true ≠ false := by decide
example : regularWetlandSurvey true true false = false := by decide
```

</details>

> 第二十一条　市、县（区）人民政府应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，采取生态补水、栖息地营造、污染控制、植被恢复、生物防控等措施，加强湿地修复工作，恢复湿地面积，增强湿地生态功能和碳汇功能，提高湿地生态系统质量。

[第 21 条 · 湿地修复原则 · 查看 Lean 形式化](东营市湿地保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地修复原则。坚持自然恢复为主，并结合自然恢复和人工修复 -/
def wetlandRestorationPrinciples (naturalRecoveryPrimary combinesNaturalAndAssistedRestoration : Bool) : Bool :=
  naturalRecoveryPrimary && combinesNaturalAndAssistedRestoration

theorem wetlandRestorationPrinciplesExample : wetlandRestorationPrinciples true true = true := by decide

example : wetlandRestorationPrinciples true true ≠ false := by decide
example : wetlandRestorationPrinciples false true = false := by decide
```

</details>

> 第二十五条　禁止任何单位或者个人从事下列破坏湿地及其生态功能的行为：
> （一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
> （二）擅自填埋自然湿地，擅自采砂、采矿、取土；
> （三）排放不符合水污染物排放标准的工业废水、生活污水以及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
> （四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
> （五）非法引进和放生外来物种；
> （六）破坏或者擅自移动标志、监测设备等湿地保护设施；
> （七）其他破坏湿地及其生态功能的行为。
> 禁止破坏鸟类和水生生物的生存环境，不得破坏野生动物栖息地和迁徙通道、鱼类等水生生物洄游通道，禁止在以水鸟为保护对象的自然保护地及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动。

[第 25 条 · 湿地保护设施禁止行为 · 查看 Lean 形式化](东营市湿地保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地保护设施禁止行为。禁止破坏或擅自移动湿地保护设施 -/
def wetlandFacilityActionProhibited (wetlandFacility damages movesWithoutAuthorisation : Bool) : Bool :=
  wetlandFacility && (damages || movesWithoutAuthorisation)

theorem wetlandFacilityActionProhibitedExample : wetlandFacilityActionProhibited true false true = true := by decide

example : wetlandFacilityActionProhibited true false true ≠ false := by decide
example : wetlandFacilityActionProhibited true false false = false := by decide
```

</details>

### [东营市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854)

索引公布日 2023-12-04，施行日 2024-03-01。

> 第一条　为了加强爱国卫生工作，预防控制疾病，改善人居环境，提升人民群众健康素养和健康水平，建设健康东营，根据《中华人民共和国基本医疗卫生与健康促进法》《山东省爱国卫生工作条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的爱国卫生工作与人居环境 · 查看 Lean 形式化](东营市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的爱国卫生工作与人居环境。加强爱国卫生工作和改善人居环境属于立法目的 -/
def livingEnvironmentPurpose (strengthensSanitationWork improvesLivingEnvironment : Bool) : Bool :=
  strengthensSanitationWork && improvesLivingEnvironment

theorem livingEnvironmentPurposeExample : livingEnvironmentPurpose true true = true := by decide

example : livingEnvironmentPurpose true true ≠ false := by decide
example : livingEnvironmentPurpose true false = false := by decide
```

</details>

> 第二条　本市行政区域内开展的爱国卫生工作及其监督管理活动适用本条例。
> 爱国卫生工作主要包括卫生城镇创建、健康城镇建设、健康东营行动、城乡环境卫生综合整治、病媒生物预防控制、健康教育与健康促进、控制吸烟等内容。

[第 2 条 · 地域及事项适用 · 查看 Lean 形式化](东营市爱国卫生条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项适用。本市爱国卫生工作及其监督管理适用本条例 -/
def patrioticSanitationScope (inCity sanitationWork oversight : Bool) : Bool :=
  inCity && (sanitationWork || oversight)

theorem patrioticSanitationScopeExample : patrioticSanitationScope true false true = true := by decide

example : patrioticSanitationScope true false true ≠ false := by decide
example : patrioticSanitationScope false true true = false := by decide
```

</details>

> 第九条　市、县（区）爱国卫生运动委员会（以下简称爱卫会）由本级人民政府有关部门和相关单位组成，负责组织、统筹、协调、监督本行政区域内的爱国卫生工作。其主要职责是：
> （一）宣传贯彻实施有关爱国卫生工作的法律、法规、规章和政策；
> （二）制定本行政区域内爱国卫生工作规划、计划和标准；
> （三）指导检查成员单位履行职责，开展爱国卫生工作监督检查和考核评比；
> （四）组织动员全社会参加爱国卫生活动，开展健康教育和健康促进，倡导文明健康、绿色环保的生活方式；
> （五）组织实施卫生城镇创建和健康城镇建设；
> （六）推进城乡环境卫生综合整治、饮用水水质改善、厕所改造和粪便无害化处理；
> （七）组织开展病媒生物预防控制工作，定期开展病媒生物预防控制检查；
> （八）组织开展爱国卫生工作学习培训、交流合作；
> （九）完成其他爱国卫生工作。
> 爱卫会办公室是本级爱卫会的办事机构，设在卫生健康主管部门，负责爱卫会的日常工作。

[第 9 条 · 爱卫会办公室设置与日常职责 · 查看 Lean 形式化](东营市爱国卫生条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱卫会办公室设置与日常职责。办公室设在卫生健康主管部门，负责本级爱卫会日常工作 -/
def committeeOfficeArrangement (withinHealthAuthority handlesCommitteeDailyWork : Bool) : Bool :=
  withinHealthAuthority && handlesCommitteeDailyWork

theorem committeeOfficeArrangementExample : committeeOfficeArrangement true true = true := by decide

example : committeeOfficeArrangement true true ≠ false := by decide
example : committeeOfficeArrangement true false = false := by decide
```

</details>

> 第十七条　健康教育和健康促进包括以下活动：
> （一）各级人民政府应当加强健康公园、健康步道、健康场馆等场所的建设、管理和维护，提高公共健身设施利用率，组织开展形式多样的健身活动；
> （二）机关、团体、企业事业单位和其他组织应当组织开展符合人群特点的健身和体育竞赛活动，培养职工自我保健能力，鼓励用人单位开展健康知识普及、健康检查和健康指导；
> （三）医疗卫生机构应当组织医务人员学习掌握健康科普知识，在提供医疗卫生服务时，对患者开展健康教育；
> （四）学校、托幼机构应当开展健康教育活动，普及健康知识，培养学生、幼儿健康的行为习惯和生活方式；
> （五）报刊、广播、电视、网络等媒体应当开设健康知识和健康教育栏目，发布健康公益广告，开展健康知识宣传，在重大传染病疫情发生时，按照规定发布有关信息，配合做好相关健康教育工作；
> （六）车站、机场、广场、公园、商场、集贸市场等人员密集的公共场所应当设置健康教育宣传栏等宣传平台，在重大传染病疫情发生时，按照疫情防控要求加强出入人员的健康管理。

[第 17 条 · 学校与托幼机构健康教育 · 查看 Lean 形式化](东营市爱国卫生条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校与托幼机构健康教育。学校、托幼机构应当开展健康教育、普及健康知识 -/
def schoolHealthEducation (schoolOrChildcare conductsEducation sharesHealthKnowledge : Bool) : Bool :=
  !schoolOrChildcare || (conductsEducation && sharesHealthKnowledge)

theorem schoolHealthEducationExample : schoolHealthEducation true true true = true := by decide

example : schoolHealthEducation true true true ≠ false := by decide
example : schoolHealthEducation true true false = false := by decide
```

</details>

> 第二十条　城市市区内的医院、影剧院、体育馆、机场、港口、会议室等公共场所室内及公共交通工具内，除指定地点外，禁止吸烟。
> 未成年人集中活动的场所，禁止吸烟。
> 禁止吸烟的场所应当设有明显的禁烟标志。

[第 20 条 · 禁烟场所与指定地点 · 查看 Lean 形式化](东营市爱国卫生条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟场所与指定地点。城市市区内所列室内公共场所及公共交通工具内在指定地点以外禁烟；未成年人集中活动场所禁烟 -/
def smokingProhibited (minorsGather coveredUrbanIndoorOrTransit designatedSpot : Bool) : Bool :=
  minorsGather || (coveredUrbanIndoorOrTransit && !designatedSpot)

theorem smokingProhibitedExample : smokingProhibited true true true = true := by decide

example : smokingProhibited true true true ≠ false := by decide
example : smokingProhibited false true true = false := by decide
```

</details>

> 第二十四条　各级人民政府应当完善医疗废物集中处置和污水处理等设施建设；推进生活垃圾分类投放、分类收集、分类运输、分类处理，实施垃圾源头减量、资源化利用和再生资源回收；建立建筑垃圾全过程管理制度，加强建筑垃圾处置设施、场所建设，推进综合利用，保障处置安全，防止污染环境。

[第 24 条 · 生活垃圾分类链条 · 查看 Lean 形式化](东营市爱国卫生条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类链条。政府推进生活垃圾分类投放、收集、运输、处理 -/
def sortedDomesticWasteChain (deposit collection transportation processing : Bool) : Bool :=
  deposit && collection && transportation && processing

theorem sortedDomesticWasteChainExample : sortedDomesticWasteChain true true true true = true := by decide

example : sortedDomesticWasteChain true true true true ≠ false := by decide
example : sortedDomesticWasteChain true true false true = false := by decide
```

</details>

> 第二十八条　市、县（区）人民政府应当开展以环境治理为主、药物消杀为辅的病媒生物预防控制工作，完善病媒生物监测和评估机制。
> 机关、团体、企业事业单位和其他组织应当落实病媒生物预防控制措施，清除病媒生物孳生地，有效开展病媒生物消杀，将病媒生物密度控制在国家标准规定的范围内。
> 公共场所经营者应当配备安全、有效的预防控制蚊、蝇、蟑螂、鼠和其他病媒生物的设施设备以及废弃物存放专用设施设备，并保证相关设施设备的正常使用，及时清运废弃物。
> 村（居）民应当做好住宅内的病媒生物预防控制工作。

[第 28 条 · 公共场所废弃物管理 · 查看 Lean 形式化](东营市爱国卫生条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所废弃物管理。公共场所经营者配备废弃物存放专用设施设备、保证正常使用并及时清运 -/
def venueWasteManagement (publicVenueOperator dedicatedStorage equipmentOperational promptRemoval : Bool) : Bool :=
  !publicVenueOperator || (dedicatedStorage && equipmentOperational && promptRemoval)

theorem venueWasteManagementExample : venueWasteManagement true true true true = true := by decide

example : venueWasteManagement true true true true ≠ false := by decide
example : venueWasteManagement true true true false = false := by decide
```

</details>

> 第四十一条　本条例所称病媒生物是指能够将病原体从人或者其他动物传播给人的生物，如蚊、蝇、蟑螂、鼠等。

[第 41 条 · 全文 · 查看 Lean 形式化](东营市爱国卫生条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。病媒生物指能够将病原体从人或其他动物传播给人的生物。 -/
def vectorDefinition41 (organism fromHuman fromOtherAnimal transmitsPathogen toHuman : Bool) : Bool := organism && (fromHuman || fromOtherAnimal) && transmitsPathogen && toHuman
theorem vectorDefinition41Positive : vectorDefinition41 true false true true true = true := rfl
example : vectorDefinition41 true false true true true = true := rfl
example : vectorDefinition41 true false true true false = false := rfl
```

</details>

### [东营市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第三条　生活垃圾分类管理工作遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，促进生活垃圾减量化、资源化和无害化。

[第 3 条 · 生活垃圾分类管理原则 · 查看 Lean 形式化](东营市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类管理原则。以逐项布尔值记录条文明示的要求，合取检查是否全部满足 -/
def article3Applicable (governmentPromotion universalParticipation urbanRuralCoordination localAdaptation simpleImplementation : Bool) : Bool :=
  governmentPromotion && universalParticipation && urbanRuralCoordination && localAdaptation && simpleImplementation

theorem article3_without_localAdaptation_fails (governmentPromotion universalParticipation urbanRuralCoordination simpleImplementation : Bool) :
    article3Applicable governmentPromotion universalParticipation urbanRuralCoordination false simpleImplementation = false := by
  simp [article3Applicable, Bool.and_assoc]

example : article3Applicable true true true true true = true := by decide
example : article3Applicable true true true false true = false := by decide
```

</details>

### [东营市社会治理网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04)

索引公布日 2022-12-22，施行日 2023-01-01。

> 第四条　网格化服务管理工作坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
> 2.  职责体系

[第 4 条 · 网格化服务管理原则 · 查看 Lean 形式化](东营市社会治理网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化服务管理原则。以逐项布尔值记录条文明示的要求，合取检查是否全部满足 -/
def article4Applicable (partyLeadership governmentResponsibility democraticConsultation socialCoordination publicParticipation ruleOfLaw technicalSupport : Bool) : Bool :=
  partyLeadership && governmentResponsibility && democraticConsultation && socialCoordination && publicParticipation && ruleOfLaw && technicalSupport

theorem article4_without_publicParticipation_fails (partyLeadership governmentResponsibility democraticConsultation socialCoordination ruleOfLaw technicalSupport : Bool) :
    article4Applicable partyLeadership governmentResponsibility democraticConsultation socialCoordination false ruleOfLaw technicalSupport = false := by
  simp [article4Applicable, Bool.and_assoc]

example : article4Applicable true true true true true true true = true := by decide
example : article4Applicable true true true true false true true = false := by decide
```

</details>

> 第十七条　网格员、参与网格化服务管理工作的其他人员不得泄露在工作过程中知悉的国家秘密、商业秘密、个人隐私以及其他不应公开的信息。
> 5.  网格化服务管理事项

[第 17 条 · 网格化工作人员保密义务 · 查看 Lean 形式化](东营市社会治理网格化服务管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化工作人员保密义务。对网格员和其他参与人员工作中知悉的法定非公开信息，识别禁止泄露的范围 -/
inductive InformationClass where
  | stateSecret | businessSecret | privateInformation | otherNonpublic | publicInformation

def article17ProhibitsDisclosure (isParticipant learnedAtWork : Bool)
    (information : InformationClass) : Bool :=
  isParticipant && learnedAtWork &&
    (match information with
     | .publicInformation => false
     | _ => true)

theorem article17_work_privacy_protected :
    article17ProhibitsDisclosure true true .privateInformation = true := by decide

example : article17ProhibitsDisclosure true true .businessSecret = true := by decide
example : article17ProhibitsDisclosure true false .privateInformation = false := by decide
```

</details>

### [东营市黄河三角洲生态保护与修复条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc)

索引公布日 2024-05-31，施行日 2024-05-31。

> 第一条　为了贯彻落实黄河流域生态保护和高质量发展重大国家战略，加强黄河三角洲生态保护与修复，促进生态系统健康，提高生物多样性，根据《中华人民共和国黄河保护法》《中华人民共和国湿地保护法》《山东省黄河三角洲生态保护条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的保护与修复 · 查看 Lean 形式化](东营市黄河三角洲生态保护与修复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的保护与修复。加强黄河三角洲生态保护与修复属于立法目的 -/
def deltaProtectionPurpose (strengthensProtection strengthensRestoration : Bool) : Bool :=
  strengthensProtection && strengthensRestoration

theorem deltaProtectionPurposeExample : deltaProtectionPurpose true true = true := by decide

example : deltaProtectionPurpose true true ≠ false := by decide
example : deltaProtectionPurpose true false = false := by decide
```

</details>

> 第六条　一切单位和个人都有合理利用自然资源、享有良好生态环境的权利，并有依法保护生态环境和节约自然资源的义务。

[第 6 条 · 单位和个人的环境与资源义务 · 查看 Lean 形式化](东营市黄河三角洲生态保护与修复条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人的环境与资源义务。单位及个人均有依法保护生态环境和节约自然资源的义务 -/
def environmentalDutiesSatisfied (protectsEnvironmentUnderLaw conservesResources : Bool) : Bool :=
  protectsEnvironmentUnderLaw && conservesResources

theorem environmentalDutiesSatisfiedExample : environmentalDutiesSatisfied true true = true := by decide

example : environmentalDutiesSatisfied true true ≠ false := by decide
example : environmentalDutiesSatisfied true false = false := by decide
```

</details>

> 第四十三条　自然资源和规划、农业农村、海洋发展和渔业部门应当对濒危的陆生和水生野生动植物、受到破坏的野生动物栖息地、野生植物天然集中分布区和破碎化的典型生态系统，以及具有重要经济、社会价值的已遭到破坏的海洋生态区域，采取封育保护、迁地保护、建立遗传基因库等方式进行抢救性修复。

[第 43 条 · 主管部门对相关海洋生态区域的抢救性修复 · 查看 Lean 形式化](东营市黄河三角洲生态保护与修复条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门对相关海洋生态区域的抢救性修复。有关部门应对已遭破坏且具有重要经济和社会价值的海洋生态区域进行抢救性修复 -/
def marineRescueRestorationRequired (competentDepartment marineArea damaged importantEconomicValue importantSocialValue : Bool) : Bool :=
  competentDepartment && marineArea && damaged && importantEconomicValue && importantSocialValue

theorem marineRescueRestorationRequiredExample : marineRescueRestorationRequired true true true true true = true := by decide

example : marineRescueRestorationRequired true true true true true ≠ false := by decide
example : marineRescueRestorationRequired true true false true true = false := by decide
```

</details>

> 第四十六条　市、县（区）人民政府应当按照权责统一、合理补偿，谁受益、谁补偿的原则建立生态补偿制度，拓宽补偿资金渠道，对因生态保护与修复给相关权益人合法权益造成损失的，应当给予补偿。

[第 46 条 · 合法权益损失的补偿 · 查看 Lean 形式化](东营市黄河三角洲生态保护与修复条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合法权益损失的补偿。因生态保护与修复给相关权益人合法权益造成损失的，应给予补偿 -/
def ecologicalCompensationRequired (affectedRightHolder lossOfLawfulInterest causedByProtectionAndRestoration : Bool) : Bool :=
  affectedRightHolder && lossOfLawfulInterest && causedByProtectionAndRestoration

theorem ecologicalCompensationRequiredExample : ecologicalCompensationRequired true true true = true := by decide

example : ecologicalCompensationRequired true true true ≠ false := by decide
example : ecologicalCompensationRequired true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [东营市全民健身条例](原文/东营市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 分项义务](条文补录301.lean#L48) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L94) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 11 条 · 鼓励事项](条文补录1501.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L98) · [第 16 条 · 期限余量](数值规则.lean#L24) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L69) · [第 19 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 20 条 · 提前量](条文补录101.lean#L25) · [第 21 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 义务](行为规范001.lean#L102) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 25 条 · 逐年办理](条文补录1201.lean#L26) · [第 26 条 · 义务](行为规范001.lean#L106) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 29 条 · 并列三项任务](条文补录1101.lean#L39) · [第 30 条 · 鼓励事项](条文补录1501.lean#L26) · [第 31 条 · 数量下限](条文补录101.lean#L36) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 33 条 · 分句条件义务](条文补录601.lean#L27) · [第 34 条 · 两项禁止](条文补录601.lean#L40) · [第 35 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 36 条 · 义务](行为规范001.lean#L110) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L114) · [第 39 条 · 义务](行为规范001.lean#L118) · [第 40 条 · 并列四项任务](条文补录1101.lean#L52) · [第 41 条 · 义务](行为规范001.lean#L122) · [第 42 条 · 鼓励事项](条文补录1501.lean#L40) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 46 条 · 鼓励事项](条文补录1501.lean#L68) · [第 47 条 · 并列义务](条文补录401.lean#L67) · [48](东营市全民健身条例.lean#L11) · [第 49 条 · 义务](行为规范001.lean#L126) · [第 50 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 51 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 52 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 54 条 · 倍数罚款](条文补录101.lean#L51) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 57 条 · 何时开始施行](条文补录001.lean#L41) |
| [东营市养犬管理条例](原文/东营市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 并列行为核对](条文补录2301.lean#L26) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 工作日数余量](条文补录001.lean#L54) · [第 8 条 · 可选行为记录](条文补录9901.lean#L12) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 10 条 · 日数余量](条文补录001.lean#L69) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 14 条 · 期限余量](数值规则.lean#L38) · [第 15 条 · 日数余量](条文补录001.lean#L82) · [16](东营市养犬管理条例.lean#L76) · [第 17 条 · 日数余量](条文补录001.lean#L97) · [第 18 条 · 日数余量](条文补录001.lean#L114) · [第 19 条 · 数量上限](条文补录101.lean#L65) · [第 20 条 · 立即办理](条文补录1201.lean#L39) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 22 条 · 条件义务](条文补录401.lean#L80) · [23](东营市养犬管理条例.lean#L11) · [第 24 条 · 立即办理](条文补录1201.lean#L52) · [第 25 条 · 及时办理](条文补录1201.lean#L65) · [第 26 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [第 27 条 · 数量上限](条文补录101.lean#L82) · [第 28 条 · 明示禁止分句的触发与排除](条文补录31001.lean#L9) · [第 29 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 31 条 · 并列行为核对](条文补录2301.lean#L40) · [第 32 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 33 条 · 鼓励事项](条文补录1501.lean#L82) · [第 34 条 · 罚款区间](条文补录001.lean#L133) · [第 35 条 · 罚款区间](条文补录001.lean#L154) · [第 36 条 · 罚款区间](条文补录001.lean#L170) · [37](东营市养犬管理条例.lean#L36) · [第 38 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 39 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 40 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 42 条 · 何时开始施行](条文补录001.lean#L183) |
| [东营市制定地方性法规条例](原文/东营市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 10 条 · 可选行为记录](条文补录9901.lean#L31) · [第 11 条 · 指定主体实际经办的核对](条文补录14803.lean#L10) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 13 条 · 办理程度核对](条文补录2501.lean#L26) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L133) · [第 16 条 · 可选行为记录](条文补录9901.lean#L50) · [第 17 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L39) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 29 条 · 过半数](条文补录101.lean#L100) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L93) · [第 32 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 37 条 · 派员职责核对](条文补录2801.lean#L52) · [第 38 条 · 条件义务](条文补录401.lean#L106) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 40 条 · 阶段义务](条文补录501.lean#L28) · [第 41 条 · 报告报送要求](条文补录2401.lean#L11) · [42](东营市制定地方性法规条例.lean#L13) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 过半数](条文补录101.lean#L113) · [第 46 条 · 可选决策程序](条文补录3101.lean#L54) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 48 条 · 可选办理方式](条文补录3101.lean#L68) · [第 49 条 · 阶段义务](条文补录501.lean#L41) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 51 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 53 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 55 条 · 决定审批主体](条文补录2201.lean#L12) · [第 56 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 57 条 · 过半数](条文补录101.lean#L128) · [第 58 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 59 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 60 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 61 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 62 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 63 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 64 条 · 并列行为核对](条文补录2301.lean#L54) · [第 65 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 66 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 67 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 68 条 · 条件义务](条文补录401.lean#L119) · [第 69 条 · 阶段义务](条文补录501.lean#L54) · [第 70 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 71 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 72 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 73 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 74 条 · 何时开始施行](条文补录14202.lean#L14) |
| [东营市危险废物管理条例](原文/东营市危险废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619) | 40 | [1](东营市危险废物管理条例.lean#L11) · [2](东营市危险废物管理条例.lean#L24) · [3](东营市危险废物管理条例.lean#L38) · [第 4 条 · 义务](行为规范001.lean#L140) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [6](东营市危险废物管理条例.lean#L51) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 义务](行为规范001.lean#L144) · [第 10 条 · 组织活动](条文补录1701.lean#L38) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L129) · [12](东营市危险废物管理条例.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L148) · [14](东营市危险废物管理条例.lean#L77) · [第 15 条 · 义务](行为规范001.lean#L152) · [第 16 条 · 义务](行为规范001.lean#L156) · [第 17 条 · 义务](行为规范001.lean#L160) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L164) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 23 条 · 如实提供](条文补录1201.lean#L78) · [第 24 条 · 义务](行为规范001.lean#L168) · [第 25 条 · 义务](行为规范001.lean#L172) · [第 26 条 · 义务](行为规范001.lean#L176) · [第 27 条 · 义务](行为规范001.lean#L180) · [28](东营市危险废物管理条例.lean#L91) · [第 29 条 · 义务](行为规范001.lean#L184) · [30](东营市危险废物管理条例.lean#L105) · [第 31 条 · 义务](行为规范001.lean#L188) · [32](东营市危险废物管理条例.lean#L118) · [33](东营市危险废物管理条例.lean#L131) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [35](东营市危险废物管理条例.lean#L144) · [第 36 条 · 罚款区间](条文补录001.lean#L196) · [第 37 条 · 罚款区间](数值规则.lean#L52) · [38](东营市危险废物管理条例.lean#L157) · [39](东营市危险废物管理条例.lean#L177) · [40](东营市危险废物管理条例.lean#L190) |
| [东营市城乡规划条例](原文/东营市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L142) · [5](东营市城乡规划条例.lean#L11) · [第 6 条 · 制定编制主体](条文补录2201.lean#L25) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 9 条 · 义务](行为规范001.lean#L195) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 12 条 · 分句条件义务](条文补录601.lean#L53) · [第 13 条 · 主体许可行为](条文补录901.lean#L25) · [第 14 条 · 决定审批主体](条文补录2201.lean#L38) · [第 15 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 16 条 · 日数余量](条文补录001.lean#L211) · [第 17 条 · 并列行为核对](条文补录2301.lean#L68) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 19 条 · 列举情形之一](条文补录301.lean#L93) · [20](东营市城乡规划条例.lean#L28) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 22 条 · 数量上限](条文补录101.lean#L142) · [第 23 条 · 阶段义务](条文补录501.lean#L67) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 26 条 · 并列行为核对](条文补录2301.lean#L82) · [第 27 条 · 数量上限](条文补录101.lean#L154) · [第 28 条 · 数量上限](条文补录101.lean#L166) · [第 29 条 · 数量上限](条文补录101.lean#L178) · [第 30 条 · 数量上限](条文补录101.lean#L194) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 32 条 · 阶段义务](条文补录501.lean#L80) · [第 33 条 · 数量上限](条文补录101.lean#L206) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 35 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 36 条 · 日数余量](条文补录001.lean#L226) · [第 37 条 · 制定编制主体](条文补录2201.lean#L51) · [第 38 条 · 并列两项任务](条文补录1101.lean#L65) · [第 39 条 · 并列两项任务](条文补录1101.lean#L78) · [第 40 条 · 层级权限核对](条文补录4701.lean#L58) · [第 41 条 · 数量下限](条文补录101.lean#L219) · [第 42 条 · 阶段义务](条文补录501.lean#L93) · [第 43 条 · 义务](行为规范001.lean#L199) · [第 44 条 · 条件禁止](条文补录401.lean#L145) · [第 45 条 · 期限余量](数值规则.lean#L65) · [第 46 条 · 会同办理](条文补录1201.lean#L91) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 48 条 · 责任转致核对](条文补录3301.lean#L12) · [第 49 条 · 罚款区间](条文补录001.lean#L241) · [第 50 条 · 罚款区间](条文补录001.lean#L254) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 53 条 · 何时开始施行](条文补录14202.lean#L31) |
| [东营市城镇容貌和环境卫生管理条例](原文/东营市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 公告发布主体](条文补录2201.lean#L90) · [3](东营市城镇容貌和环境卫生管理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L245) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 鼓励事项](条文补录1501.lean#L110) · [第 9 条 · 义务](行为规范001.lean#L249) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 办理管理主体](条文补录2201.lean#L103) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 标准规范核对](条文补录1401.lean#L65) · [第 16 条 · 禁止](行为规范001.lean#L253) · [第 17 条 · 禁止](行为规范001.lean#L257) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 19 条 · 义务](行为规范001.lean#L261) · [第 20 条 · 批准或同意等前提](条文补录501.lean#L119) · [第 21 条 · 明列依据与可选行为核对](条文补录7401.lean#L26) · [第 22 条 · 及时办理](条文补录1201.lean#L130) · [第 23 条 · 分句条件义务](条文补录601.lean#L118) · [第 24 条 · 数量下限](条文补录101.lean#L247) · [第 25 条 · 阶段义务](条文补录501.lean#L132) · [第 26 条 · 日数余量](条文补录001.lean#L407) · [第 27 条 · 义务](行为规范001.lean#L265) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 明示途径核对](条文补录2701.lean#L38) · [30](东营市城镇容貌和环境卫生管理条例.lean#L26) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 32 条 · 协调关系核对](条文补录2701.lean#L51) · [第 33 条 · 条件义务](条文补录401.lean#L171) · [第 34 条 · 禁止行为](条文补录001.lean#L420) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 36 条 · 鼓励事项](条文补录1501.lean#L124) · [第 37 条 · 及时办理](条文补录1201.lean#L143) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 40 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 41 条 · 加强工作](条文补录1701.lean#L51) · [第 42 条 · 并列三项任务](条文补录1101.lean#L91) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 44 条 · 义务](行为规范001.lean#L269) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 46 条 · 任一情形](条文补录001.lean#L440) · [第 47 条 · 任一情形](条文补录001.lean#L458) · [第 48 条 · 同版引款前件](条文补录10201.lean#L12) · [第 49 条 · 罚款区间](条文补录001.lean#L473) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L78) · [52](施行日期.lean#L1) |
| [东营市大气污染防治条例](原文/东营市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L174) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 义务](行为规范001.lean#L276) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 明示途径核对](条文补录2701.lean#L64) · [第 8 条 · 职责分工事项](条文补录801.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L280) · [第 10 条 · 会同职责核对](条文补录2801.lean#L65) · [第 11 条 · 直接禁止行为](条文补录14805.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L284) · [第 13 条 · 义务](行为规范001.lean#L288) · [第 14 条 · 义务](行为规范001.lean#L292) · [第 15 条 · 层级履行核对](条文补录4701.lean#L73) · [第 16 条 · 规定要求核对](条文补录1401.lean#L78) · [第 17 条 · 直接负责事项](条文补录801.lean#L86) · [第 18 条 · 制定文件](条文补录1601.lean#L220) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 阶段义务](条文补录501.lean#L145) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 23 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L296) · [第 25 条 · 数量下限](条文补录101.lean#L259) · [第 26 条 · 层级履行核对](条文补录4701.lean#L88) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 28 条 · 分句条件义务](条文补录601.lean#L131) · [第 29 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 32 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 33 条 · 清单义务适用](条文补录2001.lean#L13) · [第 34 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 35 条 · 并列行为核对](条文补录2301.lean#L96) · [第 36 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 39 条 · 义务](行为规范001.lean#L300) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L169) · [42](东营市大气污染防治条例.lean#L11) · [第 43 条 · 条件义务](条文补录401.lean#L184) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 45 条 · 罚款区间](条文补录001.lean#L486) · [第 46 条 · 罚款区间](条文补录001.lean#L499) · [第 47 条 · 罚款区间](数值规则.lean#L97) · [第 48 条 · 责令事项核对](条文补录2601.lean#L12) · [第 49 条 · 罚款区间](条文补录001.lean#L517) · [第 50 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 52 条 · 何时开始施行](条文补录14401.lean#L14) |
| [东营市文明行为促进条例](原文/东营市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L190) · [第 3 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L20) · [第 16 条 · 义务](行为规范001.lean#L24) · [第 17 条 · 义务](行为规范001.lean#L28) · [第 18 条 · 义务](行为规范001.lean#L32) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 20 条 · 单项政策用词核对](条文补录14804.lean#L10) · [第 21 条 · 鼓励事项](条文补录1501.lean#L166) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 24 条 · 条件许可行为](条文补录901.lean#L51) · [第 25 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 26 条 · 制定文件](条文补录1601.lean#L246) · [第 27 条 · 并列四项任务](条文补录1101.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L36) · [第 29 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [30](东营市文明行为促进条例.lean#L74) · [第 31 条 · 直接负责事项](条文补录801.lean#L101) · [第 32 条 · 义务](行为规范001.lean#L40) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [34](东营市文明行为促进条例.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L44) · [第 36 条 · 分句条件义务](条文补录601.lean#L144) · [37](东营市文明行为促进条例.lean#L34) · [第 38 条 · 义务](行为规范001.lean#L48) · [第 39 条 · 主体权利行使](条文补录901.lean#L64) · [第 40 条 · 周期办理](条文补录1201.lean#L156) · [第 41 条 · 并列两项任务](条文补录1101.lean#L117) · [第 42 条 · 追责前提及认定核对](条文补录14201.lean#L11) · [第 43 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 45 条 · 何时开始施行](条文补录14202.lean#L45) |
| [东营市海上交通安全条例](原文/东营市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 并列三项任务](条文补录1101.lean#L130) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 8 条 · 标准规范核对](条文补录1401.lean#L91) · [第 9 条 · 并列两项任务](条文补录1101.lean#L143) · [第 10 条 · 加强工作](条文补录1701.lean#L64) · [第 11 条 · 义务](行为规范001.lean#L307) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 15 条 · 条件义务](条文补录401.lean#L197) · [第 16 条 · 列举情形之一](条文补录301.lean#L206) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 18 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 19 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 20 条 · 条件义务](条文补录401.lean#L210) · [第 21 条 · 义务](行为规范001.lean#L311) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 23 条 · 分句条件义务](条文补录601.lean#L170) · [第 24 条 · 义务](行为规范001.lean#L315) · [第 25 条 · 直接负责事项](条文补录801.lean#L131) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 27 条 · 并列行为核对](条文补录2301.lean#L110) · [第 28 条 · 并列行为核对](条文补录2301.lean#L124) · [第 29 条 · 清单义务适用](条文补录2001.lean#L27) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 31 条 · 任一情形](条文补录001.lean#L530) · [第 32 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 34 条 · 组织职责核对](条文补录2801.lean#L78) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 36 条 · 并列三项任务](条文补录1101.lean#L156) · [第 37 条 · 义务与禁止](条文补录601.lean#L183) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 39 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 41 条 · 条件义务](条文补录401.lean#L223) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 44 条 · 健全或完善事项](条文补录1601.lean#L298) · [第 45 条 · 制定文件](条文补录1601.lean#L311) · [第 46 条 · 并列两项任务](条文补录1101.lean#L169) · [第 47 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 48 条 · 罚款区间](条文补录001.lean#L547) · [第 49 条 · 罚款区间](数值规则.lean#L110) · [第 50 条 · 罚款区间](条文补录001.lean#L560) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [54](东营市海上交通安全条例.lean#L11) · [第 55 条 · 何时开始施行](条文补录001.lean#L573) |
| [东营市海岸带保护条例](原文/东营市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L228) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 并列两项任务](条文补录1101.lean#L182) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 9 条 · 义务](行为规范001.lean#L322) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 11 条 · 办理程度核对](条文补录2501.lean#L39) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 14 条 · 并列两项任务](条文补录1101.lean#L195) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 16 条 · 两项禁止](条文补录601.lean#L196) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L103) · [20](东营市海岸带保护条例.lean#L11) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 22 条 · 明示途径核对](条文补录2701.lean#L90) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 30 条 · 加强工作](条文补录1701.lean#L77) · [第 31 条 · 制定文件](条文补录1601.lean#L324) · [第 32 条 · 条件义务](条文补录401.lean#L236) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 34 条 · 分句条件义务](条文补录601.lean#L209) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 36 条 · 罚款区间](数值规则.lean#L123) · [第 37 条 · 罚款区间](条文补录001.lean#L586) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 39 条 · 何时开始施行](条文补录14401.lean#L28) |
| [东营市湿地保护条例](原文/东营市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4) | 40 | [1](东营市湿地保护条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 数量上限](条文补录101.lean#L271) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L329) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L333) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 12 条 · 明确事项核对](条文补录3001.lean#L25) · [第 13 条 · 条件义务](条文补录401.lean#L249) · [第 14 条 · 义务与禁止](条文补录601.lean#L222) · [15](东营市湿地保护条例.lean#L24) · [第 16 条 · 各级职责](条文补录701.lean#L79) · [第 17 条 · 制定编制主体](条文补录2201.lean#L116) · [第 18 条 · 登记备案要求](条文补录2401.lean#L24) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 20 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [21](东营市湿地保护条例.lean#L37) · [第 22 条 · 办理程度核对](条文补录2501.lean#L52) · [第 23 条 · 鼓励事项](条文补录1501.lean#L194) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L82) · [25](东营市湿地保护条例.lean#L50) · [第 26 条 · 征求职责核对](条文补录2801.lean#L117) · [第 27 条 · 数量上限](条文补录101.lean#L283) · [第 28 条 · 义务](行为规范001.lean#L337) · [第 29 条 · 主体许可行为](条文补录901.lean#L77) · [第 30 条 · 明示途径核对](条文补录2701.lean#L103) · [第 31 条 · 层级履行核对](条文补录4701.lean#L103) · [第 32 条 · 层级履行核对](条文补录4701.lean#L118) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 34 条 · 会同办理](条文补录1201.lean#L169) · [第 35 条 · 义务](行为规范001.lean#L341) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 37 条 · 罚款区间](条文补录001.lean#L599) · [第 38 条 · 罚款区间](数值规则.lean#L136) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 40 条 · 何时开始施行](条文补录001.lean#L612) |
| [东营市爱国卫生条例](原文/东营市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854) | 42 | [1](东营市爱国卫生条例.lean#L11) · [2](东营市爱国卫生条例.lean#L24) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 层级履行核对](条文补录4701.lean#L133) · [第 5 条 · 组织开展活动](条文补录1701.lean#L90) · [第 6 条 · 适用语境与履行义务](条文补录14204.lean#L11) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [9](东营市爱国卫生条例.lean#L38) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 11 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 14 条 · 义务](行为规范001.lean#L348) · [第 15 条 · 义务](行为规范001.lean#L352) · [第 16 条 · 义务](行为规范001.lean#L356) · [17](东营市爱国卫生条例.lean#L61) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 19 条 · 义务](行为规范001.lean#L360) · [20](东营市爱国卫生条例.lean#L80) · [第 21 条 · 义务](行为规范001.lean#L364) · [第 22 条 · 义务](行为规范001.lean#L368) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [24](东营市爱国卫生条例.lean#L95) · [第 25 条 · 义务](行为规范001.lean#L372) · [第 26 条 · 组织职责核对](条文补录2801.lean#L130) · [第 27 条 · 条件义务](条文补录401.lean#L262) · [28](东营市爱国卫生条例.lean#L108) · [第 29 条 · 阶段义务](条文补录501.lean#L158) · [第 30 条 · 义务](行为规范001.lean#L376) · [第 31 条 · 并列义务](条文补录401.lean#L275) · [第 32 条 · 指定主体实际经办的核对](条文补录14203.lean#L27) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 34 条 · 义务](行为规范001.lean#L380) · [第 35 条 · 主体权利行使](条文补录901.lean#L90) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 37 条 · 法律法规转致](条文补录1001.lean#L169) · [第 38 条 · 同版引条前件](条文补录10201.lean#L30) · [第 39 条 · 罚款区间](数值规则.lean#L149) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L182) · [41](东营市爱国卫生条例.lean#L134) · [第 42 条 · 何时开始施行](条文补录001.lean#L625) |
| [东营市生活垃圾分类管理条例](原文/东营市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L244) · [3](东营市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L92) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 分句条件义务](条文补录601.lean#L235) · [第 7 条 · 主体权利行使](条文补录901.lean#L103) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 9 条 · 并列三项任务](条文补录1101.lean#L208) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 11 条 · 职责分工事项](条文补录801.lean#L176) · [第 12 条 · 加强工作](条文补录1701.lean#L103) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 14 条 · 参照依据与可比性记录](条文补录14802.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L387) · [第 16 条 · 义务](行为规范001.lean#L391) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 19 条 · 分句条件义务](条文补录601.lean#L248) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 22 条 · 条件义务](条文补录401.lean#L288) · [第 23 条 · 两项禁止](条文补录601.lean#L261) · [第 24 条 · 分项义务](条文补录301.lean#L261) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 26 条 · 义务](行为规范001.lean#L395) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 30 条 · 鼓励事项](条文补录1501.lean#L222) · [第 31 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 32 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 33 条 · 条件义务](条文补录401.lean#L301) · [第 34 条 · 并列两项任务](条文补录1101.lean#L221) · [第 35 条 · 责任转致核对](条文补录3301.lean#L26) · [第 36 条 · 罚款区间](条文补录001.lean#L638) · [第 37 条 · 罚款区间](数值规则.lean#L162) · [第 38 条 · 罚款区间](条文补录001.lean#L651) · [第 39 条 · 何时开始施行](条文补录14202.lean#L59) |
| [东营市社会治理网格化服务管理条例](原文/东营市社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L282) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [4](东营市社会治理网格化服务管理条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 8 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L402) · [第 10 条 · 义务](行为规范001.lean#L406) · [第 11 条 · 制定编制主体](条文补录2201.lean#L129) · [第 12 条 · 全部条件](条文补录001.lean#L664) · [第 13 条 · 义务](行为规范001.lean#L410) · [第 14 条 · 义务](行为规范001.lean#L414) · [第 15 条 · 义务](行为规范001.lean#L418) · [第 16 条 · 义务](行为规范001.lean#L422) · [17](东营市社会治理网格化服务管理条例.lean#L27) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 20 条 · 条件义务](条文补录401.lean#L314) · [第 21 条 · 义务](行为规范001.lean#L426) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 23 条 · 义务](行为规范001.lean#L430) · [第 24 条 · 义务](行为规范001.lean#L434) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 28 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 30 条 · 何时开始施行](条文补录001.lean#L682) |
| [东营市黄河三角洲生态保护与修复条例](原文/东营市黄河三角洲生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc) | 63 | [1](东营市黄河三角洲生态保护与修复条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 4 条 · 层级履行核对](条文补录4701.lean#L163) · [第 5 条 · 义务](行为规范001.lean#L456) · [6](东营市黄河三角洲生态保护与修复条例.lean#L24) · [第 7 条 · 加强工作](条文补录1701.lean#L155) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 组织开展活动](条文补录1701.lean#L168) · [第 10 条 · 义务](行为规范001.lean#L460) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 12 条 · 组织职责核对](条文补录2801.lean#L169) · [第 13 条 · 义务与禁止](条文补录601.lean#L274) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 条件义务](条文补录401.lean#L353) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 17 条 · 层级履行核对](条文补录4701.lean#L178) · [第 18 条 · 并列原则核对](条文补录1401.lean#L130) · [第 19 条 · 办理程度核对](条文补录2501.lean#L78) · [第 20 条 · 义务](行为规范001.lean#L464) · [第 21 条 · 义务](行为规范001.lean#L468) · [第 22 条 · 加强工作](条文补录1701.lean#L181) · [第 23 条 · 层级履行核对](条文补录4701.lean#L193) · [第 24 条 · 层级履行核对](条文补录4701.lean#L208) · [第 25 条 · 各级职责](条文补录701.lean#L105) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 28 条 · 加强工作](条文补录1701.lean#L194) · [第 29 条 · 并列三项任务](条文补录1101.lean#L286) · [第 30 条 · 义务](行为规范001.lean#L472) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 33 条 · 义务](行为规范001.lean#L476) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 35 条 · 义务](行为规范001.lean#L480) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 37 条 · 并列三项任务](条文补录1101.lean#L299) · [第 38 条 · 并列三项任务](条文补录1101.lean#L312) · [第 39 条 · 层级履行核对](条文补录4701.lean#L223) · [第 40 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 41 条 · 并列两项任务](条文补录1101.lean#L325) · [第 42 条 · 编制文件](条文补录1601.lean#L415) · [43](东营市黄河三角洲生态保护与修复条例.lean#L37) · [第 44 条 · 层级履行核对](条文补录4701.lean#L238) · [第 45 条 · 列举情形择一核对](条文补录4201.lean#L53) · [46](东营市黄河三角洲生态保护与修复条例.lean#L50) · [第 47 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 48 条 · 并列三项任务](条文补录1101.lean#L338) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 50 条 · 义务](行为规范001.lean#L484) · [第 51 条 · 并列三项任务](条文补录1101.lean#L351) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 53 条 · 义务](行为规范001.lean#L488) · [第 54 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 55 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 56 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 57 条 · 周期办理](条文补录1201.lean#L182) · [第 58 条 · 公示公开要求](条文补录2401.lean#L37) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 60 条 · 倍数罚款](条文补录101.lean#L295) · [第 61 条 · 罚款区间](数值规则.lean#L175) · [第 62 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 63 条 · 何时开始施行](条文补录14202.lean#L73) |
| [东营市优化营商环境条例](原文/东营市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 8 条 · 工作日数余量](条文补录001.lean#L14) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L55) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 并列两项任务](条文补录1101.lean#L13) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L59) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 并列行为核对](条文补录2301.lean#L12) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L63) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 25 条 · 明确事项核对](条文补录3001.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L67) · [第 27 条 · 并列义务](条文补录401.lean#L15) · [第 28 条 · 期限余量](数值规则.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L71) · [第 30 条 · 义务](行为规范001.lean#L75) · [第 31 条 · 编制文件](条文补录1601.lean#L64) · [第 32 条 · 义务](行为规范001.lean#L79) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 34 条 · 层级履行核对](条文补录4701.lean#L13) · [第 35 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L83) · [第 37 条 · 数量下限](条文补录101.lean#L13) · [第 38 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 39 条 · 并列五项任务](条文补录1101.lean#L26) · [第 40 条 · 层级履行核对](条文补录4701.lean#L28) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 42 条 · 逐年办理](条文补录1201.lean#L13) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 44 条 · 义务](行为规范001.lean#L87) · [第 45 条 · 何时开始施行](条文补录001.lean#L28) |
| [东营市城市供水条例](原文/东营市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L206) · [第 10 条 · 义务](行为规范001.lean#L210) · [第 11 条 · 义务](行为规范001.lean#L214) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 13 条 · 日数余量](条文补录001.lean#L267) · [第 14 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 周期办理](条文补录1201.lean#L104) · [第 18 条 · 制定编制主体](条文补录2201.lean#L64) · [第 19 条 · 义务](行为规范001.lean#L218) · [第 20 条 · 禁止行为](条文补录001.lean#L282) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 23 条 · 工作日数余量](条文补录001.lean#L303) · [第 24 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L131) · [第 26 条 · 义务](行为规范001.lean#L222) · [第 27 条 · 义务](行为规范001.lean#L226) · [第 28 条 · 期限余量](数值规则.lean#L83) · [第 29 条 · 制定编制主体](条文补录2201.lean#L77) · [第 30 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 31 条 · 分句条件义务](条文补录601.lean#L79) · [第 32 条 · 分句条件禁止](条文补录601.lean#L92) · [第 33 条 · 条件权利行使](条文补录901.lean#L38) · [第 34 条 · 阶段义务](条文补录501.lean#L106) · [第 35 条 · 鼓励事项](条文补录1501.lean#L96) · [第 36 条 · 分项禁止](条文补录301.lean#L153) · [第 37 条 · 规定要求核对](条文补录1401.lean#L39) · [第 38 条 · 义务](行为规范001.lean#L230) · [第 39 条 · 立即办理](条文补录1201.lean#L117) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 41 条 · 规定要求核对](条文补录1401.lean#L52) · [第 42 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录14801.lean#L12) · [第 44 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 45 条 · 义务](行为规范001.lean#L234) · [第 46 条 · 提前量](条文补录101.lean#L235) · [第 47 条 · 义务](行为规范001.lean#L238) · [第 48 条 · 罚款区间](条文补录001.lean#L317) · [第 49 条 · 罚款区间](条文补录001.lean#L335) · [第 50 条 · 罚款区间](条文补录001.lean#L348) · [第 51 条 · 罚款区间](条文补录001.lean#L364) · [第 52 条 · 罚款区间](条文补录001.lean#L381) · [第 53 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 54 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 56 条 · 何时开始施行](条文补录001.lean#L394) |
| [东营市节水控水管理办法](原文/东营市节水控水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 4 条 · 条件禁止](条文补录401.lean#L327) · [第 5 条 · 义务](行为规范001.lean#L441) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 并列两项任务](条文补录1101.lean#L234) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 9 条 · 可选办理方式](条文补录3101.lean#L96) · [第 10 条 · 层级履行核对](条文补录4701.lean#L148) · [第 11 条 · 并列两项任务](条文补录1101.lean#L247) · [第 12 条 · 义务](行为规范001.lean#L445) · [第 13 条 · 义务](行为规范001.lean#L449) · [第 14 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 18 条 · 推进职责核对](条文补录2801.lean#L156) · [第 19 条 · 办理程度核对](条文补录2501.lean#L65) · [第 20 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 21 条 · 并列两项任务](条文补录1101.lean#L260) · [第 22 条 · 并列三项任务](条文补录1101.lean#L273) · [第 23 条 · 组织开展活动](条文补录1701.lean#L116) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 25 条 · 加强工作](条文补录1701.lean#L129) · [第 26 条 · 加强工作](条文补录1701.lean#L142) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 28 条 · 何时开始施行](条文补录001.lean#L695) |
