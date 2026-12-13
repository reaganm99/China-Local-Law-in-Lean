# 滁州市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 561 / 561 个可计条号，其中 544 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [凤阳明中都城和明皇陵遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101)

索引公布日 2021-08-12，施行日 2021-10-01。

> 第十三条　明中都城和明皇陵遗址保护范围内，不得进行除文物考古调查、勘探、发掘以及文物保护工程和必要的保护设施建设之外的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证遗址的安全，并依法履行报批手续。

[第 13 条 · 遗址保护范围内的建设工程 · 查看 Lean 形式化](凤阳明中都城和明皇陵遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护范围内的建设工程。对条文列举的考古、保护活动以外的建设工程，检查是否确因特殊情况需要、保证遗址安全并依法履行报批手续。 -/
def constructionAllowedByArticle (withinProtectedArea listedActivity specialNeed
    siteSafetyEnsured approvalProcedureCompleted : Bool) : Bool :=
  !withinProtectedArea || listedActivity ||
    (specialNeed && siteSafetyEnsured && approvalProcedureCompleted)

theorem otherConstructionRequiresApproval (specialNeed siteSafetyEnsured : Bool) :
    constructionAllowedByArticle true false specialNeed siteSafetyEnsured false = false := by
  simp [constructionAllowedByArticle]

example : constructionAllowedByArticle true false true true true = true := by decide
example : constructionAllowedByArticle true false true false true = false := by decide
example : constructionAllowedByArticle true true false false false = true := by decide
```

</details>

### [滁州市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326)

施行日 2016-05-01。

> 第一条　根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《安徽省人民代表大会及其常务委员会立法条例》，结合本市实际，制定本规定。

[第 1 条 · 制定依据 · 查看 Lean 形式化](滁州市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。记录三项制定依据与本市实际。 -/
def localContextRequiredRule (legislation organization provincial localContext : Bool) : Bool :=
  legislation && organization && provincial && localContext

theorem localContextRequired (a b c : Bool) :
    localContextRequiredRule a b c false = false := by
  simp [localContextRequiredRule]

example : localContextRequiredRule true true true true = true := by decide
example : localContextRequiredRule true false true true = false := by decide
```

</details>

> 第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。

[第 2 条 · 适用范围 · 查看 Lean 形式化](滁州市人民代表大会及其常务委员会立法程序规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。市人大或其常委会进行法规制定、修改、解释、废止时纳入适用。 -/
def specifiedBodyRequiredRule (specifiedBody enact amend interpret repeal : Bool) : Bool :=
  specifiedBody && (enact || amend || interpret || repeal)

theorem specifiedBodyRequired (a b c d : Bool) :
    specifiedBodyRequiredRule false a b c d = false := by
  simp [specifiedBodyRequiredRule]

example : specifiedBodyRequiredRule true false false false true = true := by decide
example : specifiedBodyRequiredRule true false false false false = false := by decide
```

</details>

> 第二十条　常务委员会分组审议法规案时，应全文宣读法规草案或法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应在全体会议上全文宣读。

[第 20 条 · 全文宣读 · 查看 Lean 形式化](滁州市人民代表大会及其常务委员会立法程序规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文宣读。分组审议环节与全体会议表决前分别核对全文宣读。 -/
def preVoteReadingRequiredRule (groupReview submitted groupRead plenaryReadBeforeVote : Bool) : Bool :=
  (!groupReview || groupRead) && (!submitted || plenaryReadBeforeVote)

theorem preVoteReadingRequired (read : Bool) :
    preVoteReadingRequiredRule true true read false = false := by
  simp [preVoteReadingRequiredRule]

example : preVoteReadingRequiredRule true true true true = true := by decide
example : preVoteReadingRequiredRule true true false true = false := by decide
```

</details>

### [滁州市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842)

索引公布日 2021-11-30，施行日 2022-01-01。

> 第二十五条　完善政务服务大厅建设，设立综合窗口，推进涉及市场主体政务服务事项一窗受理、集成办理；设置政务公开专区，提供政务信息查询、信息公开申请、办事咨询答复等服务；配备服务终端机等自助设备，方便申请人自助办理。
> 各类政务服务和税费减免等事项，以及关联的公用事业服务事项、行政事业性收费等应当分级分类进驻政务服务大厅集中办理。

[第 25 条 · 第二款 · 查看 Lean 形式化](滁州市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。政务服务、税费减免和关联服务收费事项集中进驻 -/
def requiresCentralHandling
    (governmentService taxRelief relatedUtility administrativeCharge : Bool) : Prop :=
  (governmentService || taxRelief || relatedUtility || administrativeCharge) = true

theorem governmentServiceRequiresCentralHandling
    (taxRelief relatedUtility administrativeCharge : Bool) :
    requiresCentralHandling true taxRelief relatedUtility administrativeCharge := by
  rfl

example : requiresCentralHandling false true false false := by rfl
example : ¬ requiresCentralHandling false false false false := by
  unfold requiresCentralHandling
  decide
```

</details>

### [滁州市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff)

国家库镜像公布日 2024-06-20，施行日 2024-10-01。

> 第二十一条　物业服务人应当在物业管理区域内显著位置公开下列信息：
> （一）物业服务人的营业执照、服务咨询投诉电话，项目负责人基本信息、联系方式；
> （二）物业服务内容和标准，收费项目、标准和方式；
> （三）电梯、消防、二次供水、监控安防等专业设施设备日常维修保养单位的名称、资质、联系方式、维修保养记录和应急处置措施等；
> （四）公共能耗总量、明细及分摊费用情况；
> （五）物业共用部位、共用设施设备、公共车位、共用车库经营所得收益和支出情况；
> （六）专项维修资金使用情况；
> （七）法律、法规规定和物业服务合同约定应当公示的其他信息。
> 前款第一项至第三项应当常年公示并及时更新；第四项至第六项应当每年至少公示一次，公示期不得少于三十天。业主对公示内容有异议的，物业服务人应当予以答复。

[第 21 条 · 年度公示期限 · 查看 Lean 形式化](滁州市住宅小区物业管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 考察适用项目在一个年度中只安排一次公示的情形。none 表示没有公示。 -/
def meetsRequirement (notice : Option Nat) : Bool :=
  match notice with
  | none => false
  | some days => decide (30 ≤ days)

theorem first_sufficient_duration (days : Nat) :
    (meetsRequirement (some days) = false ∧
      meetsRequirement (some (days + 1)) = true) ↔ days + 1 = 30 := by
  simp [meetsRequirement]
  omega

example : meetsRequirement none = false := by decide
example : meetsRequirement (some 29) = false := by decide
example : meetsRequirement (some 30) = true := by decide
```

</details>

### [滁州市促进光伏产业高质量发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7)

索引公布日 2024-12-02，施行日 2025-05-01。

> 第十一条　协同推进“先进光伏+新型储能”产业集群建设，推动新型储能关键技术突破，促进储能产业发展。

[第 11 条 · 先进光伏和新型储能产业发展 · 查看 Lean 形式化](滁州市促进光伏产业高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先进光伏和新型储能产业发展。同时检查产业集群协同建设、推动关键技术突破和促进储能产业发展的安排。 -/
def storageActions (clusterCoordination technologyDevelopment industryPromotion : Bool) : Bool :=
  clusterCoordination && technologyDevelopment && industryPromotion

theorem missingStorageResearch (clusterCoordination industryPromotion : Bool) :
    storageActions clusterCoordination false industryPromotion = false := by
  simp [storageActions]

example : storageActions true true true = true := by decide
example : storageActions true true false = false := by decide
```

</details>

> 第十六条　科技部门会同发展和改革、工业和信息化等部门支持光伏领域研发中心、创新中心等研发平台建设，推动关键材料、检测装备和高端制造等应用研究与开发。

[第 16 条 · 光伏领域研发平台与应用研究 · 查看 Lean 形式化](滁州市促进光伏产业高质量发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 光伏领域研发平台与应用研究。检查科技部门是否会同有关部门支持研发平台建设，并推动条文所列方向的应用研究与开发。 -/
def researchActions (coordination platformSupport materials testingEquipment advancedManufacturing : Bool) : Bool :=
  coordination && platformSupport && materials && testingEquipment && advancedManufacturing

theorem requiresDepartmentCoordination (platformSupport materials testingEquipment advancedManufacturing : Bool) :
    researchActions false platformSupport materials testingEquipment advancedManufacturing = false := by
  simp [researchActions]

example : researchActions true true true true true = true := by decide
example : researchActions true true true false true = false := by decide
```

</details>

### [滁州市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f)

索引公布日 2025-06-03，施行日 2025-10-01。

> 第十四条　加强智慧养老建设，推动人工智能、物联网、云计算、大数据等新一代信息技术在养老服务领域的应用，扶持安全防护、照料护理、健康促进、情感关爱等领域的智能产品、服务，提升老年人生活品质。

[第 14 条 · 智慧养老建设中的信息技术应用和情感关爱扶持 · 查看 Lean 形式化](滁州市养老服务促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智慧养老建设中的信息技术应用和情感关爱扶持。推动人工智能、物联网、云计算和大数据等新一代信息技术在养老服务领域应用。扶持范围包括情感关爱领域的智能产品和服务，目标为提升老年人生活品质。 -/
inductive Technology where
  | artificialIntelligence | internetOfThings | cloudComputing | bigData
  | otherNewGenerationIT | outsideNewGenerationIT
  deriving DecidableEq
inductive Offering where
  | intelligentProduct | intelligentService | other
  deriving DecidableEq
def promotesTechnologyUse (technology : Technology) (usedInEldercare : Bool) : Bool :=
  usedInEldercare && decide (technology ≠ .outsideNewGenerationIT)
def supportsEmotionalCare (offering : Offering) (forElderEmotionalCare : Bool) : Bool :=
  forElderEmotionalCare && decide (offering ≠ .other)
theorem enumerated_technologies_in_eldercare (inEldercare : Bool) :
    promotesTechnologyUse .artificialIntelligence inEldercare = inEldercare ∧
    promotesTechnologyUse .internetOfThings inEldercare = inEldercare ∧
    promotesTechnologyUse .cloudComputing inEldercare = inEldercare ∧
    promotesTechnologyUse .bigData inEldercare = inEldercare := by
  cases inEldercare <;> decide
example : supportsEmotionalCare .intelligentService true = true := by decide
example : supportsEmotionalCare .other true = false := by decide
example : promotesTechnologyUse .bigData false = false := by decide
```

</details>

> 第十六条　市、县（市、区）人民政府应当完善居家养老服务政策，推动和支持社会力量，按照安全优质、价格合理的原则，为老年人提供下列居家养老服务：
> （一）托养服务、生活照料、家政服务等日常生活服务；
> （二）关怀访视、情绪疏导、心理咨询、生活陪伴等精神慰藉服务；
> （三）家庭护理、保健指导、医疗康复、安宁疗护等医疗卫生健康服务；
> （四）安全指导、安全监测、紧急救援、应急救助等安全服务；
> （五）文化娱乐、体育健身、休闲养生等文化教育服务；
> （六）法律咨询、人民调解等法律服务；
> （七）其他适合居家老年人的服务。

[第 16 条 · 第一项、第五项和第六项 · 查看 Lean 形式化](滁州市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项、第五项和第六项。市、县级政府推动和支持社会力量按照安全优质、价格合理的原则提供所列居家养老服务，模型取日常生活、文化教育和法律服务为例 -/
inductive HomeService where
  | dailyLiving | culturalEducation | legal | other
  deriving DecidableEq

def withinHomeServiceSubset (service : HomeService) : Prop :=
  service = .dailyLiving ∨ service = .culturalEducation ∨ service = .legal

def meetsSupportStandard (service : HomeService) (safeQuality reasonablePrice : Bool) : Prop :=
  withinHomeServiceSubset service ∧ safeQuality = true ∧ reasonablePrice = true

theorem homeLegalServiceNeedsBothStandards (safeQuality reasonablePrice : Bool)
    (supported : meetsSupportStandard .legal safeQuality reasonablePrice) :
    safeQuality = true ∧ reasonablePrice = true :=
  supported.2

example : meetsSupportStandard .legal true true := ⟨Or.inr (Or.inr rfl), rfl, rfl⟩
example : ¬ meetsSupportStandard .legal true false := fun h => Bool.noConfusion h.2.2
```

</details>

### [滁州市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62)

索引公布日 2023-10-07，施行日 2024-01-01。

> 第十四条　在历史文化街区、历史文化名镇、历史文化名村保护范围内进行建设活动，应当符合保护规划要求，不得损害历史文化遗产的真实性和完整性，不得对其传统格局和历史风貌构成破坏性影响，并遵守下列要求：
> （一）在核心保护范围内，除必要基础设施和公共服务设施外，不得进行新建、扩建活动；进行必要的基础设施、公共服务设施建设的，应当将保护与改善民生相结合，鼓励采用传统工艺和传统材料，保护传统格局和历史风貌；
> （二）在建设控制地带内进行新建、改建、扩建等建设活动的，应当符合建设控制要求，体现传统建筑及空间形态，严格控制建（构）筑物的形式、高度、体量、风格、色彩等，与核心保护范围的传统格局和历史风貌相协调。

[第 14 条 · 保护范围通用规则和第一项例外 · 查看 Lean 形式化](滁州市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围通用规则和第一项例外。建设须符合规划并保护遗产真实性、完整性、传统格局和历史风貌，核心范围内新建扩建仅在必要基础设施或公共服务设施例外下可行，例外建设仍须将保护与改善民生相结合 -/
def protectedConstructionMeetsRequirements
    (planConforms preservesHeritage preservesCharacter inCore newOrExpanded
      necessaryInfrastructure necessaryPublicService combinesProtectionAndLivelihood : Bool) : Prop :=
  planConforms = true ∧ preservesHeritage = true ∧ preservesCharacter = true ∧
    (inCore = true → newOrExpanded = true →
      (necessaryInfrastructure = true ∨ necessaryPublicService = true) ∧
        combinesProtectionAndLivelihood = true)

theorem coreExpansionRequiresException (plan heritage character infrastructure publicService livelihood : Bool)
    (compliant : protectedConstructionMeetsRequirements plan heritage character true true
      infrastructure publicService livelihood) :
    (infrastructure = true ∨ publicService = true) ∧ livelihood = true :=
  compliant.2.2.2 rfl rfl

example : protectedConstructionMeetsRequirements true true true true true false true true :=
  ⟨rfl, rfl, rfl, fun _ _ => ⟨Or.inr rfl, rfl⟩⟩

example : ¬ protectedConstructionMeetsRequirements true true true true true false false true := by
  intro h
  rcases (coreExpansionRequiresException true true true false false true h).1 with bad | bad
  all_goals exact Bool.noConfusion bad
```

</details>

> 第二十一条　发现历史建筑存在损毁危险的，保护责任人应当及时履行维护、修缮责任；经鉴定为危险房屋的，市、县（市、区）住房和城乡建设主管部门应当督促保护责任人立即实施治理；保护责任人不具备维护和修缮能力的，市、县（市、区）人民政府应当采取措施进行保护。
> 历史建筑的维护、修缮费用由所有权人承担，市、县（市、区）人民政府可以给予补助。所有权人、使用人对于维护、修缮费用另有约定的，从其约定。

[第 21 条 · 第二款维护和修缮费用承担 · 查看 Lean 形式化](滁州市历史文化名城保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款维护和修缮费用承担。所有权人默认承担维护和修缮费用，所有权人与使用人另有约定的按约定承担，政府补助属裁量 -/
inductive RepairCostPayer where
  | owner | user | shared
  deriving DecidableEq

def responsibleForRepairCost (agreement : Option RepairCostPayer) : RepairCostPayer :=
  agreement.getD .owner

theorem repairCostAgreementOverridesOwnerDefault (agreedPayer : RepairCostPayer) :
    responsibleForRepairCost (some agreedPayer) = agreedPayer := rfl

example : responsibleForRepairCost none = .owner := rfl
example : responsibleForRepairCost (some .shared) ≠ .owner := by decide
```

</details>

### [滁州市市区饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81)

施行日 2017-01-01。

> 第八条　市人民政府每年向市人大常委会报告饮用水水源保护工作方案和任务完成情况。
> 县、区人民政府每年年初向市人民政府报告饮用水水源保护工作计划，每半年报告一次饮用水水源保护工作开展情况。

[第 8 条 · 市和县区政府报告 · 查看 Lean 形式化](滁州市市区饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和县区政府报告。市政府向市人大常委会按年报告方案和任务完成情况，县区政府向市政府在年初报告工作计划并每半年报告开展情况 -/
def cityReportingComplete (annualPlan annualCompletion : Bool) : Bool :=
  annualPlan && annualCompletion

def districtReportingComplete (startOfYearPlan firstHalfProgress secondHalfProgress : Bool) : Prop :=
  startOfYearPlan = true ∧ firstHalfProgress = true ∧ secondHalfProgress = true

theorem districtReportsCoverBothHalfYears (plan firstHalf secondHalf : Bool)
    (complete : districtReportingComplete plan firstHalf secondHalf) :
    firstHalf = true ∧ secondHalf = true :=
  complete.2

example : districtReportingComplete true true true := ⟨rfl, rfl, rfl⟩
example : ¬ districtReportingComplete true true false := fun h => Bool.noConfusion h.2.2
```

</details>

> 第十条　饮用水水源一级保护区内的水质，适用国家《地表水环境质量标准》Ⅱ类标准；二级保护区内的水质，适用国家《地表水环境质量标准》Ⅲ类标准。

[第 10 条 · 两级保护区水质标准 · 查看 Lean 形式化](滁州市市区饮用水水源保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两级保护区水质标准。一级保护区适用Ⅱ类标准，二级保护区适用Ⅲ类标准 -/
inductive WaterZone where
  | primary | secondary
  deriving DecidableEq

inductive StandardClass where
  | classII | classIII
  deriving DecidableEq

def requiredStandard : WaterZone → StandardClass
  | .primary => .classII
  | .secondary => .classIII

theorem classThreeIdentifiesSecondaryZone (zone : WaterZone)
    (standard : requiredStandard zone = .classIII) :
    zone = .secondary := by
  cases zone <;> simp [requiredStandard] at standard ⊢

example : requiredStandard .primary = .classII := rfl
example : requiredStandard .secondary ≠ .classII := by decide
```

</details>

> 第十一条　市、县、区人民政府环境保护、水行政、交通运输部门按照职责权限在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，并在饮用水水源一级保护区周边生活生产活动频繁区域设置防护隔离设施。
> 禁止任何单位和个人破坏、擅自改变饮用水水源保护区地理界标、警示标志和防护隔离设施。

[第 11 条 · 饮用水水源保护区边界的地理界标和警示标志 · 查看 Lean 形式化](滁州市市区饮用水水源保护条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护区边界的地理界标和警示标志。市、县、区人民政府的环境保护、水行政和交通运输部门按职责权限在保护区边界设立明确地理界标和明显警示标志。单位和个人不得破坏或擅自改变这两类标志。 -/
inductive GovernmentLevel where
  | city | county | district | other
  deriving DecidableEq
inductive Department where
  | environment | water | transport | other
  deriving DecidableEq
inductive BoundaryMarker where
  | geographic | warning | other
  deriving DecidableEq
def requiredMarker (marker : BoundaryMarker) : Bool :=
  decide (marker = .geographic ∨ marker = .warning)
def mustInstallMarker (level : GovernmentLevel) (department : Department)
    (withinAuthority atReserveBoundary : Bool) (marker : BoundaryMarker) : Bool :=
  decide (level ≠ .other ∧ department ≠ .other) &&
    withinAuthority && atReserveBoundary && requiredMarker marker
def markerInterferenceProhibited (marker : BoundaryMarker)
    (damaged changedWithoutAuthorization : Bool) : Bool :=
  requiredMarker marker && (damaged || changedWithoutAuthorization)
theorem county_water_department_duty_depends_on_authority (authority : Bool) :
    mustInstallMarker .county .water authority true .warning = authority := by
  cases authority <;> decide
example : mustInstallMarker .district .environment true true .geographic = true := by decide
example : mustInstallMarker .district .environment true false .geographic = false := by decide
example : markerInterferenceProhibited .warning false true = true := by decide
example : markerInterferenceProhibited .warning false false = false := by decide
```

</details>

### [滁州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590)

索引公布日 2018-12-07，施行日 2019-01-01。

> 第十一条　建设项目监理单位应当按照有关的技术标准将扬尘污染防治纳入工程监理范围，对施工单位未按扬尘污染防治实施方案施工的，应当要求施工单位立即改正，并及时报告工程建设单位以及有关监督管理部门。

[第 11 条 · 建设项目监理单位防尘义务 · 查看 Lean 形式化](滁州市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目监理单位防尘义务。监理单位须按技术标准将防尘纳入工程监理。施工未按实施方案执行时，须要求立即改正并及时报告建设单位及有关监督管理部门。 -/
def dustSupervision (coversDustPerStandards compliesWithPlan immediateCorrectionRequested
    timelyReportToOwner timelyReportToRegulator : Bool) : Bool :=
  coversDustPerStandards &&
    (compliesWithPlan ||
      (immediateCorrectionRequested && timelyReportToOwner && timelyReportToRegulator))

theorem requiresReportToRegulator :
    dustSupervision true false true true false = false := by decide

example : dustSupervision true false true true true = true := by decide
example : dustSupervision true true false false false = true := by decide
example : dustSupervision false true false false false = false := by decide
```

</details>

### [滁州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32)

索引公布日 2020-01-03，施行日 2020-02-01。

> 第十条　重点治理下列不文明行为:
> （一）在公共场所乱扔垃圾、随地吐痰、便溺；
> （二）在室内公共场所和其他有禁烟标志的场所吸烟；
> （三）违规摆摊设点、占道经营、出店经营，随意露天烧烤、排放油烟、倾倒污水，随意张贴、喷涂、散发广告；
> （四）携犬出户未束犬链（绳）牵引，携犬乘坐公共交通工具、进入室内公共场所和设有禁入标志的室外公共场所，未及时清除犬便，饲养犬只干扰他人正常生活；
> （五）在小区公共区域私搭乱建、堆放杂物、乱停车辆、饲养宠物和家禽，圈占公共绿地、毁绿种菜，高空抛物；
> （六）违规私拉乱接电线，在建筑物内的共用走道、楼梯间、消防通道、安全出口处等公共区域停放电动车或者为电动车充电；
> （七）驾驶机动车违规使用通讯工具、鸣喇叭、使用远光灯、穿插变道、不避让行人或者随意停车，驾乘人员车窗抛物；
> （八）驾驶非机动车闯红灯、不在规定车道行驶、使用通讯工具，违规逆向行驶、加装遮阳蓬（伞）；
> （九）行人乱穿马路、闯红灯、跨越交通隔离栏（带）；
> （十）违规占用公共停车位，在公共停车位私装地锁、堆放物品；
> （十一）进行营销宣传、娱乐、婚丧等活动产生的噪音污染，干扰他人正常工作、学习和生活；
> （十二）违规燃放烟花爆竹；
> （十三）其他应当重点治理的不文明行为。

[第 10 条 · 第二项和第十项 · 查看 Lean 形式化](滁州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项和第十项。重点治理室内公共场所或者其他有禁烟标志场所的吸烟行为，以及公共停车位上的违规占用、私装地锁和堆放物品 -/
def smokingIsGovernancePriority (smoking indoorPublicSpace noSmokingSign : Bool) : Bool :=
  smoking && (indoorPublicSpace || noSmokingSign)

def parkingIsGovernancePriority
    (publicParkingSpace improperOccupation privateLock storedItems : Bool) : Bool :=
  publicParkingSpace && (improperOccupation || privateLock || storedItems)

theorem privateLockAtPublicSpaceIsGovernancePriority (improperOccupation storedItems : Bool) :
    parkingIsGovernancePriority true improperOccupation true storedItems = true := by
  simp [parkingIsGovernancePriority]

example : parkingIsGovernancePriority true false true false = true := rfl
example : parkingIsGovernancePriority false false true false = false := rfl
example : smokingIsGovernancePriority true false true = true := rfl
example : smokingIsGovernancePriority true false false = false := rfl
```

</details>

> 第三十条　违反本条例第十条第十二项规定燃放烟花爆竹的，由公安机关依法予以处罚。

[第 30 条 · 全文 · 查看 Lean 形式化](滁州市文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。违反第十条第十二项燃放烟花爆竹的，由公安机关依法处罚。 -/
def policePenaltyForArticleTen12 (launchingFireworks violatesArticleTenItemTwelve police : Bool) : Bool := launchingFireworks && violatesArticleTenItemTwelve && police
theorem policePenaltyForArticleTen12Positive : policePenaltyForArticleTen12 true true true = true := rfl
example : policePenaltyForArticleTen12 true true true = true := rfl
example : policePenaltyForArticleTen12 true false true = false := rfl
```

</details>

### [滁州市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473)

索引公布日 2020-12-02，施行日 2021-01-01。

> 第一条　为加强对燃放烟花爆竹的管理，保障公共安全和人身、财产安全，减少环境污染，倡导健康文明生活方式，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。核对管理、安全、污染减量和生活方式四项目的。 -/
def pollutionPurposeRequiredRule (management safety pollution healthyLiving : Bool) : Bool :=
  management && safety && pollution && healthyLiving

theorem pollutionPurposeRequired (a b c : Bool) :
    pollutionPurposeRequiredRule a b false c = false := by
  simp [pollutionPurposeRequiredRule]

example : pollutionPurposeRequiredRule true true true true = true := by decide
example : pollutionPurposeRequiredRule false true true true = false := by decide
```

</details>

> 第三条　燃放烟花爆竹遵循禁限结合、教育引导和安全文明的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。同时体现禁限结合、教育引导和安全文明。 -/
def civilSafetyPrincipleRequiredRule (combined education civilSafety : Bool) : Bool :=
  combined && education && civilSafety

theorem civilSafetyPrincipleRequired (a b : Bool) :
    civilSafetyPrincipleRequiredRule a b false = false := by
  simp [civilSafetyPrincipleRequiredRule]

example : civilSafetyPrincipleRequiredRule true true true = true := by decide
example : civilSafetyPrincipleRequiredRule true false true = false := by decide
```

</details>

> 第四条　市、县（市、区）城市建成区内禁止燃放烟花爆竹，具体范围由市、县（市、区）人民政府根据实际确定并向社会公布。
> 市、县（市、区）人民政府根据需要可以划定其他禁止燃放烟花爆竹的区域，并向社会公布。

[第 4 条 · 划定和公布 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定和公布。建成区具体范围由市、县级人民政府依实际确定并公布，其他区域也须公布。 -/
def areaPublicationRequiredRule (competentGovernment determined published : Bool) : Bool :=
  competentGovernment && determined && published

theorem areaPublicationRequired (a b : Bool) :
    areaPublicationRequiredRule a b false = false := by
  simp [areaPublicationRequiredRule]

example : areaPublicationRequiredRule true true true = true := by decide
example : areaPublicationRequiredRule true true false = false := by decide
```

</details>

> 第五条　禁止在下列地点燃放烟花爆竹：
> （一）文物保护单位、国家机关、幼儿园、学校、医疗机构、养老机构；
> （二）车站、码头、机场等交通枢纽，高速公路、隧道、高架路、立交桥等交通设施以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存、销售场所及其周边安全范围内；
> （四）输变电设施安全保护区内；
> （五）展览馆、博物馆、图书馆、档案馆等公共文化场所；
> （六）风景名胜区、山林、草场、苗圃等重点防火区以及工厂、矿山内严禁烟火的场所；
> （七）重要军事设施保护区；
> （八）监狱、看守所、拘留所等监管场所及其周边；
> （九）商场、集贸市场、体育场馆、公共娱乐场所等人员密集的场所；
> （十）法律、法规规定的其他禁止燃放烟花爆竹的地点。
> 禁止燃放烟花爆竹的地点，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹警示标识，并负责管理和维护。

[第 5 条 · 警示标识管理 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识管理。禁放地点的所有权人、使用权人或者管理单位负有标识设置、管理及维护义务。 -/
def signMaintenanceRequiredRule (coveredActor installed managed maintained : Bool) : Bool :=
  !coveredActor || (installed && managed && maintained)

theorem signMaintenanceRequired (a b : Bool) :
    signMaintenanceRequiredRule true a b false = false := by
  simp [signMaintenanceRequiredRule]

example : signMaintenanceRequiredRule true true true true = true := by decide
example : signMaintenanceRequiredRule true true false true = false := by decide
```

</details>

> 第六条　禁止燃放烟花爆竹区域以外的乡镇人民政府所在地建成区内限制燃放烟花爆竹，具体范围由县（市、区）人民政府根据实际确定，并向社会公布。
> 在限制燃放烟花爆竹的区域内，除农历除夕至正月初三以及正月十五全天允许燃放烟花爆竹以外，其他时间每日二十二时至次日五时禁止燃放烟花爆竹。

[第 6 条 · 限放范围公告 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限放范围公告。禁放区域外的乡镇驻地建成区限放范围由县级人民政府根据实际确定并公布。 -/
def townshipRangePublishedRule (countyGovernment actualConditions published : Bool) : Bool :=
  countyGovernment && actualConditions && published

theorem townshipRangePublished (a : Bool) :
    townshipRangePublishedRule true a false = false := by
  simp [townshipRangePublishedRule]

example : townshipRangePublishedRule true true true = true := by decide
example : townshipRangePublishedRule false true true = false := by decide
```

</details>

> 第七条　黄色及以上等级重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹。重污染天气预警信息由市人民政府按照规定程序向社会公布。

[第 7 条 · 预警信息公告 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警信息公告。市人民政府按照规定程序向社会公布预警信息。 -/
def alertProcedureRequiredRule (municipalGovernment prescribedProcedure published : Bool) : Bool :=
  municipalGovernment && prescribedProcedure && published

theorem alertProcedureRequired (a : Bool) :
    alertProcedureRequiredRule true false a = false := by
  simp [alertProcedureRequiredRule]

example : alertProcedureRequiredRule true true true = true := by decide
example : alertProcedureRequiredRule true true false = false := by decide
```

</details>

> 第九条　在禁止燃放烟花爆竹的区域外，燃放烟花爆竹应当遵守下列安全要求：
> （一）不得在建筑物走廊、楼梯、屋顶、阳台、窗口燃放烟花爆竹；
> （二）不得向行人、车辆、建（构）筑物、公共绿地、地下管网等投掷烟花爆竹；
> （三）不得妨碍行人、车辆安全通行和影响交通秩序；
> （四）不得采用其他危害公共安全和人身、财产安全的方式。

[第 9 条 · 交通秩序 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通秩序。对禁放区外情形核对行人和车辆通行及交通秩序。 -/
def vehiclePassageRequiredRule (pedestrianBlocked vehicleBlocked trafficDisrupted : Bool) : Bool :=
  !pedestrianBlocked && !vehicleBlocked && !trafficDisrupted

theorem vehiclePassageRequired (a b : Bool) :
    vehiclePassageRequiredRule a true b = false := by
  simp [vehiclePassageRequiredRule]

example : vehiclePassageRequiredRule false false false = true := by decide
example : vehiclePassageRequiredRule false false true = false := by decide
```

</details>

> 第十四条　鼓励单位和个人对违反本条例规定的行为进行劝阻、举报；公安机关、应急管理等部门接到举报后应当及时查处，并对举报人信息予以保密；经查证属实的，给予举报人奖励。举报和奖励办法由县级以上人民政府另行制定。

[第 14 条 · 举报处理 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报处理。收到举报时核对及时查处、保密和查证属实后的奖励。 -/
def verifiedReportRewardRequiredRule (received timely confidential verified rewarded : Bool) : Bool :=
  !received || (timely && confidential && (!verified || rewarded))

theorem verifiedReportRewardRequired (a b : Bool) :
    verifiedReportRewardRequiredRule true a b true false = false := by
  simp [verifiedReportRewardRequiredRule]

example : verifiedReportRewardRequiredRule true true true false false = true := by decide
example : verifiedReportRewardRequiredRule true true false true true = false := by decide
```

</details>

> 第十五条　在禁止燃放烟花爆竹的区域、时间内，从事物业服务、婚丧喜庆服务以及酒店、宾馆等的经营者，应当提前告知服务对象禁止燃放烟花爆竹的规定；对违法燃放烟花爆竹的行为予以劝阻，劝阻无效的应当及时向公安机关报告。

[第 15 条 · 服务经营者义务 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务经营者义务。适用时核对事前告知，发生违法时劝阻，劝阻无效时及时报告。 -/
def failedDiscouragementRequiresReportRule (covered notified violation discouraged failed reported : Bool) : Bool :=
  !covered || (notified && (!violation || (discouraged && (!failed || reported))))

theorem failedDiscouragementRequiresReport (a b : Bool) :
    failedDiscouragementRequiresReportRule true a true b true false = false := by
  simp [failedDiscouragementRequiresReportRule]

example : failedDiscouragementRequiresReportRule true true true true true true = true := by decide
example : failedDiscouragementRequiresReportRule true false false false false false = false := by decide
```

</details>

> 第十六条　市、县（市、区）人民政府确定的重大公共活动，确需在禁止燃放烟花爆竹区域、地点、时间内举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当按照分级管理的规定向公安机关提出申请。

[第 16 条 · 申请程序 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请程序。对政府确定的重大公共活动，在禁放范围内确有举办大型活动需要时产生主办单位申请义务。 -/
def applicationRequiresNecessityRule (governmentDesignated restricted largeEvent necessary : Bool) : Bool :=
  governmentDesignated && restricted && largeEvent && necessary

theorem applicationRequiresNecessity (a b c : Bool) :
    applicationRequiresNecessityRule a b c false = false := by
  simp [applicationRequiresNecessityRule]

example : applicationRequiresNecessityRule true true true true = true := by decide
example : applicationRequiresNecessityRule true false true true = false := by decide
```

</details>

> 第十九条　有关主管部门及其工作人员违反本条例规定，在燃放烟花爆竹管理工作中玩忽职守、滥用职权、徇私舞弊的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分。

[第 19 条 · 依法处分 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法处分。符合失职等违规条件的直接负责人员由有管理权限的机关依法处分。 -/
def disciplinaryAuthorityRequiredRule (misconduct directlyResponsible competent lawful : Bool) : Bool :=
  misconduct && directlyResponsible && competent && lawful

theorem disciplinaryAuthorityRequired (a b c : Bool) :
    disciplinaryAuthorityRequiredRule a b false c = false := by
  simp [disciplinaryAuthorityRequiredRule]

example : disciplinaryAuthorityRequiredRule true true true true = true := by decide
example : disciplinaryAuthorityRequiredRule true false true true = false := by decide
```

</details>

> 第二十条　在禁止燃放烟花爆竹的区域、地点、时间内，施放电子礼炮等烟花爆竹替代物品，造成环境污染的，依照有关法律、法规的规定处罚。

[第 20 条 · 替代品污染处罚转介 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 替代品污染处罚转介。禁放范围内施放替代品造成污染时，依有关法律、法规处理。 -/
def pollutionRequiredForReferralRule (restricted substitute pollution : Bool) : Bool :=
  restricted && substitute && pollution

theorem pollutionRequiredForReferral (a b : Bool) :
    pollutionRequiredForReferralRule a b false = false := by
  simp [pollutionRequiredForReferralRule]

example : pollutionRequiredForReferralRule true true true = true := by decide
example : pollutionRequiredForReferralRule false true true = false := by decide
```

</details>

> 第二十二条　本条例自2021年1月1日起施行。
> PAGE
> — 2 —

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](滁州市燃放烟花爆竹管理条例.lean#L208)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用年月日整数比较原文施行起点与给定日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveStartIncludedRule (date : Nat) : Bool :=
  decide (20210101 ≤ date)

theorem effectiveStartIncluded  :
    effectiveStartIncludedRule 20210101 = true := by
  simp [effectiveStartIncludedRule]

example : effectiveStartIncludedRule 20210101 = true := by decide
example : effectiveStartIncludedRule 20201231 = false := by decide
```

</details>

### [滁州市琅琊山风景名胜区条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65)

索引公布日 2018-07-02，施行日 2018-07-02。

> 第四条　风景名胜区范围以国务院批准的总体规划确定的范围为准。风景名胜区包括东部醉翁亭片区、西部普贤庵片区、北部清流关片区，总面积115平方公里。
> 东部醉翁亭片区范围：东至西涧路，北至滁定公路（Ｓ311省道），南至琅琊山林场边界，西至大英洼水库。
> 西部普贤庵片区范围：北起长洼水库，向西经施集镇板先李转向南至花山脚，东沿花山、菱角山脚至三板桥。
> 北部清流关片区范围：南起棺材山脚，西至珠龙镇小店，向北抵滁定公路及沙河集水库南岸，东沿大峰山脉向南至关山店。

[第 4 条 · 风景名胜区范围和三个片区 · 查看 Lean 形式化](滁州市琅琊山风景名胜区条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区范围和三个片区。国务院批准的总体规划确定范围。三个片区总面积为115平方公里，分别记录条文所列界址。 -/
inductive PlanningSource where
  | stateCouncilApprovedGeneralPlan | otherPlan
  deriving DecidableEq
inductive ScenicSection where
  | zuiwengting | puxianan | qingliuguan
def governsScenicExtent (source : PlanningSource) : Bool :=
  decide (source = .stateCouncilApprovedGeneralPlan)
def scenicAreaSquareKilometers : Nat := 115
def statutoryBoundaryDescription : ScenicSection → List String
  | .zuiwengting =>
      ["东至西涧路", "北至滁定公路（Ｓ311省道）", "南至琅琊山林场边界", "西至大英洼水库"]
  | .puxianan => ["北起长洼水库，向西经施集镇板先李转向南至花山脚", "东沿花山、菱角山脚至三板桥"]
  | .qingliuguan =>
      ["南起棺材山脚", "西至珠龙镇小店", "向北抵滁定公路及沙河集水库南岸", "东沿大峰山脉向南至关山店"]
theorem approved_plan_and_western_edge :
    governsScenicExtent .stateCouncilApprovedGeneralPlan = true ∧
    "东沿花山、菱角山脚至三板桥" ∈ statutoryBoundaryDescription .puxianan := by decide
example : governsScenicExtent .otherPlan = false := by decide
example : "西至珠龙镇小店" ∈ statutoryBoundaryDescription .qingliuguan := by decide
example : "西至大英洼水库" ∉ statutoryBoundaryDescription .puxianan := by decide
```

</details>

> 第二十五条　在风景名胜区内设置、张贴商业广告，举办大型或者营业性的游乐、演出、会展以及其他影响生态和景观的活动，应当经风景名胜区管理机构审核后，依法报有关主管部门批准。

[第 25 条 · 全条 · 查看 Lean 形式化](滁州市琅琊山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。景区内特定活动须先经景区管理机构审核，再依法报主管部门批准 -/
def requiresScenicReviewAndApproval
    (inScenicArea commercialAdvertising coveredEvent largeEvent forProfit
      otherEcologicalAndLandscapeImpact : Bool) : Prop :=
  (inScenicArea && (commercialAdvertising || (coveredEvent && (largeEvent || forProfit)) ||
    otherEcologicalAndLandscapeImpact)) = true

theorem largeEventRequiresReviewAndApproval
    (commercialAdvertising forProfit otherEcologicalAndLandscapeImpact : Bool) :
    requiresScenicReviewAndApproval true commercialAdvertising true true forProfit
      otherEcologicalAndLandscapeImpact := by
  cases commercialAdvertising <;> rfl

example : requiresScenicReviewAndApproval true false true false true false := by rfl
example : ¬ requiresScenicReviewAndApproval false true true true true true := by
  unfold requiresScenicReviewAndApproval
  decide
```

</details>

> 第二十七条　进入风景名胜区的游客和其他人员，应当自觉遵守风景名胜区的游览、安全等有关管理规定。
> 禁止擅自进入未开发开放区域进行游览、探险等影响风景名胜区资源安全和人身安全的活动。
> 在风景名胜区内搭建帐篷等野营设施应当在风景名胜区管理机构指定的区域进行。

[第 27 条 · 第三款 · 查看 Lean 形式化](滁州市琅琊山风景名胜区条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。景区内搭建帐篷等野营设施须在景区管理机构指定区域进行 -/
def violatesCampingLocationRule
    (inScenicArea setsUpCampingFacilities inDesignatedArea : Bool) : Prop :=
  (inScenicArea && setsUpCampingFacilities && !inDesignatedArea) = true

theorem campingOutsideDesignatedAreaViolatesLocationRule
    (inScenicArea setsUpCampingFacilities inDesignatedArea : Bool)
    (inside : inScenicArea = true) (installation : setsUpCampingFacilities = true)
    (outside : inDesignatedArea = false) :
    violatesCampingLocationRule inScenicArea setsUpCampingFacilities inDesignatedArea := by
  simp [violatesCampingLocationRule, inside, installation, outside]

example : violatesCampingLocationRule true true false := by rfl
example : ¬ violatesCampingLocationRule true true true := by
  unfold violatesCampingLocationRule
  decide
```

</details>

> 第三十条　风景名胜区管理机构应当加强风景名胜区秩序维护和安全保障管理：
> （一）根据风景名胜区游客容量，规划游览线路，禁止超过允许容量接纳游客；
> （二）建立健全安全保障制度，制定突发事件应急预案，定期开展应急演练，明确救助机构和救助人员职责；
> （三）完善服务设施，设置规范的地名标志、路标和景点、景物说明标志，在风景名胜区险要部位设置符合要求的安全设施和警示标志；
> （四）落实消防安全责任制，明确消防责任，完善消防设施。

[第 30 条 · 第一项后段 · 查看 Lean 形式化](滁州市琅琊山风景名胜区条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项后段。景区管理机构禁止超过允许容量接纳游客 -/
def admissionProhibitedByCapacity
    (visitorCount additionalVisitors allowedCapacity : Nat) : Prop :=
  allowedCapacity < visitorCount + additionalVisitors

theorem admittingOneVisitorAtCapacityIsProhibited (visitorCount allowedCapacity : Nat)
    (full : visitorCount = allowedCapacity) :
    admissionProhibitedByCapacity visitorCount 1 allowedCapacity := by
  subst visitorCount
  exact Nat.lt_succ_self allowedCapacity

example : admissionProhibitedByCapacity 10 2 11 := by
  unfold admissionProhibitedByCapacity
  decide
example : ¬ admissionProhibitedByCapacity 10 1 11 := by
  unfold admissionProhibitedByCapacity
  decide
```

</details>

### [滁州市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2)

索引公布日 2017-09-29，施行日 2018-01-01。

> 第四条　非物质文化遗产保护工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、部门负责、社会参与的原则。

[第 4 条 · 保护工作原则 · 查看 Lean 形式化](滁州市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护工作原则。核对政府主导、部门负责和社会参与。 -/
def socialParticipationRequiredRule (governmentLead departmentResponsibility participation : Bool) : Bool :=
  governmentLead && departmentResponsibility && participation

theorem socialParticipationRequired (a b : Bool) :
    socialParticipationRequiredRule a b false = false := by
  simp [socialParticipationRequiredRule]

example : socialParticipationRequiredRule true true true = true := by decide
example : socialParticipationRequiredRule true false true = false := by decide
```

</details>

> 第二十五条　在有效保护的基础上，鼓励和支持公民、法人和其他组织合理利用非物质文化遗产资源，开发具有地方特色的传统文化产品、服务和旅游项目。

[第 25 条 · 开发利用支持条件 · 查看 Lean 形式化](滁州市非物质文化遗产保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发利用支持条件。有效保护基础上的合理利用及地方特色开发属于本条鼓励支持范围。 -/
def effectiveProtectionRequiredRule (underProtection reasonable localCharacter : Bool) : Bool :=
  underProtection && reasonable && localCharacter

theorem effectiveProtectionRequired (a b : Bool) :
    effectiveProtectionRequiredRule false a b = false := by
  simp [effectiveProtectionRequiredRule]

example : effectiveProtectionRequiredRule true true true = true := by decide
example : effectiveProtectionRequiredRule true false true = false := by decide
```

</details>

### [滁州市高标准农田建设和保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc)

索引公布日 2026-01-12，施行日 2026-02-01。

> 第五条　县（市、区）人民政府应当优先把具备条件的永久基本农田和灌溉条件好、粮食产量高、增产潜力大的耕地规划建设成高标准农田。
> 禁止在25度以上坡耕地、严格管控类耕地、生态保护红线（红线内集中连片梯田或与保护对象共生的连片耕地除外）、退耕还林还草还湖还牧区域、城镇规划区范围内等开展高标准农田建设。

[第 5 条 · 规划优先对象 · 查看 Lean 形式化](滁州市高标准农田建设和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划优先对象。具备条件的永久基本农田，或者同时具有三项所列条件的耕地属于本条优先规划对象。 -/
def qualifiedPermanentFarmlandPriorityRule (qualifiedPermanent goodIrrigation highYield growthPotential : Bool) : Bool :=
  qualifiedPermanent || (goodIrrigation && highYield && growthPotential)

theorem qualifiedPermanentFarmlandPriority (a b c : Bool) :
    qualifiedPermanentFarmlandPriorityRule true a b c = true := by
  simp [qualifiedPermanentFarmlandPriorityRule]

example : qualifiedPermanentFarmlandPriorityRule false true true true = true := by decide
example : qualifiedPermanentFarmlandPriorityRule false true true false = false := by decide
```

</details>

> 第六条　市、县（市、区）人民政府农业农村主管部门应当会同发展改革、自然资源、水行政、文物、林业等部门，遵循国土空间规划，衔接耕地保护、生态保护、水利资源利用等有关规划，广泛征求社会意见，组织编制本行政区域高标准农田建设方案，经本级人民政府批准后组织实施。

[第 6 条 · 实施前批准 · 查看 Lean 形式化](滁州市高标准农田建设和保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施前批准。以本级政府批准作为建设方案组织实施的程序条件。 -/
def sameLevelApprovalRequiredRule (jointPreparation planningCoordination publicConsultation sameLevelApproval : Bool) : Bool :=
  jointPreparation && planningCoordination && publicConsultation && sameLevelApproval

theorem sameLevelApprovalRequired (a b c : Bool) :
    sameLevelApprovalRequiredRule a b c false = false := by
  simp [sameLevelApprovalRequiredRule]

example : sameLevelApprovalRequiredRule true true true true = true := by decide
example : sameLevelApprovalRequiredRule true true false true = false := by decide
```

</details>

> 第二十二条　本条例自2026年2月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [凤阳明中都城和明皇陵遗址保护条例](原文/凤阳明中都城和明皇陵遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 直接负责事项](条文补录801.lean#L11) · [第 8 条 · 并列义务](条文补录401.lean#L15) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 12 条 · 禁止行为](条文补录001.lean#L14) · [13](凤阳明中都城和明皇陵遗址保护条例.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 规定要求核对](条文补录1401.lean#L13) · [第 16 条 · 规划方案核对](条文补录1401.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L39) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 层级履行核对](条文补录4701.lean#L13) · [第 21 条 · 规划方案核对](条文补录1401.lean#L39) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 23 条 · 并列两项任务](条文补录1101.lean#L13) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 罚款区间](条文补录001.lean#L36) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 27 条 · 法律法规转致](条文补录1001.lean#L13) · [第 28 条 · 何时开始施行](条文补录14401.lean#L14) |
| [滁州市人民代表大会及其常务委员会立法程序规定](原文/滁州市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326) | 32 | [1](滁州市人民代表大会及其常务委员会立法程序规定.lean#L11) · [2](滁州市人民代表大会及其常务委员会立法程序规定.lean#L26) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L54) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 决定审批主体](条文补录2201.lean#L25) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L67) · [第 18 条 · 过半数](条文补录101.lean#L26) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [20](滁州市人民代表大会及其常务委员会立法程序规定.lean#L41) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 23 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 24 条 · 期限余量](数值规则.lean#L24) · [第 25 条 · 日数余量](条文补录001.lean#L62) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L38) · [第 28 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L42) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L76) |
| [滁州市优化营商环境条例](原文/滁州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 并列四项任务](条文补录1101.lean#L91) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L61) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 支持事项](条文补录1501.lean#L40) · [第 12 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 13 条 · 期限余量](数值规则.lean#L37) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 16 条 · 并列四项任务](条文补录1101.lean#L104) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 19 条 · 并列三项任务](条文补录1101.lean#L117) · [第 20 条 · 义务](行为规范001.lean#L65) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 24 条 · 及时办理](条文补录1201.lean#L26) · [25](滁州市优化营商环境条例.lean#L11) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 27 条 · 工作日数余量](条文补录001.lean#L89) · [第 28 条 · 条件义务](条文补录401.lean#L80) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 30 条 · 义务](行为规范001.lean#L69) · [第 31 条 · 层级履行核对](条文补录4701.lean#L58) · [第 32 条 · 义务](行为规范001.lean#L73) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 34 条 · 公示公开要求](条文补录2401.lean#L24) · [第 35 条 · 义务](行为规范001.lean#L77) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 37 条 · 并列两项任务](条文补录1101.lean#L130) · [第 38 条 · 义务](行为规范001.lean#L81) · [第 39 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 41 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 42 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 43 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 45 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 47 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 48 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 49 条 · 法律行政法规转致](条文补录1001.lean#L39) · [第 50 条 · 何时开始施行](条文补录001.lean#L103) |
| [滁州市住宅小区物业管理条例](原文/滁州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 分项义务](条文补录301.lean#L62) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 村居委员会职责](条文补录701.lean#L40) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 9 条 · 义务](行为规范001.lean#L88) · [第 10 条 · 日数余量](条文补录001.lean#L116) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 分句条件义务](条文补录601.lean#L53) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 鼓励事项](条文补录1501.lean#L54) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 分项禁止](条文补录301.lean#L87) · [第 17 条 · 日数余量](条文补录001.lean#L130) · [第 18 条 · 日数余量](条文补录001.lean#L148) · [第 19 条 · 可选办理方式](条文补录3101.lean#L26) · [第 20 条 · 义务中的两个备选分支](条文补录15001.lean#L12) · [21](滁州市住宅小区物业管理条例.lean#L12) · [第 22 条 · 分项禁止](条文补录301.lean#L110) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L92) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 26 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 28 条 · 会同办理](条文补录1201.lean#L39) · [第 29 条 · 分句条件义务](条文补录601.lean#L79) · [第 30 条 · 并列行为核对](条文补录2301.lean#L12) · [第 31 条 · 适用语境与履行义务](条文补录14803.lean#L11) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 33 条 · 分项禁止](条文补录301.lean#L136) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 35 条 · 鼓励事项](条文补录1501.lean#L68) · [第 36 条 · 任一情形](条文补录001.lean#L163) · [第 37 条 · 罚款区间](条文补录001.lean#L178) · [第 38 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 39 条 · 法律法规转致](条文补录1001.lean#L52) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 41 条 · 何时开始施行](条文补录001.lean#L194) |
| [滁州市促进光伏产业高质量发展条例](原文/滁州市促进光伏产业高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L166) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 8 条 · 并列五项任务](条文补录1101.lean#L143) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L111) · [11](滁州市促进光伏产业高质量发展条例.lean#L11) · [第 12 条 · 支持事项](条文补录1501.lean#L82) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 14 条 · 支持职责核对](条文补录2801.lean#L13) · [第 15 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [16](滁州市促进光伏产业高质量发展条例.lean#L26) · [第 17 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 20 条 · 并列五项任务](条文补录1101.lean#L156) · [第 21 条 · 鼓励事项](条文补录1501.lean#L96) · [第 22 条 · 鼓励事项](条文补录1501.lean#L110) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 25 条 · 加强工作](条文补录1701.lean#L38) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 27 条 · 义务](行为规范001.lean#L99) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 31 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 33 条 · 层级履行核对](条文补录4701.lean#L73) · [第 34 条 · 何时开始施行](条文补录001.lean#L207) |
| [滁州市养老服务促进条例](原文/滁州市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L182) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 比例下限](条文补录101.lean#L55) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L106) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 9 条 · 制定文件](条文补录1601.lean#L90) · [第 10 条 · 会同办理](条文补录1201.lean#L52) · [第 11 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 12 条 · 条件义务](条文补录401.lean#L93) · [第 13 条 · 义务](行为规范001.lean#L110) · [14](滁州市养老服务促进条例.lean#L51) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L12) · [16](滁州市养老服务促进条例.lean#L11) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 22 条 · 并列两项任务](条文补录1101.lean#L169) · [第 23 条 · 义务](行为规范001.lean#L114) · [第 24 条 · 义务](行为规范001.lean#L118) · [第 25 条 · 层级履行核对](条文补录4701.lean#L88) · [第 26 条 · 社会公开](条文补录1201.lean#L65) · [第 27 条 · 并列四项任务](条文补录1101.lean#L182) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 30 条 · 何时开始施行](条文补录001.lean#L220) |
| [滁州市历史文化名城保护条例](原文/滁州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 层级职责核对](条文补录4701.lean#L103) · [第 5 条 · 指定主体共同办理的核对](条文补录14204.lean#L10) · [第 6 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 10 条 · 数量下限](条文补录101.lean#L72) · [第 11 条 · 并列义务](条文补录401.lean#L106) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [14](滁州市历史文化名城保护条例.lean#L11) · [第 15 条 · 规划方案核对](条文补录1401.lean#L65) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 普遍禁止](条文补录701.lean#L66) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L28) · [21](滁州市历史文化名城保护条例.lean#L40) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 23 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 25 条 · 法律法规转致](条文补录1001.lean#L65) · [第 26 条 · 何时开始施行](条文补录001.lean#L233) |
| [滁州市市区饮用水水源保护条例](原文/滁州市市区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 并列两项任务](条文补录1101.lean#L195) · [8](滁州市市区饮用水水源保护条例.lean#L11) · [第 9 条 · 制定编制主体](条文补录2201.lean#L51) · [10](滁州市市区饮用水水源保护条例.lean#L31) · [11](滁州市市区饮用水水源保护条例.lean#L66) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 14 条 · 分项禁止](条文补录301.lean#L215) · [第 15 条 · 分项禁止](条文补录301.lean#L236) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 及时办理](条文补录1201.lean#L91) · [第 19 条 · 加强工作](条文补录1701.lean#L51) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 21 条 · 加强工作](条文补录1701.lean#L64) · [第 22 条 · 制定文件](条文补录1601.lean#L155) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 24 条 · 加强工作](条文补录1701.lean#L77) · [第 25 条 · 并列行为核对](条文补录2301.lean#L54) · [第 26 条 · 并列三项任务](条文补录1101.lean#L208) · [第 27 条 · 罚款区间](数值规则.lean#L64) · [第 28 条 · 处罚条件及认定核对](条文补录14201.lean#L11) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 30 条 · 何时开始施行](条文补录001.lean#L324) |
| [滁州市扬尘污染防治条例](原文/滁州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L260) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 5 条 · 义务](行为规范001.lean#L148) · [第 6 条 · 义务](行为规范001.lean#L152) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 8 条 · 直接负责事项](条文补录801.lean#L116) · [第 9 条 · 义务](行为规范001.lean#L156) · [第 10 条 · 并列行为核对](条文补录2301.lean#L68) · [11](滁州市扬尘污染防治条例.lean#L11) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 清单义务适用](条文补录2001.lean#L41) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 清单义务适用](条文补录2001.lean#L69) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 22 条 · 清单义务适用](条文补录2001.lean#L83) · [第 23 条 · 分句条件义务](条文补录601.lean#L131) · [第 24 条 · 层级履行核对](条文补录4701.lean#L118) · [第 25 条 · 分句条件义务](条文补录601.lean#L144) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 27 条 · 义务](行为规范001.lean#L160) · [第 28 条 · 义务](行为规范001.lean#L164) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 30 条 · 条件义务](条文补录401.lean#L171) · [第 31 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 32 条 · 罚款区间](条文补录001.lean#L337) · [第 33 条 · 罚款区间](条文补录001.lean#L350) · [第 34 条 · 罚款区间](数值规则.lean#L77) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 36 条 · 罚款区间](条文补录001.lean#L363) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 39 条 · 何时开始施行](条文补录14401.lean#L42) |
| [滁州市文明行为促进条例](原文/滁州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L276) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 并列两项任务](条文补录1101.lean#L221) · [第 7 条 · 办理程度核对](条文补录2501.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L171) · [第 9 条 · 适用语境与选择办理](条文补录14205.lean#L11) · [10](滁州市文明行为促进条例.lean#L11) · [第 11 条 · 制定文件](条文补录1601.lean#L194) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 并列两项任务](条文补录1101.lean#L234) · [第 14 条 · 加强工作](条文补录1701.lean#L90) · [第 15 条 · 组织开展活动](条文补录1701.lean#L103) · [第 16 条 · 义务](行为规范001.lean#L175) · [第 17 条 · 义务](行为规范001.lean#L179) · [第 18 条 · 义务](行为规范001.lean#L183) · [第 19 条 · 并列三项任务](条文补录1101.lean#L247) · [第 20 条 · 及时办理](条文补录1201.lean#L104) · [第 21 条 · 制定文件](条文补录1601.lean#L207) · [第 22 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 23 条 · 义务](行为规范001.lean#L187) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 25 条 · 条件许可行为](条文补录901.lean#L25) · [第 26 条 · 鼓励事项](条文补录1501.lean#L124) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 28 条 · 罚款区间](数值规则.lean#L90) · [第 29 条 · 罚款区间](条文补录001.lean#L376) · [30](滁州市文明行为促进条例.lean#L55) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 32 条 · 法律法规转致](条文补录1001.lean#L130) · [第 33 条 · 何时开始施行](条文补录14202.lean#L14) |
| [滁州市燃放烟花爆竹管理条例](原文/滁州市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473) | 22 | [1](滁州市燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L293) · [3](滁州市燃放烟花爆竹管理条例.lean#L26) · [4](滁州市燃放烟花爆竹管理条例.lean#L41) · [5](滁州市燃放烟花爆竹管理条例.lean#L57) · [6](滁州市燃放烟花爆竹管理条例.lean#L83) · [7](滁州市燃放烟花爆竹管理条例.lean#L99) · [第 8 条 · 条件义务](条文补录401.lean#L184) · [9](滁州市燃放烟花爆竹管理条例.lean#L114) · [第 10 条 · 禁止行为](条文补录001.lean#L389) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 12 条 · 直接负责事项](条文补录801.lean#L161) · [第 13 条 · 并列义务](条文补录401.lean#L197) · [14](滁州市燃放烟花爆竹管理条例.lean#L133) · [15](滁州市燃放烟花爆竹管理条例.lean#L148) · [16](滁州市燃放烟花爆竹管理条例.lean#L163) · [第 17 条 · 罚款区间](条文补录001.lean#L405) · [第 18 条 · 罚款区间](数值规则.lean#L103) · [19](滁州市燃放烟花爆竹管理条例.lean#L178) · [20](滁州市燃放烟花爆竹管理条例.lean#L193) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L143) · [22](滁州市燃放烟花爆竹管理条例.lean#L208) |
| [滁州市琅琊山风景名胜区条例](原文/滁州市琅琊山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [4](滁州市琅琊山风景名胜区条例.lean#L92) · [第 5 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 7 条 · 义务](行为规范001.lean#L194) · [第 8 条 · 职责分工事项](条文补录801.lean#L176) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 11 条 · 分句条件义务](条文补录601.lean#L157) · [第 12 条 · 条件义务](条文补录401.lean#L210) · [第 13 条 · 义务](行为规范001.lean#L198) · [第 14 条 · 书面方式](条文补录1201.lean#L117) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 16 条 · 协调关系核对](条文补录2701.lean#L51) · [第 17 条 · 分句条件义务](条文补录601.lean#L170) · [第 18 条 · 分句条件义务](条文补录601.lean#L183) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L202) · [第 23 条 · 分句条件义务](条文补录601.lean#L209) · [第 24 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [25](滁州市琅琊山风景名胜区条例.lean#L11) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [27](滁州市琅琊山风景名胜区条例.lean#L33) · [第 28 条 · 禁止行为](条文补录001.lean#L418) · [第 29 条 · 禁止行为](条文补录001.lean#L442) · [30](滁州市琅琊山风景名胜区条例.lean#L56) · [第 31 条 · 义务](行为规范001.lean#L206) · [第 32 条 · 义务](行为规范001.lean#L210) · [第 33 条 · 必经手续要求](条文补录14801.lean#L13) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 35 条 · 罚款区间](数值规则.lean#L116) · [第 36 条 · 罚款区间](条文补录001.lean#L461) · [第 37 条 · 罚款区间](条文补录001.lean#L477) · [第 38 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 41 条 · 何时开始施行](条文补录14202.lean#L28) |
| [滁州市非物质文化遗产保护条例](原文/滁州市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L309) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [4](滁州市非物质文化遗产保护条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 层级履行核对](条文补录4701.lean#L133) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 9 条 · 制定文件](条文补录1601.lean#L233) · [第 10 条 · 并列三项任务](条文补录1101.lean#L260) · [第 11 条 · 会同办理](条文补录1201.lean#L130) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 13 条 · 层级履行核对](条文补录4701.lean#L148) · [第 14 条 · 会同办理](条文补录1201.lean#L143) · [第 15 条 · 会同办理](条文补录1201.lean#L156) · [第 16 条 · 条件义务](条文补录401.lean#L223) · [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 20 条 · 并列两项任务](条文补录1101.lean#L273) · [第 21 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 23 条 · 义务](行为规范001.lean#L20) · [第 24 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [25](滁州市非物质文化遗产保护条例.lean#L26) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 27 条 · 条件禁止](条文补录401.lean#L236) · [第 28 条 · 义务](行为规范001.lean#L24) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 32 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 33 条 · 何时开始施行](条文补录14202.lean#L42) |
| [滁州市高标准农田建设和保护条例](原文/滁州市高标准农田建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L387) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [5](滁州市高标准农田建设和保护条例.lean#L11) · [6](滁州市高标准农田建设和保护条例.lean#L27) · [第 7 条 · 组织活动](条文补录1701.lean#L142) · [第 8 条 · 政策表述与资格](条文补录1901.lean#L237) · [第 9 条 · 并列原则核对](条文补录1401.lean#L91) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 11 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 12 条 · 并列义务](条文补录401.lean#L249) · [第 13 条 · 周期办理](条文补录1201.lean#L195) · [第 14 条 · 职责分工事项](条文补录801.lean#L221) · [第 15 条 · 层级履行核对](条文补录4701.lean#L163) · [第 16 条 · 层级履行核对](条文补录4701.lean#L178) · [第 17 条 · 加强工作](条文补录1701.lean#L155) · [第 18 条 · 层级履行核对](条文补录4701.lean#L193) · [第 19 条 · 禁止行为](条文补录001.lean#L508) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 21 条 · 法律法规转致](条文补录1001.lean#L195) · [22](施行日期.lean#L1) |
| [滁州市乡村旅游促进条例](原文/滁州市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L46) · [第 7 条 · 义务](行为规范001.lean#L50) · [第 8 条 · 组织活动](条文补录1701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L54) · [第 10 条 · 并列两项任务](条文补录1101.lean#L26) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 15 条 · 并列两项任务](条文补录1101.lean#L39) · [第 16 条 · 条件义务](条文补录401.lean#L41) · [第 17 条 · 并列两项任务](条文补录1101.lean#L52) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 并列三项任务](条文补录1101.lean#L65) · [第 20 条 · 层级履行核对](条文补录4701.lean#L28) · [第 21 条 · 层级履行核对](条文补录4701.lean#L43) · [第 22 条 · 会同办理](条文补录1201.lean#L13) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 26 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 27 条 · 并列两项任务](条文补录1101.lean#L78) · [第 28 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录001.lean#L49) |
| [滁州市城市绿化条例](原文/滁州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L199) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 办理程度核对](条文补录2501.lean#L39) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 比例下限](条文补录101.lean#L86) · [第 12 条 · 数量下限](条文补录101.lean#L102) · [第 13 条 · 阶段义务](条文补录501.lean#L41) · [第 14 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 16 条 · 比例下限](条文补录101.lean#L119) · [第 17 条 · 转引依据与办理记录](条文补录14802.lean#L10) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 日数余量](条文补录001.lean#L246) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 23 条 · 并列义务](条文补录401.lean#L132) · [第 24 条 · 条件义务](条文补录401.lean#L145) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 27 条 · 禁止](行为规范001.lean#L125) · [第 28 条 · 条件义务](条文补录401.lean#L158) · [第 29 条 · 禁止行为](条文补录001.lean#L262) · [第 30 条 · 义务](行为规范001.lean#L129) · [第 31 条 · 义务](行为规范001.lean#L133) · [第 32 条 · 义务](行为规范001.lean#L137) · [第 33 条 · 义务](行为规范001.lean#L141) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 35 条 · 同版引款前件](条文补录10201.lean#L12) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 37 条 · 罚款区间](条文补录001.lean#L284) · [第 38 条 · 罚款区间](数值规则.lean#L51) · [第 39 条 · 罚款区间](条文补录001.lean#L297) · [第 40 条 · 罚款区间](条文补录001.lean#L310) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 44 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 45 条 · 何时开始施行](条文补录14401.lean#L28) |
| [滁州市餐厨垃圾管理条例](原文/滁州市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 加强工作](条文补录1701.lean#L129) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 义务](行为规范001.lean#L217) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 8 条 · 数量下限](条文补录101.lean#L133) · [第 9 条 · 会同办理](条文补录1201.lean#L169) · [第 10 条 · 会同办理](条文补录1201.lean#L182) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 12 条 · 明示途径核对](条文补录2701.lean#L64) · [第 13 条 · 分项义务](条文补录301.lean#L325) · [第 14 条 · 分项义务](条文补录301.lean#L343) · [第 15 条 · 分项义务](条文补录301.lean#L365) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 主体权利行使](条文补录901.lean#L38) · [第 19 条 · 罚款区间](数值规则.lean#L129) · [第 20 条 · 罚款区间](条文补录001.lean#L494) · [第 21 条 · 法律法规转致](条文补录1001.lean#L169) · [第 22 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 23 条 · 义务](行为规范001.lean#L221) · [第 24 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 25 条 · 何时开始施行](条文补录14202.lean#L56) |
