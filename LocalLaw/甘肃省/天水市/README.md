# 天水市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 379 / 379 个可计条号，其中 368 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [天水市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235)

索引公布日 2024-08-15，施行日 2024-08-15。

> 第七条　市人民代表大会常务委员会制定除应当由市人民代表大会制定的地方性法规以外的其他地方性法规。在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则和精神相抵触。

[第 7 条 · 闭会期间常委会部分补充修改的限制 · 查看 Lean 形式化](天水市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间常委会部分补充修改的限制。常委会部分补充修改人代会制定的法规须在闭会期间，且不得抵触原法规基本原则和精神 -/
def partialAmendmentPreservesBasicPrinciplesRule (assemblyInRecess consistentWithBasicPrinciplesAndSpirit : Bool) : Bool :=
  assemblyInRecess && consistentWithBasicPrinciplesAndSpirit
theorem partialAmendmentPreservesBasicPrinciples (assemblyInRecess consistentWithBasicPrinciplesAndSpirit : Bool) : partialAmendmentPreservesBasicPrinciplesRule assemblyInRecess consistentWithBasicPrinciplesAndSpirit = true → consistentWithBasicPrinciplesAndSpirit = true := by
  cases assemblyInRecess <;> cases consistentWithBasicPrinciplesAndSpirit <;> decide
example : partialAmendmentPreservesBasicPrinciplesRule true true = true := by decide
example : partialAmendmentPreservesBasicPrinciplesRule true false = false := by decide
```

</details>

> 第十二条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市或者有关区域内实施。

[第 12 条 · 建立区域协同立法工作机制 · 查看 Lean 形式化](天水市人民代表大会及其常务委员会立法条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建立区域协同立法工作机制。根据区域协调发展需要，可以会同相关市级人大及其常委会建立机制 -/
def regionalMechanismRequiresJointActionRule (regionalCoordinationNeed jointActionWithRelevantLegislatures : Bool) : Bool :=
  regionalCoordinationNeed && jointActionWithRelevantLegislatures
theorem regionalMechanismRequiresJointAction (regionalCoordinationNeed jointActionWithRelevantLegislatures : Bool) : regionalMechanismRequiresJointActionRule regionalCoordinationNeed jointActionWithRelevantLegislatures = true → jointActionWithRelevantLegislatures = true := by
  cases regionalCoordinationNeed <;> cases jointActionWithRelevantLegislatures <;> decide
example : regionalMechanismRequiresJointActionRule true true = true := by decide
example : regionalMechanismRequiresJointActionRule true false = false := by decide
```

</details>

> 第二十三条　起草地方性法规草案，应当把创制性立法的内容、解决本地实际问题的内容和贯彻保障上位法的具体落实措施作为法规设计的重点；属于机构设置和编制管理等由政府可以自行解决的事项一般不予规定。

[第 23 条 · 地方性法规草案的设计重点 · 查看 Lean 形式化](天水市人民代表大会及其常务委员会立法条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规草案的设计重点。法规设计应重视本地实际问题、创制性内容和上位法具体落实措施；本模型覆盖本地问题和落实措施两项 -/
def draftFocusIncludesImplementationRule (addressesLocalProblems specifiesHigherLawImplementation : Bool) : Bool :=
  addressesLocalProblems && specifiesHigherLawImplementation
theorem draftFocusIncludesImplementation (addressesLocalProblems specifiesHigherLawImplementation : Bool) : draftFocusIncludesImplementationRule addressesLocalProblems specifiesHigherLawImplementation = true → specifiesHigherLawImplementation = true := by
  cases addressesLocalProblems <;> cases specifiesHigherLawImplementation <;> decide
example : draftFocusIncludesImplementationRule true true = true := by decide
example : draftFocusIncludesImplementationRule true false = false := by decide
```

</details>

> 第三十八条　市人民代表大会常务委员会会议第一次审议地方性法规案，先在全体会议上听取提案人作关于地方性法规草案的说明，并听取有关专门委员会的审议意见报告或者常务委员会有关工作机构的研究意见报告，再由分组会议就立法的必要性、可行性和地方性法规草案中的主要问题进行审议。

[第 38 条 · 常委会第一次审议的先后顺序 · 查看 Lean 形式化](天水市人民代表大会及其常务委员会立法条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会第一次审议的先后顺序。先在全体会议听取说明和报告，后由分组会议审议，阶段序号按会议进程递增 -/
def firstReadingOrder (plenaryHearings groupReview : Nat) : Prop :=
  plenaryHearings < groupReview
theorem firstReadingRequiresDistinctStages (plenaryHearings groupReview : Nat)
    (ordered : firstReadingOrder plenaryHearings groupReview) :
    plenaryHearings ≠ groupReview := Nat.ne_of_lt ordered
example : firstReadingOrder 1 2 := by unfold firstReadingOrder; decide
example : ¬ firstReadingOrder 2 1 := by unfold firstReadingOrder; decide
```

</details>

> 第五十九条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。

[第 59 条 · 同等效力的适用范围 · 查看 Lean 形式化](天水市人民代表大会及其常务委员会立法条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等效力的适用范围。市人大常委会的地方性法规解释与地方性法规具有同等效力；其他说明不由本条赋予此效力 -/
inductive LegislativeDocument where
  | localRegulation | standingCommitteeInterpretation | otherExplanation
def localRegulationEffect : LegislativeDocument → Bool
  | .localRegulation | .standingCommitteeInterpretation => true
  | .otherExplanation => false
theorem standingInterpretationSharesRegulationEffect :
    localRegulationEffect .standingCommitteeInterpretation = localRegulationEffect .localRegulation := rfl
example : localRegulationEffect .standingCommitteeInterpretation = true := by decide
example : localRegulationEffect .otherExplanation = false := by decide
```

</details>

### [天水市伏羲文化保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d)

索引公布日 2023-10-25，施行日 2023-11-01。

> 第三条　本条例所称伏羲文化保护传承对象包括：本市行政区域内的伏羲庙、卦台山等与伏羲相关的古建筑、古遗址及文物，伏羲祭典，有关的民俗、口头传说及其文字记录等非物质文化遗产。

[第 3 条 · 市域内两类伏羲文化保护传承对象 · 查看 Lean 形式化](天水市伏羲文化保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市域内两类伏羲文化保护传承对象。以市域内已认定的伏羲相关古迹文物或相关非遗为本模型两类对象 -/
def relevantRelicIncludedRule (localRelevantSiteOrRelic localRelevantIntangibleHeritage : Bool) : Bool :=
  localRelevantSiteOrRelic || localRelevantIntangibleHeritage
theorem relevantRelicIncluded (localRelevantSiteOrRelic localRelevantIntangibleHeritage : Bool) : localRelevantSiteOrRelic = true → relevantRelicIncludedRule localRelevantSiteOrRelic localRelevantIntangibleHeritage = true := by
  cases localRelevantSiteOrRelic <;> cases localRelevantIntangibleHeritage <;> decide
example : relevantRelicIncludedRule true false = true := by decide
example : relevantRelicIncludedRule false false = false := by decide
```

</details>

> 第四条　伏羲文化保护传承应当坚持中国共产党的领导，坚持以人民为中心，坚持创造性转化、创新性发展，贯彻保护为主、抢救第一、合理利用、传承发展的工作方针，坚持统筹规划、科学保护，坚持政府负责、部门协同、社会参与的原则。

[第 4 条 · 保护传承的统筹规划与科学保护 · 查看 Lean 形式化](天水市伏羲文化保护传承条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护传承的统筹规划与科学保护。保护传承坚持统筹规划和科学保护 -/
def coordinatedPlanRequiresScientificProtectionRule (coordinatedPlanning scientificProtection : Bool) : Bool :=
  coordinatedPlanning && scientificProtection
theorem coordinatedPlanRequiresScientificProtection (coordinatedPlanning scientificProtection : Bool) : coordinatedPlanRequiresScientificProtectionRule coordinatedPlanning scientificProtection = true → scientificProtection = true := by
  cases coordinatedPlanning <;> cases scientificProtection <;> decide
example : coordinatedPlanRequiresScientificProtectionRule true true = true := by decide
example : coordinatedPlanRequiresScientificProtectionRule true false = false := by decide
```

</details>

### [天水市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf)

索引公布日 2021-04-25，施行日 2021-08-01。

> 第二条　本市行政区域内犬只的饲养、经营以及管理等相关活动，适用本条例。
> 军用、警用、应急搜救以及动物园、科研机构等因特定工作需要饲养犬只的，不适用本条例。

[第 2 条 · 地域与用途范围 · 查看 Lean 形式化](天水市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与用途范围。市域内相关活动适用，因特定工作需要饲养的犬只除外 -/
def coverageExcludesSpecialWorkRule (localActivity ordinaryPurpose : Bool) : Bool :=
  localActivity && ordinaryPurpose
theorem coverageExcludesSpecialWork (localActivity ordinaryPurpose : Bool) : coverageExcludesSpecialWorkRule localActivity ordinaryPurpose = true → ordinaryPurpose = true := by
  cases localActivity <;> cases ordinaryPurpose <;> decide
example : coverageExcludesSpecialWorkRule true true = true := by decide
example : coverageExcludesSpecialWorkRule true false = false := by decide
```

</details>

> 第五条　严格管理区内实行养犬登记制度和犬只狂犬病免疫制度。
> 一般管理区内实行犬只狂犬病免疫制度。

[第 5 条 · 登记制度的区域区分 · 查看 Lean 形式化](天水市养犬管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记制度的区域区分。严格管理区实行登记制度 -/
inductive DogManagementZone where
  | strict | general
def dogRegistrationScheme : DogManagementZone → Option Unit
  | .strict => some ()
  | .general => none
theorem strictZoneRegistration (zone : DogManagementZone) :
    dogRegistrationScheme zone = some () ↔ zone = .strict := by
  cases zone <;> simp [dogRegistrationScheme]
example : dogRegistrationScheme .strict = some () := by decide
example : dogRegistrationScheme .general = none := by decide
```

</details>

> 第七条　市、县区人民政府负责本条例的组织实施，并建立由公安、城市管理行政执法、农业农村（畜牧兽医）、卫生健康、市场监管、住建、财政等部门参加的养犬管理工作协调机制，协调解决养犬管理中的相关问题，将养犬管理经费纳入财政预算保障。
> 市、县区公安机关主管辖区内的养犬管理工作，其他有关行政部门在各自的职责范围内，负责养犬管理工作。
> 乡镇人民政府和街道办事处协助做好养犬管理工作。

[第 7 条 · 政府实施保障 · 查看 Lean 形式化](天水市养犬管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府实施保障。市、县区人民政府建立协调机制并提供预算保障 -/
def coordinationRequiresBudgetRule (mechanismEstablished budgetProvided : Bool) : Bool :=
  mechanismEstablished && budgetProvided
theorem coordinationRequiresBudget (mechanismEstablished budgetProvided : Bool) : coordinationRequiresBudgetRule mechanismEstablished budgetProvided = true → budgetProvided = true := by
  cases mechanismEstablished <;> cases budgetProvided <;> decide
example : coordinationRequiresBudgetRule true true = true := by decide
example : coordinationRequiresBudgetRule true false = false := by decide
```

</details>

> 第八条　公安机关履行下列职责:
> （一）负责养犬登记工作，并建立电子档案；
> （二）对未经登记养犬、饲养禁养犬和违法携犬出户的行为进行查处；
> （三）查处犬只扰民，放任、驱使犬只恐吓、伤害他人的案件；
> （四）其他依法应当履行的职责。

[第 8 条 · 登记和档案职责 · 查看 Lean 形式化](天水市养犬管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记和档案职责。公安机关负责登记并建立电子档案 -/
def registrationIncludesElectronicArchiveRule (registrationAdministered electronicArchiveEstablished : Bool) : Bool :=
  registrationAdministered && electronicArchiveEstablished
theorem registrationIncludesElectronicArchive (registrationAdministered electronicArchiveEstablished : Bool) : registrationIncludesElectronicArchiveRule registrationAdministered electronicArchiveEstablished = true → electronicArchiveEstablished = true := by
  cases registrationAdministered <;> cases electronicArchiveEstablished <;> decide
example : registrationIncludesElectronicArchiveRule true true = true := by decide
example : registrationIncludesElectronicArchiveRule true false = false := by decide
```

</details>

> 第二十三条　县区人民政府可以通过组织建设、购买服务或者其他方式建立犬只留检收容场所。犬只留检收容场所的管理运行应当符合法律法规规定的动物防疫条件要求。
> 犬只留检收容场所应当建立相关的工作制度，负责接收扣押、弃养及流浪的犬只。对留检收容的犬只必须予以免疫，并提供必要的饲养条件和治疗措施。
> 犬只留检收容场所应当采取有效措施防止犬只繁殖。

[第 23 条 · 县区政府设立场所的列举方式 · 查看 Lean 形式化](天水市养犬管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县区政府设立场所的列举方式。可通过组织建设或购买服务设立场所，也可采用其他方式；本模型只覆盖前两种明列方式 -/
def constructionIsListedShelterRouteRule (organizesConstruction purchasesServices : Bool) : Bool :=
  organizesConstruction || purchasesServices
theorem constructionIsListedShelterRoute (organizesConstruction purchasesServices : Bool) : organizesConstruction = true → constructionIsListedShelterRouteRule organizesConstruction purchasesServices = true := by
  cases organizesConstruction <;> cases purchasesServices <;> decide
example : constructionIsListedShelterRouteRule true false = true := by decide
example : constructionIsListedShelterRouteRule false false = false := by decide
```

</details>

> 第二十六条　任何单位和个人发现严格管理区内的流浪犬只，可以将其送交犬只留检收容场所或者报告城市管理行政执法部门，由城市管理行政执法部门捕捉后送犬只留检收容场所。

[第 26 条 · 严格管理区流浪犬的送交和报告 · 查看 Lean 形式化](天水市养犬管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严格管理区流浪犬的送交和报告。发现者可直送留检收容场所或向城管行政执法部门报告 -/
def directDeliveryIsOneRouteRule (deliversToShelter reportsToEnforcement : Bool) : Bool :=
  deliversToShelter || reportsToEnforcement
theorem directDeliveryIsOneRoute (deliversToShelter reportsToEnforcement : Bool) : deliversToShelter = true → directDeliveryIsOneRouteRule deliversToShelter reportsToEnforcement = true := by
  cases deliversToShelter <;> cases reportsToEnforcement <;> decide
example : directDeliveryIsOneRouteRule true false = true := by decide
example : directDeliveryIsOneRouteRule false false = false := by decide
```

</details>

> 第二十八条　未对犬只采取安全措施造成他人损害的，养犬人应当立即将受害人送至医疗卫生机构进行诊治，并依法承担法律责任。
> 养犬人应当在二十四小时之内将伤人犬只送至农业农村（畜牧兽医）部门进行传染病检疫，并将检疫情况报送公安机关载入犬只登记电子档案。相关费用由养犬人承担。

[第 28 条 · 伤人犬只检疫记录的报送与归档 · 查看 Lean 形式化](天水市养犬管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 伤人犬只检疫记录的报送与归档。检疫情况报公安机关载入犬只登记电子档案 -/
def injuryReportRequiresRegistryEntryRule (reportedToPolice enteredInDogRegistry : Bool) : Bool :=
  reportedToPolice && enteredInDogRegistry
theorem injuryReportRequiresRegistryEntry (reportedToPolice enteredInDogRegistry : Bool) : injuryReportRequiresRegistryEntryRule reportedToPolice enteredInDogRegistry = true → enteredInDogRegistry = true := by
  cases reportedToPolice <;> cases enteredInDogRegistry <;> decide
example : injuryReportRequiresRegistryEntryRule true true = true := by decide
example : injuryReportRequiresRegistryEntryRule true false = false := by decide
```

</details>

> 第三十一条　除导盲犬、扶助犬外，禁止携带犬只进入下列区域：
> （一）本条例第四条第二款规定的禁止养犬区；
> （二）博物馆、图书馆、美术馆、影剧院、体育场、少年儿童活动场所、会展中心等公共文化娱乐场所；
> （三）候车（机）厅等公共场所；
> （四）文物保护单位；
> （五）餐饮场所、宾馆、商场、公共浴室。
> 除前款规定外，其他单位和个人有权决定其经营或者管理的场所禁止携带犬只进入，但应当设置明显的标识。

[第 31 条 · 条例列明区域的携犬禁入适用条件 · 查看 Lean 形式化](天水市养犬管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例列明区域的携犬禁入适用条件。列明区域禁止携犬进入，导盲犬和扶助犬除外 -/
def listedAreaBanRespectsAssistanceExceptionRule (listedArea nonExemptDog : Bool) : Bool :=
  listedArea && nonExemptDog
theorem listedAreaBanRespectsAssistanceException (listedArea nonExemptDog : Bool) : listedAreaBanRespectsAssistanceExceptionRule listedArea nonExemptDog = true → nonExemptDog = true := by
  cases listedArea <;> cases nonExemptDog <;> decide
example : listedAreaBanRespectsAssistanceExceptionRule true true = true := by decide
example : listedAreaBanRespectsAssistanceExceptionRule true false = false := by decide
```

</details>

> 第三十八条　违反本条例第二十一条、第二十二条第一款规定，未持有有效的犬只免疫证明的，或者未按规定对犬只进行狂犬病疫苗免疫接种的，由农业农村（畜牧兽医）部门依照相关法律法规的规定处理。

[第 38 条 · 列明违规情形的主管部门处理触发条件 · 查看 Lean 形式化](天水市养犬管理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明违规情形的主管部门处理触发条件。无有效免疫证明或未按规定接种的，由农业农村部门依法处理 -/
def missingProofTriggersHandlingRule (missingValidProof missedRequiredVaccination : Bool) : Bool :=
  missingValidProof || missedRequiredVaccination
theorem missingProofTriggersHandling (missingValidProof missedRequiredVaccination : Bool) : missingValidProof = true → missingProofTriggersHandlingRule missingValidProof missedRequiredVaccination = true := by
  cases missingValidProof <;> cases missedRequiredVaccination <;> decide
example : missingProofTriggersHandlingRule true false = true := by decide
example : missingProofTriggersHandlingRule false false = false := by decide
```

</details>

### [天水市城区引洮供水工程设施保护条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83)

索引公布日 2020-07-15，施行日 2020-08-01。

> 第十条　城区引洮供水工程的管理和保护范围，在市人民政府组织下，由工程沿线县区人民政府，本着有利于城区引洮供水工程设施管理和安全运行的原则，结合省人民政府的有关规定和实际情况，合理划定。

[第 10 条 · 管理和保护范围划定的机关分工 · 查看 Lean 形式化](天水市城区引洮供水工程设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理和保护范围划定的机关分工。由市政府组织，工程沿线县区政府划定。 -/
def designationRolesMet (cityOrganized designatedByAlongRouteCountyOrDistrict : Bool) : Bool :=
  cityOrganized && designatedByAlongRouteCountyOrDistrict

theorem cityOrganizationRequired (d : Bool) :
    designationRolesMet false d = false := by
  cases d <;> decide

example : designationRolesMet true true = true := by decide
example : designationRolesMet false true = false := by decide
```

</details>

> 第十二条　在城区引洮供水工程的管理和保护范围内，任何单位和个人不得有下列行为：
> （一）侵占、毁坏工程及堤防、护岸等有关设施；
> （二）爆破、打井、采石、取土、采砂、淘金、建房、建窑、建坟、炸石、修建鱼池、垦种渠堤、堆放废弃物；
> （三）违反限重规定，驾驶机动车辆在暗渠、输（供）水管道、调蓄水池堤坝等设施之上行驶;
> （四）擅自损毁工程安全隔离设施、界碑、界桩，擅自移动、覆盖、涂改工程保护标识等；
> （五）擅自启闭工程闸门、阀门或者其他设施、设备等;
> （六）在通讯、电力专用线路上非法架线和接线；
> （七）其他影响工程运行或危害工程安全的行为。

[第 12 条 · 第二项保护范围内堆放废弃物 · 查看 Lean 形式化](天水市城区引洮供水工程设施保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项保护范围内堆放废弃物。任何单位和个人不得在管理和保护范围内堆放废弃物。 -/
def wastePilingProhibited (inManagedOrProtectedArea piledWaste : Bool) : Bool :=
  inManagedOrProtectedArea && piledWaste

theorem wastePilingInProtectedAreaProhibited (a : Bool) :
    wastePilingProhibited a true = a := by
  cases a <;> decide

example : wastePilingProhibited true true = true := by decide
example : wastePilingProhibited false true = false := by decide
```

</details>

### [天水市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第七条　公民应当维护公共秩序，自觉遵守下列规定：
> （一）在公共场所举止文明，衣着得体，使用礼貌用语，不大声喧哗；
> （二）开展娱乐、健身、商业宣传等活动，合理使用场地、音响器材，不影响他人工作和生活；
> （三）不违规占道经营、擅自摆摊设点；
> （四）观看文艺演出、体育比赛、各类展览等，服从现场管理，不影响他人和公共秩序；
> （五）在爱国主义教育基地、英雄烈士纪念场所参观、瞻仰、纪念，遵守礼仪规范和祭扫制度；
> （六）乘坐公共交通工具、电梯，依次排队，有序上下，主动为老、幼、病、残、孕乘客让座或者让行；
> （七）文明就医，遵守医疗秩序，尊重和服从医护人员的指导和管理，通过合法途径处理医疗纠纷；
> （八）文明旅游，遵守景区景点秩序，不得刻画、涂污、攀爬文物古迹、景区景观和旅游设施，不违反规定拍照、摄像、触摸文物；
> （九）在公共场所咳嗽、打喷嚏遮掩口鼻，患有传染性呼吸道疾病佩戴口罩；
> （十）遇突发性事件，服从现场指挥，配合应急处置，不盲目聚集、围观、起哄；
> （十一）法律、法规的其他规定。

[第 7 条 · 第六项公共交通工具和电梯排队 · 查看 Lean 形式化](天水市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项公共交通工具和电梯排队。乘坐公共交通工具或电梯时应依次排队。 -/
def queueRequirementMet (applicable queued : Bool) : Bool :=
  !applicable || queued

theorem noQueueFailsWhenApplicable (q : Bool) :
    queueRequirementMet true q = q := by
  cases q <;> decide

example : queueRequirementMet true true = true := by decide
example : queueRequirementMet true false = false := by decide
```

</details>

> 第八条　公民应当维护公共利益，自觉遵守下列规定：
> （一）不得从建筑物、构筑物中向外抛掷物品；
> （二）不得毁坏文化体育、环境卫生、园林绿化、道路交通、公益广告、安全防护等公共设施；
> （三）不得损毁公共场所花草树木；
> （四）操控飞行器，不得危害公共安全和损害他人合法权益；
> （五）文明上网，诚信用网，远离不良网站，不得编造、发布、传播虚假、迷信、淫秽、暴力等不良信息危害网络秩序和安全；
> （六）法律、法规的其他规定。

[第 8 条 · 第一项向外抛物 · 查看 Lean 形式化](天水市文明行为促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项向外抛物。禁止从建筑物或构筑物向外抛掷物品。 -/
def outwardThrowProhibited (fromStructure thrownOutward : Bool) : Bool :=
  fromStructure && thrownOutward

theorem outwardThrowFromStructureProhibited (t : Bool) :
    outwardThrowProhibited true t = t := by
  cases t <;> decide

example : outwardThrowProhibited true true = true := by decide
example : outwardThrowProhibited false true = false := by decide
```

</details>

> 第九条　公民应当爱护公共环境卫生，自觉遵守下列规定：
> （一）不随地吐痰、便溺；
> （二）不在禁烟场所吸烟；
> （三）按照规定分类投放生活垃圾，不乱丢果皮、果核、烟头、纸屑、口香糖、饮料罐、塑料袋、包装物等废弃物，不向河湖、水库、池塘、排水渠、排洪沟等丢弃、倾倒垃圾；
> （四）不得随意在街道路面、雨水口倾倒泔水等餐厨垃圾；
> （五）不得在当地人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地；
> （六）不在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
> （七）不得在市、县（区）人民政府禁止的时段和区域燃放烟花爆竹；
> （八）不随意在建筑物、构筑物、地面等公共设施以及树木上涂写、刻画、喷涂、粘贴，或者未经批准张挂、张贴宣传品；
> （九）饲养犬只的，依照《天水市养犬管理条例》规定执行；
> （十）法律、法规的其他规定。

[第 9 条 · 第八项张挂张贴宣传品 · 查看 Lean 形式化](天水市文明行为促进条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项张挂张贴宣传品。不得未经批准张挂或张贴宣传品。 -/
def postingProhibited (posted approved : Bool) : Bool :=
  posted && !approved

theorem postingWithoutApprovalProhibited (a : Bool) :
    postingProhibited true a = !a := by
  cases a <;> decide

example : postingProhibited true false = true := by decide
example : postingProhibited true true = false := by decide
```

</details>

> 第十条　公民应当维护交通安全和秩序，自觉遵守下列规定：
> （一）驾驶机动车辆应当礼让行人，不以手持方式使用电话，不随意会车超车、变更车道、占用应急车道，不违规使用灯光和喇叭；
> （二）驾驶非机动车辆，应当按照交通信号灯指示通行，不得在机动车道内行驶，不逆行或者乱穿马路；
> （三）行人应当在人行道内行走，按照交通信号灯指示通行，通过路口或者横过道路应当走人行横道或者过街设施，不得乱穿马路，不得跨越、倚坐道路隔离设施；
> （四）机动车、非机动车应当在停车场和规定的停车泊位有序停放，不占用人行道、盲道、消防通道、残疾人专用车位，不妨碍其他车辆和行人正常通行；
> （五）公交车、出租车驾驶人员不得甩客、欺客或者无故拒载；
> （六）驾驶人或者乘车人不得实施影响安全驾驶的行为，不向车外抛洒物品；
> （七）不得在行车道上兜售物品、散发宣传品；
> （八）不得在道路上堆放物品，不得在道路边设置广告牌等公路标志以外的其他标志；
> （九）法律、法规的其他规定。

[第 10 条 · 第五项公交车或出租车无故拒载 · 查看 Lean 形式化](天水市文明行为促进条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项公交车或出租车无故拒载。公交车或出租车驾驶人员不得无故拒载。 -/
def refusalProhibited (refused hasValidReason : Bool) : Bool :=
  refused && !hasValidReason

theorem refusalWithoutReasonProhibited (r : Bool) :
    refusalProhibited true r = !r := by
  cases r <;> decide

example : refusalProhibited true false = true := by decide
example : refusalProhibited true true = false := by decide
```

</details>

> 第十一条　公民应当维护社区管理秩序，自觉遵守下列规定：
> （一）不违章搭建；
> （二）合理使用共用区域，不在建筑物的阳台外、窗外、屋顶、平台、外走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全的物品，不得占用小区绿地、空地饲养家禽家畜、种植蔬果花卉等；
> （三）不占用消防通道和他人车位，不擅自设置地桩、地锁或者其他障碍物阻碍机动车停放和通行；
> （四）不在建筑的公共门厅、疏散走道、楼梯间、安全出口停放电动车或者为电动车充电，不使用载人电梯搭载电动车；
> （五）在室内装修装饰作业，遵守有关规定，采取有效措施，避免干扰周围居民正常生活；
> （六）法律、法规的其他规定。

[第 11 条 · 第三项擅设障碍阻碍车辆 · 查看 Lean 形式化](天水市文明行为促进条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项擅设障碍阻碍车辆。不得擅自设置障碍物阻碍机动车停放和通行。 -/
def obstructionProhibited (obstructsVehicles authorized : Bool) : Bool :=
  obstructsVehicles && !authorized

theorem unauthorizedVehicleObstructionProhibited (a : Bool) :
    obstructionProhibited true a = !a := by
  cases a <;> decide

example : obstructionProhibited true false = true := by decide
example : obstructionProhibited true true = false := by decide
```

</details>

### [天水市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二十五条　建设项目的建设、勘察、设计、施工、监理、工程质量检测、施工图审查等单位违反本条例规定的行为，依照有关规定纳入建筑市场信用记录。

[第 25 条 · 建设项目单位违规行为的信用记录 · 查看 Lean 形式化](天水市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目单位违规行为的信用记录。属于条文所列建设项目单位范围且违反本条例的行为，应依有关规定纳入建筑市场信用记录。 -/
def creditRecordingTriggered (coveredProjectEntity violatesRegulation : Bool) : Bool :=
  coveredProjectEntity && violatesRegulation

theorem violationRequiredForCreditRecording (e : Bool) :
    creditRecordingTriggered e false = false := by
  cases e <;> decide

example : creditRecordingTriggered true true = true := by decide
example : creditRecordingTriggered true false = false := by decide
```

</details>

> 第二十八条　本条例所称规划区，是指城市、县城、乡镇和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。

[第 28 条 · 规划区的地域构成 · 查看 Lean 形式化](天水市海绵城市建设管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划区的地域构成。城市、县城、乡镇和村庄的建成区，以及因城乡建设和发展需要必须实行规划控制的区域，均属于规划区。 -/
def isPlanningArea (listedBuiltUpArea controlRequiredForDevelopment : Bool) : Bool :=
  listedBuiltUpArea || controlRequiredForDevelopment

theorem requiredPlanningControlSuffices (b : Bool) :
    isPlanningArea b true = true := by
  cases b <;> decide

example : isPlanningArea false true = true := by decide
example : isPlanningArea false false = false := by decide
```

</details>

### [天水市渭河流域生态保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　渭河流域生态保护和高质量发展，坚持党的领导，落实重在保护、要在治理的要求，加强污染防治，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹谋划、协同推进的原则。
> 渭河流域实行政府主导与社会参与、流域管理与属地管理、统一管理与分级负责相结合的保护治理体制。

[第 3 条 · 政府主导与社会参与的治理体制 · 查看 Lean 形式化](天水市渭河流域生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府主导与社会参与的治理体制。流域实行政府主导与社会参与相结合的治理体制 -/
def governanceIncludesPublicParticipationRule (governmentLeadership publicParticipation : Bool) : Bool :=
  governmentLeadership && publicParticipation
theorem governanceIncludesPublicParticipation (governmentLeadership publicParticipation : Bool) : governanceIncludesPublicParticipationRule governmentLeadership publicParticipation = true → publicParticipation = true := by
  cases governmentLeadership <;> cases publicParticipation <;> decide
example : governanceIncludesPublicParticipationRule true true = true := by decide
example : governanceIncludesPublicParticipationRule true false = false := by decide
```

</details>

> 第十九条　市、县（区）人民政府应当严格落实国家岸线管控要求，按照管理权限组织划定河道管理范围，实施水域岸线分区管理和用途管制。
> 禁止在渭河干支流岸线管控范围内新建、扩建化工园区和化工项目。禁止在渭河干流岸线和重要支流岸线的管控范围内新建、改建、扩建尾矿库；但是以提升安全水平、生态环境保护水平为目的的改建除外。严格控制渭河流域以人工湖、人工湿地等形式新建人造水景观。

[第 19 条 · 化工园区及项目的岸线管控 · 查看 Lean 形式化](天水市渭河流域生态保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 化工园区及项目的岸线管控。渭河干支流岸线管控范围内禁止新建或扩建化工园区及项目；输入中的新扩建限于上述项目 -/
def chemicalProjectBanRequiresConstructionRule (withinControlledShoreline chemicalConstructionOrExpansion : Bool) : Bool :=
  withinControlledShoreline && chemicalConstructionOrExpansion
theorem chemicalProjectBanRequiresConstruction (withinControlledShoreline chemicalConstructionOrExpansion : Bool) : chemicalProjectBanRequiresConstructionRule withinControlledShoreline chemicalConstructionOrExpansion = true → chemicalConstructionOrExpansion = true := by
  cases withinControlledShoreline <;> cases chemicalConstructionOrExpansion <;> decide
example : chemicalProjectBanRequiresConstructionRule true true = true := by decide
example : chemicalProjectBanRequiresConstructionRule true false = false := by decide
```

</details>

> 第二十三条　市、县（区）人民政府及其有关部门应当培育稳定、健康的森林、草原、湿地生态系统，定期开展林草、湿地资源调查监测，依法做好森林草原防火、有害生物监测预警与防治、野生动物疫源疫病监测防控，健全自然保护地、水源涵养地等各类生态保护功能区安全屏障体系，提升生态保护能力，保持森林、草原、湿地生态系统结构完整和功能稳定。
> 禁止乱砍滥伐、毁坏林木以及其他方式破坏植被。

[第 23 条 · 植被破坏禁令的列举情形 · 查看 Lean 形式化](天水市渭河流域生态保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 植被破坏禁令的列举情形。禁止乱砍滥伐和毁坏林木，本模型覆盖两项列举情形 -/
def illegalLoggingSatisfiesExpressBanRule (illegalLogging treeDestruction : Bool) : Bool :=
  illegalLogging || treeDestruction
theorem illegalLoggingSatisfiesExpressBan (illegalLogging treeDestruction : Bool) : illegalLogging = true → illegalLoggingSatisfiesExpressBanRule illegalLogging treeDestruction = true := by
  cases illegalLogging <;> cases treeDestruction <;> decide
example : illegalLoggingSatisfiesExpressBanRule true false = true := by decide
example : illegalLoggingSatisfiesExpressBanRule false false = false := by decide
```

</details>

> 第四十五条　市、县（区）人民政府应当定期组织开展大气、水体、土壤和生物中有毒有害化学物质及放射性调查监测，组织开展环境风险评估与管控。加强重点行业重金属污染防控，在环境污染高风险领域依法建立实施环境污染强制责任保险制度，并采取风险防范和整治措施，维护生态环境安全。

[第 45 条 · 环境风险治理的行政环节 · 查看 Lean 形式化](天水市渭河流域生态保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境风险治理的行政环节。市、县区政府组织开展环境风险评估与管控 -/
def riskAssessmentAccompaniedByControlRule (riskAssessed riskControlled : Bool) : Bool :=
  riskAssessed && riskControlled
theorem riskAssessmentAccompaniedByControl (riskAssessed riskControlled : Bool) : riskAssessmentAccompaniedByControlRule riskAssessed riskControlled = true → riskControlled = true := by
  cases riskAssessed <;> cases riskControlled <;> decide
example : riskAssessmentAccompaniedByControlRule true true = true := by decide
example : riskAssessmentAccompaniedByControlRule true false = false := by decide
```

</details>

> 第四十六条　市、县（区）人民政府应当在渭河流域生态环境受到污染或者可能受到污染、发生或者可能发生影响公众健康和环境安全紧急情况时，启动应急预案，依法及时公布预警信息，必要时可以责令有关企业落实限产、停产等应急响应，并采取相关治理措施，预防、控制和减少环境污染。

[第 46 条 · 应急预案的两类启动条件 · 查看 Lean 形式化](天水市渭河流域生态保护条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急预案的两类启动条件。流域生态环境已受或可能受污染，或发生或可能发生相关紧急情况时，应启动预案 -/
def pollutionRiskTriggersEmergencyPlanRule (pollutionActualOrPossible qualifyingEmergencyActualOrPossible : Bool) : Bool :=
  pollutionActualOrPossible || qualifyingEmergencyActualOrPossible
theorem pollutionRiskTriggersEmergencyPlan (pollutionActualOrPossible qualifyingEmergencyActualOrPossible : Bool) : pollutionActualOrPossible = true → pollutionRiskTriggersEmergencyPlanRule pollutionActualOrPossible qualifyingEmergencyActualOrPossible = true := by
  cases pollutionActualOrPossible <;> cases qualifyingEmergencyActualOrPossible <;> decide
example : pollutionRiskTriggersEmergencyPlanRule true false = true := by decide
example : pollutionRiskTriggersEmergencyPlanRule false false = false := by decide
```

</details>

> 第五十二条　市、县（区）人民政府应当加强渭河流域农业面源污染防治，发展绿色生态农业，加大科技投入，推广使用安全、高效、低毒和低残留农药、有机肥以及生物可降解或者易回收农用薄膜，减少化肥和化学农药的施用，科学处置农用薄膜、肥料农药包装、农作物秸秆等农业废弃物，推进农业废弃物综合利用和无害化处理。

[第 52 条 · 农业废弃物处置推进事项 · 查看 Lean 形式化](天水市渭河流域生态保护条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业废弃物处置推进事项。市、县区政府推进农业废弃物综合利用和无害化处理 -/
def wasteProgramIncludesHarmlessTreatmentRule (promotesReuse promotesHarmlessTreatment : Bool) : Bool :=
  promotesReuse && promotesHarmlessTreatment
theorem wasteProgramIncludesHarmlessTreatment (promotesReuse promotesHarmlessTreatment : Bool) : wasteProgramIncludesHarmlessTreatmentRule promotesReuse promotesHarmlessTreatment = true → promotesHarmlessTreatment = true := by
  cases promotesReuse <;> cases promotesHarmlessTreatment <;> decide
example : wasteProgramIncludesHarmlessTreatmentRule true true = true := by decide
example : wasteProgramIncludesHarmlessTreatmentRule true false = false := by decide
```

</details>

> 第五十八条　市、县（区）人民政府应当依托渭河流域各类工业园区，加强产业融合发展，推进新型工业化建设和老工业基地产业转型升级，引导企业实施清洁化改造，完善绿色制造体系，发展新材料、新能源、生物医药、人工智能、数字经济等战略性新兴产业，推动工业产业高端化、智能化、绿色化发展。

[第 58 条 · 工业绿色转型行政工作 · 查看 Lean 形式化](天水市渭河流域生态保护条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业绿色转型行政工作。市、县区政府引导企业清洁化改造，完善绿色制造体系 -/
def greenTransitionIncludesManufacturingSystemRule (guidesCleanerRetrofits improvesGreenManufacturing : Bool) : Bool :=
  guidesCleanerRetrofits && improvesGreenManufacturing
theorem greenTransitionIncludesManufacturingSystem (guidesCleanerRetrofits improvesGreenManufacturing : Bool) : greenTransitionIncludesManufacturingSystemRule guidesCleanerRetrofits improvesGreenManufacturing = true → improvesGreenManufacturing = true := by
  cases guidesCleanerRetrofits <;> cases improvesGreenManufacturing <;> decide
example : greenTransitionIncludesManufacturingSystemRule true true = true := by decide
example : greenTransitionIncludesManufacturingSystemRule true false = false := by decide
```

</details>

### [天水市花牛苹果产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d)

索引公布日 2026-10-16。

> 第二十五条　本条例自2026年10月20日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261020 day

theorem boundary : ¬ started 20261019 ∧ started 20261020 := by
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
| [天水市人民代表大会及其常务委员会立法条例](原文/天水市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L19) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [7](天水市人民代表大会及其常务委员会立法条例.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 可选决策程序](条文补录3101.lean#L12) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 11 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [12](天水市人民代表大会及其常务委员会立法条例.lean#L23) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 14 条 · 办理管理主体](条文补录2201.lean#L12) · [第 15 条 · 社会公开](条文补录1201.lean#L13) · [第 16 条 · 义务](行为规范001.lean#L23) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 可选行为记录](条文补录9901.lean#L12) · [第 20 条 · 组织职责核对](条文补录2801.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L27) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [23](天水市人民代表大会及其常务委员会立法条例.lean#L35) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 26 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 并列行为核对](条文补录2301.lean#L12) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 30 条 · 办理管理主体](条文补录2201.lean#L25) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 32 条 · 派员职责核对](条文补录2801.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L40) · [38](天水市人民代表大会及其常务委员会立法条例.lean#L47) · [第 39 条 · 日数余量](条文补录001.lean#L14) · [第 40 条 · 分句条件义务](条文补录601.lean#L14) · [第 41 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 43 条 · 阶段义务](条文补录501.lean#L54) · [第 44 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 45 条 · 决定审批主体](条文补录2201.lean#L38) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 47 条 · 过半数](条文补录101.lean#L13) · [第 48 条 · 过半数](条文补录101.lean#L26) · [第 49 条 · 可选决策程序](条文补录3101.lean#L54) · [第 50 条 · 可选办理方式](条文补录3101.lean#L68) · [第 51 条 · 期限余量](数值规则.lean#L11) · [第 52 条 · 分句条件义务](条文补录601.lean#L27) · [第 53 条 · 日数余量](条文补录001.lean#L28) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 55 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 56 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 57 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 58 条 · 过半数](条文补录101.lean#L39) · [59](天水市人民代表大会及其常务委员会立法条例.lean#L60) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 61 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 62 条 · 条件义务](条文补录401.lean#L54) · [第 63 条 · 主体许可行为](条文补录901.lean#L12) · [第 64 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 65 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 66 条 · 何时开始施行](条文补录14201.lean#L14) |
| [天水市伏羲文化保护传承条例](原文/天水市伏羲文化保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [3](天水市伏羲文化保护传承条例.lean#L11) · [4](天水市伏羲文化保护传承条例.lean#L23) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 主体权利行使](条文补录901.lean#L25) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 11 条 · 并列义务](条文补录401.lean#L67) · [第 12 条 · 机构身份与职责记录](条文补录14802.lean#L10) · [第 13 条 · 明确事项核对](条文补录3001.lean#L12) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 18 条 · 并列两项任务](条文补录1101.lean#L13) · [第 19 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 20 条 · 选项中的两项关联记录](条文补录11901.lean#L12) · [第 21 条 · 层级履行核对](条文补录4701.lean#L13) · [第 22 条 · 制定文件](条文补录1601.lean#L12) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 24 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 25 条 · 并列两项任务](条文补录1101.lean#L26) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 规定要求核对](条文补录1401.lean#L13) · [第 30 条 · 加强工作](条文补录1701.lean#L38) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L41) |
| [天水市养犬管理条例](原文/天水市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](天水市养犬管理条例.lean#L11) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L26) · [5](天水市养犬管理条例.lean#L24) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L39) · [7](天水市养犬管理条例.lean#L41) · [8](天水市养犬管理条例.lean#L55) · [第 9 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 10 条 · 分项义务](条文补录301.lean#L52) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 12 条 · 并列行为核对](条文补录2301.lean#L26) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 15 条 · 并列主体的权利行使](条文补录14804.lean#L11) · [第 16 条 · 日数余量](条文补录001.lean#L54) · [第 17 条 · 全部条件](条文补录001.lean#L69) · [第 18 条 · 分项义务](条文补录301.lean#L72) · [第 19 条 · 日数余量](条文补录001.lean#L86) · [第 20 条 · 期限余量](数值规则.lean#L25) · [第 21 条 · 日数余量](条文补录001.lean#L99) · [第 22 条 · 日数余量](条文补录001.lean#L112) · [23](天水市养犬管理条例.lean#L71) · [第 24 条 · 分句条件义务](条文补录601.lean#L40) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L38) · [26](天水市养犬管理条例.lean#L85) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L26) · [28](天水市养犬管理条例.lean#L97) · [第 29 条 · 分项义务](条文补录301.lean#L93) · [第 30 条 · 分项义务](条文补录301.lean#L114) · [31](天水市养犬管理条例.lean#L110) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 33 条 · 义务](行为规范001.lean#L41) · [第 34 条 · 条件禁止](条文补录401.lean#L80) · [第 35 条 · 罚款区间](条文补录001.lean#L126) · [第 36 条 · 罚款区间](条文补录001.lean#L140) · [第 37 条 · 罚款区间](条文补录001.lean#L153) · [38](天水市养犬管理条例.lean#L128) · [第 39 条 · 罚款区间](条文补录001.lean#L166) · [第 40 条 · 罚款区间](条文补录001.lean#L179) · [第 41 条 · 罚款区间](条文补录001.lean#L194) · [第 42 条 · 罚款区间](条文补录001.lean#L208) · [第 43 条 · 罚款区间](条文补录001.lean#L221) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 47 条 · 何时开始施行](条文补录14201.lean#L28) |
| [天水市城区引洮供水工程设施保护条例](原文/天水市城区引洮供水工程设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 分工和明示地域核对](条文补录14801.lean#L10) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 6 条 · 制定文件](条文补录1601.lean#L64) · [第 7 条 · 组织开展活动](条文补录1701.lean#L51) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L48) · [10](天水市城区引洮供水工程设施保护条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L52) · [12](天水市城区引洮供水工程设施保护条例.lean#L26) · [第 13 条 · 罚款区间](数值规则.lean#L51) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 16 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 17 条 · 何时开始施行](条文补录001.lean#L288) |
| [天水市文明行为促进条例](原文/天水市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893) | 19 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L179) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L12) · [7](天水市文明行为促进条例.lean#L11) · [8](天水市文明行为促进条例.lean#L37) · [9](天水市文明行为促进条例.lean#L58) · [10](天水市文明行为促进条例.lean#L83) · [11](天水市文明行为促进条例.lean#L107) · [第 12 条 · 工作措施与目标分列核对](条文补录14803.lean#L12) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 14 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 16 条 · 公示公开要求](条文补录2401.lean#L11) · [第 17 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 18 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 19 条 · 何时开始施行](条文补录14201.lean#L42) |
| [天水市海绵城市建设管理条例](原文/天水市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 分句条件义务](条文补录601.lean#L66) · [第 8 条 · 数量下限](条文补录101.lean#L52) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 10 条 · 制定文件](条文补录1601.lean#L116) · [第 11 条 · 明确事项核对](条文补录3001.lean#L25) · [第 12 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L74) · [第 18 条 · 期限余量](数值规则.lean#L69) · [第 19 条 · 及时办理](条文补录1201.lean#L65) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [第 21 条 · 禁止](行为规范001.lean#L78) · [第 22 条 · 禁止](行为规范001.lean#L82) · [第 23 条 · 罚款区间](条文补录001.lean#L362) · [第 24 条 · 罚款区间](条文补录001.lean#L375) · [25](天水市海绵城市建设管理条例.lean#L11) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L56) · [28](天水市海绵城市建设管理条例.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L86) · [第 30 条 · 何时开始施行](条文补录14201.lean#L56) |
| [天水市渭河流域生态保护条例](原文/天水市渭河流域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L253) · [3](天水市渭河流域生态保护条例.lean#L11) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 层级履行核对](条文补录4701.lean#L43) · [第 7 条 · 义务](行为规范001.lean#L93) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 11 条 · 及时办理](条文补录1201.lean#L78) · [第 12 条 · 加强工作](条文补录1701.lean#L77) · [第 13 条 · 及时办理](条文补录1201.lean#L91) · [第 14 条 · 并列两项任务](条文补录1101.lean#L78) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 16 条 · 并列依据核对](条文补录2301.lean#L54) · [第 17 条 · 条件禁令分支核对](条文补录3701.lean#L26) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L64) · [19](天水市渭河流域生态保护条例.lean#L24) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 21 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 22 条 · 办理程度核对](条文补录2501.lean#L26) · [23](天水市渭河流域生态保护条例.lean#L37) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 25 条 · 并列三项任务](条文补录1101.lean#L91) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 鼓励事项](条文补录1501.lean#L68) · [第 28 条 · 组织开展活动](条文补录1701.lean#L90) · [第 29 条 · 加强工作](条文补录1701.lean#L103) · [第 30 条 · 规划方案核对](条文补录1401.lean#L39) · [第 31 条 · 义务](行为规范001.lean#L97) · [第 32 条 · 并列五项任务](条文补录1101.lean#L104) · [第 33 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 34 条 · 条件义务](条文补录401.lean#L119) · [第 35 条 · 周期办理](条文补录1201.lean#L104) · [第 36 条 · 并列四项任务](条文补录1101.lean#L117) · [第 37 条 · 并列六项任务](条文补录1101.lean#L130) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 39 条 · 并列四项任务](条文补录1101.lean#L143) · [第 40 条 · 并列两项任务](条文补录1101.lean#L156) · [第 41 条 · 分句条件义务](条文补录601.lean#L92) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 43 条 · 并列五项任务](条文补录1101.lean#L169) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [45](天水市渭河流域生态保护条例.lean#L50) · [46](天水市渭河流域生态保护条例.lean#L62) · [第 47 条 · 分句条件禁止](条文补录601.lean#L105) · [第 48 条 · 并列两项任务](条文补录1101.lean#L182) · [第 49 条 · 条件义务](条文补录401.lean#L132) · [第 50 条 · 义务](行为规范001.lean#L101) · [第 51 条 · 分句条件义务](条文补录601.lean#L118) · [52](天水市渭河流域生态保护条例.lean#L74) · [第 53 条 · 普遍禁止](条文补录701.lean#L53) · [第 54 条 · 禁止行为](条文补录001.lean#L388) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 56 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 57 条 · 层级履行核对](条文补录4701.lean#L73) · [58](天水市渭河流域生态保护条例.lean#L86) · [第 59 条 · 推进职责核对](条文补录2801.lean#L130) · [第 60 条 · 层级履行核对](条文补录4701.lean#L88) · [第 61 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 63 条 · 并列三项任务](条文补录1101.lean#L195) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 65 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 66 条 · 何时开始施行](条文补录14201.lean#L70) |
| [天水市古树名木保护条例](原文/天水市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L67) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 13 条 · 会同办理](条文补录1201.lean#L39) · [第 14 条 · 分句条件义务](条文补录601.lean#L53) · [第 15 条 · 条件义务](条文补录401.lean#L93) · [第 16 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 17 条 · 罚款区间](条文补录001.lean#L235) · [第 18 条 · 罚款区间](数值规则.lean#L38) · [第 19 条 · 罚款区间](条文补录001.lean#L248) · [第 20 条 · 罚款区间](条文补录001.lean#L261) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 22 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 23 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 24 条 · 何时开始施行](条文补录001.lean#L275) |
| [天水市大地湾遗址保护条例](原文/天水市大地湾遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 义务](行为规范001.lean#L59) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L157) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 12 条 · 义务](行为规范001.lean#L63) · [第 13 条 · 普遍禁止](条文补录701.lean#L27) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 禁止行为](条文补录001.lean#L301) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 17 条 · 禁止行为](条文补录001.lean#L319) · [第 18 条 · 及时办理](条文补录1201.lean#L52) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 20 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 22 条 · 组织职责核对](条文补录2801.lean#L65) · [第 23 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 24 条 · 规划方案核对](条文补录1401.lean#L26) · [第 25 条 · 支持职责核对](条文补录2801.lean#L78) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 27 条 · 推进职责核对](条文补录2801.lean#L91) · [第 28 条 · 义务](行为规范001.lean#L67) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 31 条 · 加强工作](条文补录1701.lean#L64) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 34 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 35 条 · 何时开始施行](条文补录001.lean#L336) |
| [天水市武山旋鼓舞保护传承条例](原文/天水市武山旋鼓舞保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L196) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 分项义务](条文补录301.lean#L214) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 9 条 · 并列三项任务](条文补录1101.lean#L52) · [第 10 条 · 按项核对权利行使](条文补录9301.lean#L46) · [第 11 条 · 分项义务](条文补录301.lean#L234) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 17 条 · 何时开始施行](条文补录001.lean#L349) |
| [天水市花牛苹果产业发展促进条例](原文/天水市花牛苹果产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 6 条 · 义务](行为规范001.lean#L108) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 8 条 · 并列四项任务](条文补录1101.lean#L208) · [第 9 条 · 并列四项任务](条文补录1101.lean#L221) · [第 10 条 · 义务](行为规范001.lean#L112) · [第 11 条 · 并列两项任务](条文补录1101.lean#L234) · [第 12 条 · 义务](行为规范001.lean#L116) · [第 13 条 · 并列五项任务](条文补录1101.lean#L247) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [第 15 条 · 并列两项任务](条文补录1101.lean#L260) · [第 16 条 · 加强工作](条文补录1701.lean#L129) · [第 17 条 · 加强工作](条文补录1701.lean#L142) · [第 18 条 · 鼓励事项](条文补录1501.lean#L82) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 20 条 · 加强工作](条文补录1701.lean#L155) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [第 22 条 · 并列三项任务](条文补录1101.lean#L273) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L104) · [25](施行日期.lean#L1) |
