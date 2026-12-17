# 伊犁哈萨克自治州地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 523 / 523 个可计条号，其中 509 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [伊犁哈萨克自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee)

索引公布日 2020-01-06，施行日 2020-03-01。

> 第五条　自治州各级人民政府应当建立政府扶持、村集体经济组织投入、社会资金参与的乡村清洁经费投入机制。
> 自治州鼓励和支持社会投资主体参与乡村垃圾、畜禽粪便、废弃物、污水等无害化处理设施建设、运营管理和资源化利用。
> 自治州鼓励有关部门、社会组织和个人通过捐资捐物、结对帮扶等形式，支持乡村清洁工作。

[第 5 条 · 乡村清洁经费投入机制 · 查看 Lean 形式化](伊犁哈萨克自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁经费投入机制。各级人民政府建立的经费机制涵盖政府扶持、村集体经济组织投入和社会资金参与 -/
def fundingMechanism (governmentSupport collectiveInvestment socialParticipation : Bool) : Bool :=
  governmentSupport && collectiveInvestment && socialParticipation

theorem fundingRequiresSocialParticipation (governmentSupport collectiveInvestment : Bool) :
    fundingMechanism governmentSupport collectiveInvestment false = false := by
  cases governmentSupport <;> cases collectiveInvestment <;> decide

example : fundingMechanism true true true = true := by decide
example : fundingMechanism true true false = false := by decide
```

</details>

> 第二十三条　村民委员会应当对本村环境整治和清洁负责，通过召集村民会议或者村民代表会议，制定并组织实施本村环境整治和清洁的村规民约。

[第 23 条 · 村民委员会制定和实施环境整治与清洁村规民约 · 查看 Lean 形式化](伊犁哈萨克自治州乡村清洁条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会制定和实施环境整治与清洁村规民约。村民委员会通过村民会议或村民代表会议制定村规民约，并组织实施 -/
def villageConventionDuty
    (villagerMeeting representativeMeeting conventionMade implemented : Bool) : Bool :=
  (villagerMeeting || representativeMeeting) && conventionMade && implemented

theorem representativeMeetingStillRequiresImplementation :
    villageConventionDuty false true true false = false := by decide

example : villageConventionDuty false true true true = true := by decide
example : villageConventionDuty false false true true = false := by decide
```

</details>

> 第三十三条　禁止将国家明令禁止的严重污染环境的生产工艺、设备和产品向乡村转移。

[第 33 条 · 全文 · 查看 Lean 形式化](伊犁哈萨克自治州乡村清洁条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。禁止将国家明令禁止的严重污染工艺、设备、产品向乡村转移。 -/
def ruralPollutingTransferBan33 (ruralDestination nationalExpressBan severePollution productionProcess equipment product : Bool) : Bool := ruralDestination && nationalExpressBan && severePollution && (productionProcess || equipment || product)
theorem ruralPollutingTransferBan33Positive : ruralPollutingTransferBan33 true true true false true false = true := rfl
example : ruralPollutingTransferBan33 true true true false true false = true := rfl
example : ruralPollutingTransferBan33 true false true false true false = false := rfl
```

</details>

### [伊犁哈萨克自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908)

按索引 2025-04-11 公布版本，2025-05-01 施行。

> 第三十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 36 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](伊犁哈萨克自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [伊犁哈萨克自治州人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3)

索引公布日 2024-08-10，施行日 2024-08-10。

> 第三条　自治州人民代表大会行使职权，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，坚持党的领导、人民当家作主、依法治国有机统一。
> 自治州人民代表大会议事活动，坚持以人民为中心，坚持和发展全过程人民民主，依照法定权限，遵循法定程序，实行民主集中制原则，充分发扬民主，集体行使职权。

[第 3 条 · 自治州人大议事活动中的法定权限、程序和集体行使职权 · 查看 Lean 形式化](伊犁哈萨克自治州人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州人大议事活动中的法定权限、程序和集体行使职权。以三个布尔条件表现本款所列程序约束中的一部分。 -/
def proceduralConditions (withinAuthority followsProcedure collective : Bool) : Bool :=
  withinAuthority && followsProcedure && collective

theorem noncollectiveFails (withinAuthority followsProcedure : Bool) :
    proceduralConditions withinAuthority followsProcedure false = false := by
  simp [proceduralConditions]

example : proceduralConditions true true true = true := by decide
example : proceduralConditions true false true = false := by decide
```

</details>

> 第十三条　主席团第一次会议分两个阶段举行。第一阶段会议推选主席团常务主席若干人，由自治州人民代表大会常务委员会主任召集并主持；第二阶段会议由推选出的主席团常务主席主持，并决定下列事项：
> （一）推选大会全体会议执行主席；
> （二）决定大会副秘书长的人选；
> （三）决定会议日程；
> （四）决定会议期间代表提出议案的截止时间；
> （五）其他需要主席团第一次会议决定的事项。

[第 13 条 · 主席团第一次会议两个阶段的主持安排 · 查看 Lean 形式化](伊犁哈萨克自治州人民代表大会议事规则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团第一次会议两个阶段的主持安排。第一阶段由自治州人大常委会主任主持，第二阶段由推选出的主席团常务主席主持。 -/
inductive FirstMeetingStage where
  | first
  | second
  deriving DecidableEq

inductive FirstMeetingChair where
  | standingCommitteeDirector
  | electedPresidiumStandingChairs
  deriving DecidableEq

def meetingChair : FirstMeetingStage → FirstMeetingChair
  | .first => .standingCommitteeDirector
  | .second => .electedPresidiumStandingChairs

theorem secondStageChair :
    meetingChair .second = .electedPresidiumStandingChairs := rfl

example : meetingChair .first = .standingCommitteeDirector := by decide
example : meetingChair .first ≠ .electedPresidiumStandingChairs := by decide
```

</details>

> 第二十二条　自治州人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。

[第 22 条 · 大会以技术手段便利代表履职 · 查看 Lean 形式化](伊犁哈萨克自治州人民代表大会议事规则.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会以技术手段便利代表履职。电子化会议文件资料以及以网络视频等方式为代表履职提供便利和服务，分别建模为会议的两项措施。 -/
def meetingTechMeasures (electronicDocuments technologyAssistedServices : Bool) : Bool :=
  electronicDocuments && technologyAssistedServices

theorem documentsAloneInsufficient :
    meetingTechMeasures true false = false := rfl

example : meetingTechMeasures true true = true := by decide
example : meetingTechMeasures false true = false := by decide
```

</details>

> 第三十二条　自治州人民代表大会代表向自治州人民代表大会提出的对各方面工作的建议、批评和意见，由自治州人民代表大会常务委员会的办事机构交由有关机关、组织研究办理。

[第 32 条 · 代表向大会提出建议、批评和意见的交办路径 · 查看 Lean 形式化](伊犁哈萨克自治州人民代表大会议事规则.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表向大会提出建议、批评和意见的交办路径。三类事项均由自治州人大常委会办事机构交有关机关、组织研究办理。 -/
inductive RepresentativeSubmission where
  | suggestion
  | criticism
  | opinion
  deriving DecidableEq

inductive FeedbackActor where
  | standingCommitteeOffice
  | relevantOrgansAndOrganizations
  deriving DecidableEq

def feedbackReferral (_submission : RepresentativeSubmission) :
    FeedbackActor × FeedbackActor :=
  (.standingCommitteeOffice, .relevantOrgansAndOrganizations)

theorem feedbackReferralRoute (submission : RepresentativeSubmission) :
    feedbackReferral submission =
      (.standingCommitteeOffice, .relevantOrgansAndOrganizations) := rfl

example : (feedbackReferral .criticism).2 = .relevantOrgansAndOrganizations := by decide
example : (feedbackReferral .opinion).2 ≠ .standingCommitteeOffice := by decide
```

</details>

> 第三十七条　自治州国民经济和社会发展计划、自治州预算经自治州人民代表大会批准后，在执行过程中必须作部分调整的，州人民政府应当将调整方案提请州人民代表大会常务委员会审查和批准。

[第 37 条 · 已获大会批准的自治州计划或预算在执行中必须部分调整 · 查看 Lean 形式化](伊犁哈萨克自治州人民代表大会议事规则.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已获大会批准的自治州计划或预算在执行中必须部分调整。州人民政府应将调整方案提请州人大常委会审查和批准。 -/
def mustSubmitAdjustmentForReviewAndApproval
    (approvedByCongress inExecution partialAdjustmentNecessary : Bool) : Bool :=
  approvedByCongress && inExecution && partialAdjustmentNecessary

theorem approvedExecutionAdjustmentRequiresReview :
    mustSubmitAdjustmentForReviewAndApproval true true true = true := rfl

example : mustSubmitAdjustmentForReviewAndApproval true true true = true := by decide
example : mustSubmitAdjustmentForReviewAndApproval true true false = false := by decide
```

</details>

> 第四十八条　自治州人民代表大会常务委员会组成人员、专门委员会组成人员，辞去州人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止。

[第 48 条 · 代表辞职请求获接受时相应委员会职务的终止 · 查看 Lean 形式化](伊犁哈萨克自治州人民代表大会议事规则.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表辞职请求获接受时相应委员会职务的终止。常委会或专门委员会组成人员辞去自治州人大代表职务的请求被接受后，相应职务终止。 -/
def committeeOfficeTerminatesUnderResignation
    (holdsCommitteeOffice resignationAccepted : Bool) : Bool :=
  holdsCommitteeOffice && resignationAccepted

theorem acceptedResignationEndsHeldOffice :
    committeeOfficeTerminatesUnderResignation true true = true := rfl

example : committeeOfficeTerminatesUnderResignation true true = true := by decide
example : committeeOfficeTerminatesUnderResignation true false = false := by decide
```

</details>

### [伊犁哈萨克自治州伊犁马保护与利用条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c)

索引公布日 2024-08-31，施行日 2024-10-01。

> 第二条　本条例所称伊犁马是指原产于伊犁哈萨克自治州，以哈萨克马母马为基础，经长期培育、遗传改良，符合国家农业行业伊犁马标准的马。

[第 2 条 · 认定范围 · 查看 Lean 形式化](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认定范围。法定伊犁马须原产自治州、以哈萨克母马为基础并符合国家农业行业标准。 -/
def yiliHorseDefinition2 (nativeToPrefecture kazakhMareLine meetsNationalIndustryStandard : Bool) : Bool := nativeToPrefecture && kazakhMareLine && meetsNationalIndustryStandard
theorem yiliHorseDefinition2Positive : yiliHorseDefinition2 true true true = true := rfl
example : yiliHorseDefinition2 true true true = true := rfl
example : yiliHorseDefinition2 true true false = false := rfl
```

</details>

> 第四条　伊犁马保护与利用坚持种质特性保护优先、政府引领、市场主导、社会参与、高效利用的原则。

[第 4 条 · 全文 · 查看 Lean 形式化](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。保护利用坚持种质保护优先、政府引领、市场主导、社会参与及高效利用。 -/
def yiliHorseGovernance4 (germplasmPriority governmentGuidance marketLead broadParticipation efficientUse : Bool) : Bool := germplasmPriority && governmentGuidance && marketLead && broadParticipation && efficientUse
theorem yiliHorseGovernance4Positive : yiliHorseGovernance4 true true true true true = true := rfl
example : yiliHorseGovernance4 true true true true true = true := rfl
example : yiliHorseGovernance4 true true false true true = false := rfl
```

</details>

> 第五条　伊犁哈萨克自治州人民政府（以下简称自治州人民政府），塔城、阿勒泰地区行政公署（以下简称地区行政公署），伊犁马优势产区县（市）人民政府（以下简称优势产区县（市）人民政府）统筹伊犁马保护与利用，组织编制伊犁马产业发展专项规划，纳入国民经济和社会发展规划，将伊犁马保护与利用经费列入本级财政预算。

[第 5 条 · 规划与预算 · 查看 Lean 形式化](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划与预算。有关政府和地区行政公署应编制产业专项规划、纳入国民经济和社会发展规划，并将相关经费列入本级财政预算。 -/
def Article5PlanningBudget (responsible prepared integrated budgeted : Bool) : Bool :=
  !responsible || (prepared && integrated && budgeted)

theorem article5_budgetRequired (prepared integrated : Bool) :
    Article5PlanningBudget true prepared integrated false = false := by
  cases prepared <;> cases integrated <;> rfl

example : Article5PlanningBudget true true true true = true := by decide
example : Article5PlanningBudget true true false true = false := by decide
```

</details>

> 第九条　伊犁马遗传改良坚持杂交改良与本品种选育结合，品种登记与性能测定协同，巩固伊犁马种质特性，提升专项性能，培育满足市场需求的多元化、专门化伊犁马新类型。

[第 9 条 · 登记监管原则 · 查看 Lean 形式化](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记监管原则。伊犁马遗传改良的品种登记与性能测定须协同。 -/
def yiliHorseRegistration9 (yiliHorseImprovement breedRegistration performanceEvaluation coordinated : Bool) : Bool := yiliHorseImprovement && breedRegistration && performanceEvaluation && coordinated
theorem yiliHorseRegistration9Positive : yiliHorseRegistration9 true true true true = true := rfl
example : yiliHorseRegistration9 true true true true = true := rfl
example : yiliHorseRegistration9 true false true true = false := rfl
```

</details>

> 第十二条　鼓励支持伊犁马核心育种场建设。伊犁马核心育种场应当制定育种方案，引进的种马须符合方案要求。
> 核心育种场应当采取分类培育、分区管理、分群饲养、分级定等措施，开展伊犁马杂交改良与本品种选育，对达到育种目标的群体实施横交固定与选育，引领和示范伊犁马专门化新类型培育。

[第 12 条 · 第一款准入 · 查看 Lean 形式化](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款准入。核心育种场应制定方案，所引入种马须符合方案。 -/
def coreFarmAdmission12 (coreFarm formalBreedingPlan introducedHorse conformsToPlan : Bool) : Bool := coreFarm && formalBreedingPlan && introducedHorse && conformsToPlan
theorem coreFarmAdmission12Positive : coreFarmAdmission12 true true true true = true := rfl
example : coreFarmAdmission12 true true true true = true := rfl
example : coreFarmAdmission12 true true true false = false := rfl
```

</details>

> 第二十二条　自治州人民政府，地区行政公署，优势产区县（市）人民政府应当制定优惠政策，在资金安排、人才引进、项目扶持、土地使用、品牌宣传等方面给予支持。
> 鼓励金融、保险机构提供支持伊犁马产业发展的信贷和保险产品。

[第 22 条 · 产业优惠政策 · 查看 Lean 形式化](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业优惠政策。有关政府和地区行政公署应制定优惠政策并给予资金、人才、项目、用地及品牌宣传等支持。 -/
def Article22Support
    (responsible policy funds talent projects land publicity : Bool) : Bool :=
  !responsible || (policy && funds && talent && projects && land && publicity)

theorem article22_policyRequired (funds talent projects land publicity : Bool)
    (h : Article22Support true false funds talent projects land publicity = true) :
    False := by
  simp [Article22Support] at h

example : Article22Support true true true true true true true = true := by decide
example : Article22Support true true true true true false true = false := by decide
```

</details>

> 第二十六条　本条例自2024年10月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自2024年10月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencedFrom26 (date : Nat) : Bool := decide (20241001 ≤ date)
theorem horseOrdinanceStarts26 : commencedFrom26 20241001 = true := by decide
example : commencedFrom26 20241002 = true := by decide
example : commencedFrom26 20240930 = false := by decide
```

</details>

> 第二十七条　本条例所称种质特性是指生物体遗传物质（种质）中所固有并能稳定遗传的一系列特性。
> 本条例所称遗传物质保护是对DNA、RNA、染色体以及其他生物体遗传信息载体的保护措施。

[第 27 条 · 第一款法律定义 · 查看 Lean 形式化](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款法律定义。种质特性为固有且能稳定遗传的特性。 -/
def germplasmTraitDefinition27 (inherentInGeneticMaterial consistentlyInherited : Bool) : Bool := inherentInGeneticMaterial && consistentlyInherited
theorem germplasmTraitDefinition27Positive : germplasmTraitDefinition27 true true = true := rfl
example : germplasmTraitDefinition27 true true = true := rfl
example : germplasmTraitDefinition27 true false = false := rfl
```

</details>

### [伊犁哈萨克自治州全域旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b)

索引公布日 2020-12-29，施行日 2021-03-01。

> 第十一条　州、地区、县(市)发展和改革、财政、公安、应急管理、农业农村、交通运输、自然资源、住房和城乡建设、林业和草原、畜牧兽医、水利、生态环境保护、市场监督、卫生健康、体育、气象等有关行政部门按照各自职责，负责全域旅游发展的相关管理和服务工作。

[第 11 条 · 全文 · 查看 Lean 形式化](伊犁哈萨克自治州全域旅游促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。州地县市相关行政部门按各自职能管理及服务全域旅游。 -/
def tourismDepartmentResponsibilities11 (prefectureRegionCounty listedDepartment assignedResponsibility tourismManagementOrService : Bool) : Bool := prefectureRegionCounty && listedDepartment && assignedResponsibility && tourismManagementOrService
theorem tourismDepartmentResponsibilities11Positive : tourismDepartmentResponsibilities11 true true true true = true := rfl
example : tourismDepartmentResponsibilities11 true true true true = true := rfl
example : tourismDepartmentResponsibilities11 true true false true = false := rfl
```

</details>

> 第十七条　州、地区、县(市)人民政府（行政公署）应当每年对全域旅游发展规划的实施情况组织评估，向本级人民代表大会常务委员会或者地区人大工作委员会报告，并向社会公布。

[第 17 条 · 年度规划实施评估 · 查看 Lean 形式化](伊犁哈萨克自治州全域旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度规划实施评估。州、地区、县市有关政府机关每年组织评估，向对应人大机构报告并向社会公布。 -/
def annualReviewComplete (assessed reported published : Bool) : Bool :=
  assessed && reported && published

theorem annualReviewRequiresReport (reported : Bool) :
    annualReviewComplete true reported true = reported := by
  cases reported <;> decide

example : annualReviewComplete true true true = true := by decide
example : annualReviewComplete true false true = false := by decide
```

</details>

> 第四十条　州、地区、县(市)人民政府（行政公署）提倡利用边境旅游区（点）、文物古迹、革命纪念馆、博物馆、文化馆等旅游资源开展边境游、红色游、研学游等活动。

[第 40 条 · 全文 · 查看 Lean 形式化](伊犁哈萨克自治州全域旅游促进条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列政府或行署提倡利用列举资源开展边境、红色及研学旅游。 -/
def thematicTourismEncouragement40 (prefectureRegionCountyGovernment qualifyingTourismResource borderTourism revolutionaryHeritageTourism educationalTourism : Bool) : Bool := prefectureRegionCountyGovernment && qualifyingTourismResource && (borderTourism || revolutionaryHeritageTourism || educationalTourism)
theorem thematicTourismEncouragement40Positive : thematicTourismEncouragement40 true true false false true = true := rfl
example : thematicTourismEncouragement40 true true false false true = true := rfl
example : thematicTourismEncouragement40 false true false false true = false := rfl
```

</details>

> 第四十一条　州、地区、县(市)人民政府（行政公署）支持利用温泉、气泉、森林、草原和少数民族医疗卫生资源，建设集气热特色疗养、民族医药养生保健、文化体验于一体的康养旅游基地，开发高端民族医疗、养老、康养、休闲养生等健康旅游。

[第 41 条 · 行政扶持范围 · 查看 Lean 形式化](伊犁哈萨克自治州全域旅游促进条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政扶持范围。所列政府和行署支持利用地方资源发展康养旅游基地和项目。 -/
def wellnessTourismSupport41 (prefectureRegionCountyGovernment qualifyingLocalResource wellnessBase healthTourismProgram : Bool) : Bool := prefectureRegionCountyGovernment && qualifyingLocalResource && (wellnessBase || healthTourismProgram)
theorem wellnessTourismSupport41Positive : wellnessTourismSupport41 true true false true = true := rfl
example : wellnessTourismSupport41 true true false true = true := rfl
example : wellnessTourismSupport41 false true false true = false := rfl
```

</details>

> 第四十九条　利用公共资源建设的旅游景区应当按照法律、法规和有关规定对残疾人、老年人、军人、学生等特定对象实行门票免费或者优惠。
> 鼓励具备条件的旅游景区对前款规定的特定对象实行门票免费或者优惠。
> 提倡旅游景区对居民实行通票、年票或者淡季免票。

[第 49 条 · 公共资源景区的门票优待 · 查看 Lean 形式化](伊犁哈萨克自治州全域旅游促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共资源景区的门票优待。以适用法律法规及有关规定确定对象范围，公共资源建设的景区须对适用对象实行免票或优惠。 -/
def ticketDutyMet (publicResources eligible free discounted : Bool) : Bool :=
  !(publicResources && eligible) || free || discounted

theorem eligiblePublicTicketAlternatives (free discounted : Bool) :
    ticketDutyMet true true free discounted = (free || discounted) := by
  cases free <;> cases discounted <;> decide

example : ticketDutyMet true true false true = true := by decide
example : ticketDutyMet true true false false = false := by decide
```

</details>

### [伊犁哈萨克自治州各民族交往交流交融促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e)

索引公布日 2023-12-13，施行日 2024-01-01。

> 第七条　县级以上人民政府文化和旅游、民族宗教事务、发展和改革等部门应当加强对旅游产业发展的规划、服务和监管，指导旅游企业、旅游景区（点）、旅游民宿挖掘自治州人文资源和文化底蕴，开发彰显铸牢中华民族共同体意识的旅游精品线路、旅游演艺项目、旅游特色产品。
> 鼓励各类景区（点）对县级以上民族团结进步模范个人出台门票减免优惠政策。

[第 7 条 · 景区门票减免优惠政策的鼓励对象 · 查看 Lean 形式化](伊犁哈萨克自治州各民族交往交流交融促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区门票减免优惠政策的鼓励对象。该款鼓励景区对县级以上民族团结进步模范个人出台门票减免优惠政策。授予层级用是否达到县级表示。 -/
def article7TicketPolicyTarget (individual unityProgressModel countyLevelOrAbove : Prop) : Prop :=
  individual ∧ unityProgressModel ∧ countyLevelOrAbove

theorem article7_belowCountyLevel
    {individual awarded countyLevelOrAbove : Prop}
    (belowCounty : ¬ countyLevelOrAbove) :
    ¬ article7TicketPolicyTarget individual awarded countyLevelOrAbove :=
  fun h => belowCounty h.2.2

example : article7TicketPolicyTarget True True True := by
  unfold article7TicketPolicyTarget
  decide

example : ¬ article7TicketPolicyTarget True True False := by
  unfold article7TicketPolicyTarget
  decide
```

</details>

> 第十一条　各级人民政府应当将铸牢中华民族共同体意识教育纳入国民教育、干部教育和社会教育体系，广泛组织开展宣传教育和实践活动。

[第 11 条 · 各级人民政府的共同体意识教育工作 · 查看 Lean 形式化](伊犁哈萨克自治州各民族交往交流交融促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府的共同体意识教育工作。各级人民政府须将相关教育纳入国民教育、干部教育和社会教育体系，并广泛组织宣传教育和实践活动。 -/
def article11EducationRequirements
    (nationalEducation cadreEducation socialEducation publicity practicalActivities : Prop) : Prop :=
  nationalEducation ∧ cadreEducation ∧ socialEducation ∧ publicity ∧ practicalActivities

theorem article11_missingSocialEducation
    {national cadre social publicity practice : Prop}
    (missing : ¬ social) :
    ¬ article11EducationRequirements national cadre social publicity practice :=
  fun h => missing h.2.2.1

example : article11EducationRequirements True True True True True := by
  unfold article11EducationRequirements
  decide

example : ¬ article11EducationRequirements True True False True True := by
  unfold article11EducationRequirements
  decide
```

</details>

### [伊犁哈萨克自治州新疆黑蜂遗传资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6)

索引公布日 2022-04-25，施行日 2022-05-01。

> 第四条　新疆黑蜂遗传资源保护区（以下简称保护区），以《新疆黑蜂遗传资源保护区总体规划》确定的范围为准。

[第 4 条 · 全文 · 查看 Lean 形式化](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。黑蜂遗传资源保护区以专门总体规划确定的范围为准。 -/
def blackBeeReserveBoundary4 (withinMasterPlan officialBlackBeePlan : Bool) : Bool := withinMasterPlan && officialBlackBeePlan
theorem blackBeeReserveBoundary4Positive : blackBeeReserveBoundary4 true true = true := rfl
example : blackBeeReserveBoundary4 true true = true := rfl
example : blackBeeReserveBoundary4 true false = false := rfl
```

</details>

> 第五条　新疆黑蜂遗传资源的保护坚持物种优先、分区管理、科学规划、合理利用的原则。

[第 5 条 · 全文 · 查看 Lean 形式化](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。保护遵循物种优先、分区管理、科学规划及合理利用。 -/
def blackBeeProtectionPrinciples5 (speciesPriority zoning scientificPlan reasonableUse : Bool) : Bool := speciesPriority && zoning && scientificPlan && reasonableUse
theorem blackBeeProtectionPrinciples5Positive : blackBeeProtectionPrinciples5 true true true true = true := rfl
example : blackBeeProtectionPrinciples5 true true true true = true := rfl
example : blackBeeProtectionPrinciples5 true false true true = false := rfl
```

</details>

> 第六条　自治州人民政府对新疆黑蜂遗传资源保护工作实行统一领导和组织协调；尼勒克县人民政府负责保护区的建设与管理。新疆黑蜂遗传资源保护经费应当列入本级财政预算。

[第 6 条 · 行政职责与本级财政预算 · 查看 Lean 形式化](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政职责与本级财政预算。自治州人民政府统一领导和组织协调，尼勒克县人民政府负责保护区建设与管理，所需保护经费列入本级财政预算。 -/
def administrativeAndBudgetDutiesComplete
    (prefectureLeads prefectureCoordinates countyBuilds countyManages budgeted : Bool) : Bool :=
  prefectureLeads && prefectureCoordinates && countyBuilds && countyManages && budgeted

theorem budget_missing_after_roles_fulfilled :
    administrativeAndBudgetDutiesComplete true true true true false = false := by decide

example : administrativeAndBudgetDutiesComplete true true true true true = true := by decide
example : administrativeAndBudgetDutiesComplete true true false true true = false := by decide
```

</details>

> 第七条　自治州农业农村主管部门指导新疆黑蜂遗传资源保护工作；尼勒克县农业农村主管部门具体负责新疆黑蜂遗传资源保护与管理工作。
> 生态环境、发展和改革、自然资源、公安、林业和草原、畜牧兽医、市场监督等部门在各自职责范围内，负责新疆黑蜂遗传资源保护与管理的相关工作。

[第 7 条 · 全文 · 查看 Lean 形式化](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。自治州主管部门指导，尼勒克县主管部门具体实施，其他所列部门按职责保护管理。 -/
def blackBeeAgency7 (prefectureAgriculture nilkaAgriculture otherListedAgency withinAssignedResponsibility : Bool) : Bool := (prefectureAgriculture || nilkaAgriculture || otherListedAgency) && withinAssignedResponsibility
theorem blackBeeAgency7Positive : blackBeeAgency7 false false true true = true := rfl
example : blackBeeAgency7 false false true true = true := rfl
example : blackBeeAgency7 true false false false = false := rfl
```

</details>

> 第九条　支持社会力量参与新疆黑蜂遗传资源保护，鼓励国内科研机构与科研人员对新疆黑蜂遗传资源进行科学研究，提升保护、开发与利用水平。

[第 9 条 · 参与与扶持范围 · 查看 Lean 形式化](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与与扶持范围。支持社会参与，鼓励国内科研机构及人员参与黑蜂遗传资源保护研究。 -/
def blackBeePublicParticipation9 (socialContributor domesticResearchBody domesticResearcher blackBeeConservation : Bool) : Bool := (socialContributor || domesticResearchBody || domesticResearcher) && blackBeeConservation
theorem blackBeePublicParticipation9Positive : blackBeePublicParticipation9 false false true true = true := rfl
example : blackBeePublicParticipation9 false false true true = true := rfl
example : blackBeePublicParticipation9 true true true false = false := rfl
```

</details>

> 第十四条　根据新疆黑蜂分布及其生活和繁衍习性，将保护区内纯种新疆黑蜂自然繁殖、栖息比较密集的区域，划分为自然交尾区；将避免纯种新疆黑蜂与其他异（杂）种蜂群杂交划定的隔离区域划分为隔离区。

[第 14 条 · 行政分区 · 查看 Lean 形式化](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政分区。保护区内符合依法界定条件的区域分别划为自然交尾区和隔离区。 -/
def blackBeeZoning14 (insideReserve naturalBreedingHabitat formallyDesignatedIsolation : Bool) : Bool := insideReserve && (naturalBreedingHabitat || formallyDesignatedIsolation)
theorem blackBeeZoning14Positive : blackBeeZoning14 true false true = true := rfl
example : blackBeeZoning14 true false true = true := rfl
example : blackBeeZoning14 false true true = false := rfl
```

</details>

> 第二十六条　违反本条例规定，擅自移动或者破坏保护区区碑、界碑、界桩和标识的，由尼勒克县农业农村主管部门责令改正，处一百元以上五千元以下罚款。

[第 26 条 · 擅自移动或者破坏保护区标识的行政罚款 · 查看 Lean 形式化](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自移动或者破坏保护区标识的行政罚款。就该条列举的保护区标记，擅自移动或破坏触发由尼勒克县农业农村主管部门责令改正并处一百元以上五千元以下罚款。模型只判定行为是否落入该条及金额范围。 -/
def signFineAllowed (listedMarker unauthorized moved damaged : Bool) (yuan : Nat) : Prop :=
  listedMarker = true ∧ unauthorized = true ∧ (moved = true ∨ damaged = true) ∧
  100 ≤ yuan ∧ yuan ≤ 5000

theorem sign_fine_includes_both_boundaries :
    signFineAllowed true true true false 100 ∧ signFineAllowed true true true false 5000 := by
  unfold signFineAllowed
  decide

example : signFineAllowed true true false true 400 := by unfold signFineAllowed; decide
example : ¬ signFineAllowed true true true false 5001 := by unfold signFineAllowed; decide
example : ¬ signFineAllowed true false true false 100 := by unfold signFineAllowed; decide
```

</details>

> 第三十条　自治州纳入《国家级畜禽遗传资源保护名录》中的其它蜜蜂遗传资源，可以由该蜜蜂遗传资源所在地的县级人民政府参照本条例实施保护与管理。

[第 30 条 · 全文 · 查看 Lean 形式化](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。州内国家级保护名录中的其他蜜蜂遗传资源，可由所在地县政府参照条例保护管理。 -/
def otherBeeReference30 (inPrefecture otherBeeResource onNationalList countyGovernmentOfOrigin : Bool) : Bool := inPrefecture && otherBeeResource && onNationalList && countyGovernmentOfOrigin
theorem otherBeeReference30Positive : otherBeeReference30 true true true true = true := rfl
example : otherBeeReference30 true true true true = true := rfl
example : otherBeeReference30 true true false true = false := rfl
```

</details>

### [伊犁哈萨克自治州民宿管理与促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437)

索引公布日 2024-12-31，施行日 2025-02-01。

> 第三条　本条例所称民宿，是指民宿经营者利用当地民居等相关闲置资源开办，经营用客房最高四层且建筑面积不超过800平方米，为消费者提供体验当地自然景观、特色文化与生产生活方式的小型住宿场所。

[第 3 条 · 民宿定义及其经营用客房规模 · 查看 Lean 形式化](伊犁哈萨克自治州民宿管理与促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民宿定义及其经营用客房规模。民宿利用当地民居等相关闲置资源开办，提供体验当地景观、文化与生产生活方式的小型住宿，经营用客房最高四层、建筑面积不超过800平方米。面积以有理数表示。 -/
def article3Homestay (localIdleResources smallLodging localExperience : Prop)
    (highestGuestRoomFloor : Nat) (buildingAreaSquareMetres : Rat) : Prop :=
  localIdleResources ∧ smallLodging ∧ localExperience ∧
    highestGuestRoomFloor ≤ 4 ∧ buildingAreaSquareMetres ≤ 800

theorem guestRoomFloorLimitIsMandatory
    (resources small experience : Prop) (floor : Nat) (area : Rat)
    (aboveLimit : 4 < floor) : ¬ article3Homestay resources small experience floor area :=
  fun qualifies => Nat.not_le_of_lt aboveLimit qualifies.2.2.2.1

example : article3Homestay True True True 4 800 := by
  unfold article3Homestay
  decide
example : ¬ article3Homestay True True True 4 (801 : Rat) := by
  unfold article3Homestay
  decide
```

</details>

> 第十八条　县级以上人民政府可以对农户和村集体经济组织的乡村民宿产业贷款提供贴息补助。
> 鼓励金融机构通过创新金融产品、简化贷款审批手续，加大对民宿产业发展的信贷支持。

[第 18 条 · 第一款，乡村民宿产业贷款贴息 · 查看 Lean 形式化](伊犁哈萨克自治州民宿管理与促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，乡村民宿产业贷款贴息。县级以上人民政府可以对农户或村集体经济组织的乡村民宿产业贷款提供贴息补助。 -/
def article18InterestSubsidyApplies
    (countyLevelOrAbove farmHousehold villageCollective ruralHomestayIndustryLoan : Bool) : Bool :=
  countyLevelOrAbove && (farmHousehold || villageCollective) && ruralHomestayIndustryLoan

theorem farmHouseholdRuralLoanQualifies (villageCollective : Bool) :
    article18InterestSubsidyApplies true true villageCollective true = true := by
  simp [article18InterestSubsidyApplies]

example : article18InterestSubsidyApplies true false true true = true := by decide
example : article18InterestSubsidyApplies false true false true = false := by decide
example : article18InterestSubsidyApplies true true false false = false := by decide
```

</details>

> 第二十六条　本条例自2025年2月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250201 day

theorem boundary : ¬ started 20250131 ∧ started 20250201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [伊犁哈萨克自治州渔业资源保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba)

索引公布日 2019-03-18，施行日 2019-04-01。

> 第三条　自治州渔业资源保护遵循统筹规划、生态环境保护与经济持续发展相统一、自然繁殖与人工养殖兼顾的原则。

[第 3 条 · 全文 · 查看 Lean 形式化](伊犁哈萨克自治州渔业资源保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。渔业资源保护统筹规划，统一生态与持续经济发展，兼顾自然繁殖和人工养殖。 -/
def fisheryPlanningPrinciples3 (coordinatedPlanning economyAndEnvironment naturalAndAquaculture : Bool) : Bool := coordinatedPlanning && economyAndEnvironment && naturalAndAquaculture
theorem fisheryPlanningPrinciples3Positive : fisheryPlanningPrinciples3 true true true = true := rfl
example : fisheryPlanningPrinciples3 true true true = true := rfl
example : fisheryPlanningPrinciples3 true true false = false := rfl
```

</details>

> 第八条　自治州人民政府、塔城地区、阿勒泰地区行署与沿大中型河流、河道型水库两岸的县市人民政府，有关县市人民政府与沿岸乡镇人民政府应当建立层级渔业资源保护责任制，实施责任管理。
> 有关乡镇人民政府应当与沿岸村民委员会、街道社区、住户居民建立渔业资源保护网格化管理机制，推动全民参与共同保护。
> 县级以上渔业行政部门应当设立举报电话，建立举报制度，接到群众举报及时调查处理。

[第 8 条 · 县级以上渔业行政部门的举报处理 · 查看 Lean 形式化](伊犁哈萨克自治州渔业资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上渔业行政部门的举报处理。应当设立举报电话、建立举报制度，并在接到群众举报时及时调查处理。 -/
def reportHandlingComplies (hotline system received handledPromptly : Bool) : Bool :=
  hotline && system && (!received || handledPromptly)

theorem reportHandlingComplies_iff (hotline system received handledPromptly : Bool) :
    reportHandlingComplies hotline system received handledPromptly = true ↔
      hotline = true ∧ system = true ∧ (received = true → handledPromptly = true) := by
  cases hotline <;> cases system <;> cases received <;> cases handledPromptly <;> decide

example : reportHandlingComplies true true false false = true := by decide
example : reportHandlingComplies true true true false = false := by decide
```

</details>

> 第二十条　渔业行政主管部门应当在养殖生产相对集中的地区配备专业技术人员，开展科技培训，指导养殖生产者按照操作规程从事养殖生产。

[第 20 条 · 行政服务 · 查看 Lean 形式化](伊犁哈萨克自治州渔业资源保护条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政服务。主管部门在养殖集中地配置人员、开展培训并指导依法依规生产。 -/
def fisheryAgencyDuty20 (fisheryAdministrativeAuthority intensiveAquacultureArea technicalStaff training guidanceUnderRules : Bool) : Bool := fisheryAdministrativeAuthority && intensiveAquacultureArea && technicalStaff && training && guidanceUnderRules
theorem fisheryAgencyDuty20Positive : fisheryAgencyDuty20 true true true true true = true := rfl
example : fisheryAgencyDuty20 true true true true true = true := rfl
example : fisheryAgencyDuty20 true true false true true = false := rfl
```

</details>

> 第二十四条　国家和自治区水产种质资源保护区、自治州重点天然渔业水域的环境和功能受法律保护。
> 禁止在前款规定的水域新建排污口，已经建成的应当达标排放。

[第 24 条 · 范围和排污口规则 · 查看 Lean 形式化](伊犁哈萨克自治州渔业资源保护条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 范围和排污口规则。列举水域禁止新建排污口，既有排污口须达标排放。 -/
def fisheryOutfallBan24 (nationalOrProvincialGermplasmReserve prefectureKeyNaturalFishery newOutfall : Bool) : Bool := (nationalOrProvincialGermplasmReserve || prefectureKeyNaturalFishery) && newOutfall
theorem fisheryOutfallBan24Positive : fisheryOutfallBan24 false true true = true := rfl
example : fisheryOutfallBan24 false true true = true := rfl
example : fisheryOutfallBan24 false true false = false := rfl
def existingOutfallDuty24 (protectedWater existingOutfall : Bool) : Bool :=
  protectedWater && existingOutfall
example : existingOutfallDuty24 true true = true := rfl
example : existingOutfallDuty24 false true = false := rfl
```

</details>

> 第二十五条　征用、征收渔业养殖基地、水池（塘），应当依法办理征用、征收和补偿手续。

[第 25 条 · 征用或征收养殖场所的手续 · 查看 Lean 形式化](伊犁哈萨克自治州渔业资源保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征用或征收养殖场所的手续。征用或征收渔业养殖基地、水池（塘）时，应当依法办理相应征用或征收手续及补偿手续。 -/
inductive TakingKind
  | requisition
  | expropriation

def takingProcedureComplies (kind : TakingKind)
    (requisitionHandled expropriationHandled compensationHandled : Bool) : Bool :=
  compensationHandled && (match kind with
    | .requisition => requisitionHandled
    | .expropriation => expropriationHandled)

theorem takingProcedureComplies_iff (kind : TakingKind)
    (requisitionHandled expropriationHandled compensationHandled : Bool) :
    takingProcedureComplies kind requisitionHandled expropriationHandled compensationHandled = true ↔
      compensationHandled = true ∧ (match kind with
        | .requisition => requisitionHandled = true
        | .expropriation => expropriationHandled = true) := by
  cases kind <;> cases requisitionHandled <;> cases expropriationHandled <;>
    cases compensationHandled <;> decide

example : takingProcedureComplies .requisition true false true = true := by decide
example : takingProcedureComplies .expropriation true false true = false := by decide
example : takingProcedureComplies .expropriation false true false = false := by decide
```

</details>

### [伊犁哈萨克自治州绿化管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c)

索引公布日 2020-06-19，施行日 2020-07-01。

> 第十六条　建设工程附属绿化工程应当与主体工程同时规划、同时设计，并按照批准的设计方案建设。
> 附属绿化工程竣工后，建设单位应当按照规定的养护期进行养护，养护期满后向绿化养护管理责任单位办理移交手续。

[第 16 条 · 第十六条附属绿化工程建设与移交 · 查看 Lean 形式化](伊犁哈萨克自治州绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条附属绿化工程建设与移交。同时规划、同时设计及按批准方案建设分别检查；竣工之后检查规定养护是否完成，养护期满后检查是否移交给责任单位。 -/
def ancillaryGreeningRequirements
    (plannedTogether designedTogether builtAsApproved completed prescribedMaintenance
      maintenancePeriodExpired handedOverToResponsibleUnit : Prop) : Prop :=
  plannedTogether ∧ designedTogether ∧ builtAsApproved ∧
    (completed → prescribedMaintenance ∧
      (maintenancePeriodExpired → handedOverToResponsibleUnit))

theorem handoverRequiredAfterMaintenancePeriod
    {planned designed approved completed maintained expired handedOver : Prop}
    (requirements :
      ancillaryGreeningRequirements planned designed approved completed maintained expired handedOver)
    (constructionCompleted : completed) (periodExpired : expired) : handedOver :=
  (requirements.2.2.2 constructionCompleted).2 periodExpired

example : ancillaryGreeningRequirements True True True True True False False := by
  unfold ancillaryGreeningRequirements
  decide

example : ¬ ancillaryGreeningRequirements True True True True True True False := by
  unfold ancillaryGreeningRequirements
  decide
```

</details>

> 第二十五条　村民在房前屋后种植的林木归其所有，林木的采伐不需办理相关批准手续。

[第 25 条 · 房前屋后林木权属与采伐 · 查看 Lean 形式化](伊犁哈萨克自治州绿化管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房前屋后林木权属与采伐。村民在房前屋后种植的林木归其所有，采伐不需办理相关批准手续。模型只认定本条覆盖的林木。 -/
structure HomeTreeEntitlements (Person : Type) where
  owner : Person
  fellingApprovalRequired : Bool
  deriving DecidableEq
def villageHomeTreeRights {Person : Type} (planter : Person)
    (planterIsVillager frontOrBackOfHome : Bool) : Option (HomeTreeEntitlements Person) :=
  if planterIsVillager && frontOrBackOfHome then some ⟨planter, false⟩ else none
theorem villageHomeTreeRightsIff {Person : Type} (planter : Person)
    (planterIsVillager frontOrBackOfHome : Bool) :
    villageHomeTreeRights planter planterIsVillager frontOrBackOfHome = some ⟨planter, false⟩ ↔
      planterIsVillager = true ∧ frontOrBackOfHome = true := by
  cases planterIsVillager <;> cases frontOrBackOfHome <;> simp [villageHomeTreeRights]
example : villageHomeTreeRights "村民甲" true true = some ⟨"村民甲", false⟩ := by decide
example : villageHomeTreeRights "村民甲" true false = none := by decide
```

</details>

> 第二十六条　因工程建设或者其他特殊原因确需临时使用城乡绿地的，应当依法办理临时用地手续。
> 临时用地单位和个人应当按照范围和期限用地。临时使用期满后，应当清理现场，限期恢复绿地。

[第 26 条 · 第二十六条临时用地手续、使用范围和期限与期满恢复 · 查看 Lean 形式化](伊犁哈萨克自治州绿化管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条临时用地手续、使用范围和期限与期满恢复。工程建设或其他特殊原因确需临时使用城乡绿地时应依法办理临时用地手续，临时用地者应遵守范围与期限，并在期满后清理现场及限期恢复。 -/
def temporaryGreenspaceRequirements
    (necessaryForQualifyingReason usingTemporaryLand permitsProcessed withinScope withinTerm
      termExpired siteCleared restoredByDeadline : Prop) : Prop :=
  (necessaryForQualifyingReason → permitsProcessed) ∧
    (usingTemporaryLand → withinScope ∧ withinTerm ∧
      (termExpired → siteCleared ∧ restoredByDeadline))

theorem expirationRequiresCleanupAndRestoration
    {necessary usingLand permits scope term expired cleared restored : Prop}
    (requirements :
      temporaryGreenspaceRequirements necessary usingLand permits scope term expired cleared restored)
    (temporaryUser : usingLand) (periodExpired : expired) : cleared ∧ restored :=
  (requirements.2 temporaryUser).2.2 periodExpired

example : temporaryGreenspaceRequirements True True True True True False False False := by
  unfold temporaryGreenspaceRequirements
  decide

example : ¬ temporaryGreenspaceRequirements True True True True True True True False := by
  unfold temporaryGreenspaceRequirements
  decide
```

</details>

### [伊犁哈萨克自治州野生果林资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341)

索引公布日 2023-11-08，施行日 2023-12-01。

> 第十二条　县（市）人民政府林业和草原主管部门应当会同乡（镇）人民政府、村民委员会，与林地、草原承包经营权人、使用权人协商，在野生果林集中连片分布区域建立野生果林保护点（小区）。
> 保护点（小区）由县（市）人民政府审核，报自治州人民政府或者地区行署批准后向社会公布。

[第 12 条 · 野生果林保护点（小区）的公布程序 · 查看 Lean 形式化](伊犁哈萨克自治州野生果林资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 野生果林保护点（小区）的公布程序。保护点（小区）须经县（市）人民政府审核，再经自治州人民政府或者地区行署批准后向社会公布。以批准已经发生表示公布前的批准条件。 -/
def publicationConditions
    (countyReviewed prefectureApproved prefecturalOfficeApproved : Bool) : Prop :=
  countyReviewed = true ∧ (prefectureApproved = true ∨ prefecturalOfficeApproved = true)

theorem prefecturalOfficeApprovalSatisfiesPublicationCondition
    (prefectureApproved : Bool) :
    publicationConditions true prefectureApproved true :=
  ⟨rfl, Or.inr rfl⟩

example : publicationConditions true true false := by
  unfold publicationConditions
  decide

example : ¬ publicationConditions false true false := by
  unfold publicationConditions
  decide

example : ¬ publicationConditions true false false := by
  unfold publicationConditions
  decide
```

</details>

> 第十四条　保护点（小区）内原有林地、草原承包经营权人、使用权人应当与野生果林所在地乡（镇）人民政府或者村民委员会签订保护责任书，明确野生果林保护责任；原有的林地、草原承包经营权人、使用权人确有必要迁出的，保护点（小区）所在地县（市）人民政府应当予以妥善安置。

[第 14 条 · 保护点（小区）内原有权利人的安置 · 查看 Lean 形式化](伊犁哈萨克自治州野生果林资源保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护点（小区）内原有权利人的安置。保护点（小区）内原有林地、草原承包经营权人或者使用权人确有必要迁出时，所在地县（市）人民政府应当妥善安置。 -/
def resettlementDuty
    (insideProtectionSite existingContractRight existingUseRight relocationNecessary : Bool) : Prop :=
  insideProtectionSite = true ∧
    (existingContractRight = true ∨ existingUseRight = true) ∧ relocationNecessary = true

theorem existingUseRightCanTriggerResettlementDuty :
    resettlementDuty true false true true :=
  ⟨rfl, Or.inr rfl, rfl⟩

example : resettlementDuty true true false true := by
  unfold resettlementDuty
  decide

example : ¬ resettlementDuty true true false false := by
  unfold resettlementDuty
  decide

example : ¬ resettlementDuty false false true true := by
  unfold resettlementDuty
  decide
```

</details>

### [伊犁哈萨克自治州饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b)

索引公布日 2024-11-01，施行日 2024-12-01。

> 第四条　自治州人民政府，塔城、阿勒泰地区行政公署，县（市）人民政府应当将饮用水水源保护纳入国民经济和社会发展规划，并与水安全规划、国土空间规划、生态环境保护规划等相衔接，建立饮用水水源保护机制以及饮用水水源保护目标责任制和考核评价制度，饮用水水源保护所需经费纳入本级财政预算。
> 乡（镇）人民政府、街道办事处应当依法做好本辖区内饮用水水源保护工作，并指导村民委员会、居民委员会协助做好饮用水水源保护。

[第 4 条 · 第一款的规划衔接和财政预算事项 · 查看 Lean 形式化](伊犁哈萨克自治州饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的规划衔接和财政预算事项。条文列举的政府及行政公署应将饮用水水源保护纳入发展规划、与列明的相关规划相衔接，并将所需经费纳入本级财政预算。 -/
def sourcePlanningBudgetSatisfied (coveredAuthority inDevelopmentPlan
    alignsWithWaterPlan alignsWithSpatialPlan alignsWithEcologyPlan inBudget : Bool) : Bool :=
  !coveredAuthority ||
    (inDevelopmentPlan && alignsWithWaterPlan && alignsWithSpatialPlan &&
      alignsWithEcologyPlan && inBudget)

theorem planningAloneDoesNotSatisfyBudget
    (development water spatial ecology : Bool) :
    sourcePlanningBudgetSatisfied true development water spatial ecology false = false := by
  simp [sourcePlanningBudgetSatisfied]

example : sourcePlanningBudgetSatisfied true true true true true true = true := by decide
example : sourcePlanningBudgetSatisfied true true true true false true = false := by decide
```

</details>

> 第十八条　县级以上人民政府应当建立饮用水水源生态保护补偿机制，对按照规定或者约定开展饮用水水源生态保护而造成损失的单位和个人，依法予以补偿。

[第 18 条 · 依法补偿的对象条件 · 查看 Lean 形式化](伊犁哈萨克自治州饮用水水源保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法补偿的对象条件。单位和个人按规定或约定开展饮用水水源生态保护并因此遭受损失时，由县级以上人民政府依法予以补偿。 -/
def sourceProtectionCompensationApplies (underRules underAgreement resultingLoss : Bool) : Bool :=
  (underRules || underAgreement) && resultingLoss

theorem agreementSatisfiesBasisWithLoss (underRules resultingLoss : Bool) :
    sourceProtectionCompensationApplies underRules true resultingLoss = resultingLoss := by
  simp [sourceProtectionCompensationApplies]

example : sourceProtectionCompensationApplies true false true = true := by decide
example : sourceProtectionCompensationApplies false true false = false := by decide
```

</details>

### [伊犁河谷生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48)

索引公布日 2022-07-16，施行日 2022-07-16。

> 第九条　自治州、河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当将河谷生态环境保护纳入国土空间规划、国民经济和社会发展规划。
> 自治州人民政府生态环境保护主管部门会同有关部门，根据国家、自治区生态环境保护规划的要求，编制河谷生态环境保护规划，报同级人民政府批准并公布实施。河谷生态环境保护规划应当与其他各类规划相衔接 。
> 河谷生态环境保护规划一经批准，不得擅自修改；确需修改的，应当报原审批机关批准。

[第 9 条 · 已批准的河谷生态环境保护规划修改 · 查看 Lean 形式化](伊犁河谷生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准的河谷生态环境保护规划修改。规划一经批准，不得擅自修改，确需修改的应报原审批机关批准。 -/
def Article9RevisionAllowed (genuineNeed approvedByOriginalAuthority : Bool) : Prop :=
  genuineNeed = true ∧ approvedByOriginalAuthority = true

theorem article9_revision_requires_original_approval (genuineNeed : Bool) :
    ¬ Article9RevisionAllowed genuineNeed false := by
  intro h
  cases h.2

example : Article9RevisionAllowed true true := by unfold Article9RevisionAllowed; decide
example : ¬ Article9RevisionAllowed true false := by unfold Article9RevisionAllowed; decide
example : ¬ Article9RevisionAllowed false true := by unfold Article9RevisionAllowed; decide
```

</details>

> 第十七条　禁止向伊犁河源头、干流、主要支流、水库、湖泊和其他需要特别保护的区域违法排污、倾倒有毒有害物质、丢弃畜禽动物尸体等生产生活废弃物。

[第 17 条 · 全文 · 查看 Lean 形式化](伊犁河谷生态环境保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。禁止向所列伊犁河及保护地违法排污或倾倒丢弃法定废弃物。 -/
def riverValleyPollutionBan17 (listedSensitiveWaterOrArea unlawfulDischarge dumpsHarmfulMaterial discardsCoveredWaste : Bool) : Bool := listedSensitiveWaterOrArea && (unlawfulDischarge || dumpsHarmfulMaterial || discardsCoveredWaste)
theorem riverValleyPollutionBan17Positive : riverValleyPollutionBan17 true false false true = true := rfl
example : riverValleyPollutionBan17 true false false true = true := rfl
example : riverValleyPollutionBan17 false false false true = false := rfl
```

</details>

> 第二十二条　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当加强森林、草原、湿地资源监测、有害生物灾害的预测预报及治理防控，防止疫情发生和蔓延

[第 22 条 · 机关义务 · 查看 Lean 形式化](伊犁河谷生态环境保护条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关义务。相关政府须监测森林草原湿地并开展灾害预测预报及行政防控。 -/
def valleyMonitoringDuties22 (valleyCountyGovernment fourthDivision forestGrassWetlandMonitoring forecasting publicPreventionManagement : Bool) : Bool := (valleyCountyGovernment || fourthDivision) && forestGrassWetlandMonitoring && forecasting && publicPreventionManagement
theorem valleyMonitoringDuties22Positive : valleyMonitoringDuties22 false true true true true = true := rfl
example : valleyMonitoringDuties22 false true true true true = true := rfl
example : valleyMonitoringDuties22 false true false true true = false := rfl
```

</details>

> 第二十四条　自治州、河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当加强河谷区域生物系统多样性、物种多样性、遗传多样性的保护，对生物多样性受到威胁的物种应当采取拯救措施，保护或者恢复其生存环境。

[第 24 条 · 行政保护义务 · 查看 Lean 形式化](伊犁河谷生态环境保护条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政保护义务。州及河谷县市、兵团四师保护多样性并对受威胁物种保护修复栖息环境。 -/
def threatenedValleyHabitat24 (prefecture valleyCounty fourthDivision threatenedBiodiversity habitatConservation habitatRestoration : Bool) : Bool := (prefecture || valleyCounty || fourthDivision) && threatenedBiodiversity && (habitatConservation || habitatRestoration)
theorem threatenedValleyHabitat24Positive : threatenedValleyHabitat24 false false true true false true = true := rfl
example : threatenedValleyHabitat24 false false true true false true = true := rfl
example : threatenedValleyHabitat24 false false false true false true = false := rfl
```

</details>

> 第五十四条　旅游景区（景点）应当公布主管部门核定的最大承载量，制定和实施旅游流量控制方案，接待游客不得超过核定的最大承载量。

[第 54 条 · 旅游景区（景点）承载量管理 · 查看 Lean 形式化](伊犁河谷生态环境保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游景区（景点）承载量管理。景区公布主管部门核定的最大承载量，制定并实施旅游流量控制方案，游客接待量不得超过核定上限。 -/
def Article54Compliant (publishedLimit planDrawnUp planImplemented : Bool)
    (visitors approvedCapacity : Nat) : Prop :=
  publishedLimit = true ∧ planDrawnUp = true ∧ planImplemented = true ∧
  visitors ≤ approvedCapacity

theorem article54_excess_visitors_violate_limit (visitors approvedCapacity : Nat)
    (hExceeds : approvedCapacity < visitors) :
    ¬ Article54Compliant true true true visitors approvedCapacity := by
  intro h
  exact (Nat.not_lt_of_ge h.2.2.2) hExceeds

example : Article54Compliant true true true 100 100 := by unfold Article54Compliant; decide
example : ¬ Article54Compliant true true true 101 100 := by unfold Article54Compliant; decide
example : ¬ Article54Compliant true true false 99 100 := by unfold Article54Compliant; decide
```

</details>

### [库鲁斯台草原生态保护条例](https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3)

索引公布日 2022-12-24，施行日 2022-12-24。

> 第三条　库鲁斯台草原实行生态保护优先，生态保护与综合治理相结合，人口、社会与自然生态相协调，经济发展与资源环境相适应的方针。

[第 3 条 · 全文 · 查看 Lean 形式化](库鲁斯台草原生态保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。生态保护优先，与综合治理结合，协调人口社会自然及经济资源环境。 -/
def grasslandPolicy3 (ecologyFirst comprehensiveGovernance populationSocietyEcology economicResourceAlignment : Bool) : Bool := ecologyFirst && comprehensiveGovernance && populationSocietyEcology && economicResourceAlignment
theorem grasslandPolicy3Positive : grasslandPolicy3 true true true true = true := rfl
example : grasslandPolicy3 true true true true = true := rfl
example : grasslandPolicy3 false true true true = false := rfl
```

</details>

> 第六条　塔城地区林业和草原主管部门会同有关部门编制库鲁斯台草原保护、建设、利用规划，报地区行署批准实施。
> 库鲁斯台草原保护、建设、利用规划应当包括草原保护、建设、利用的长期目标、近期目标和措施，草原功能分区和各项建设的总体部署，各项专业规划等。

[第 6 条 · 第一款 · 查看 Lean 形式化](库鲁斯台草原生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。地区林业和草原主管部门会同有关部门编制规划，报地区行署批准实施。 -/
def planningProcedure (forestryDepartmentPrepared relevantDepartmentsParticipated
    administrationApproved : Bool) : Bool :=
  forestryDepartmentPrepared && relevantDepartmentsParticipated && administrationApproved

theorem planningRequiresApproval (f d a : Bool)
    (compliant : planningProcedure f d a = true) : a = true := by
  cases a <;> simp_all [planningProcedure]

example : planningProcedure true true true = true := by decide
example : planningProcedure true true false = false := by decide
example : planningProcedure true false true = false := by decide
```

</details>

> 第七条　塔城地区行署、库鲁斯台草原所在地的县（市）人民政府应当建立库鲁斯台草原保护的资金投入与保障机制，并列入本级财政预算。

[第 7 条 · 全条 · 查看 Lean 形式化](库鲁斯台草原生态保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。塔城地区行署和草原所在地县（市）政府应当建立保护资金投入与保障机制并列入本级财政预算。 -/
def protectionFundingCompliant (regionalAdministration localCountyOrCityGovernment
    establishedMechanism includedInOwnBudget : Bool) : Bool :=
  !(regionalAdministration || localCountyOrCityGovernment) ||
    (establishedMechanism && includedInOwnBudget)

theorem mechanismAloneInsufficient (r c : Bool) (covered : (r || c) = true) :
    protectionFundingCompliant r c true false = false := by
  simp [protectionFundingCompliant, covered]

example : protectionFundingCompliant false true true true = true := by decide
example : protectionFundingCompliant true false true false = false := by decide
example : protectionFundingCompliant true false false true = false := by decide
```

</details>

> 第十四条　禁止在库鲁斯台草原建立砖瓦窑，从事采砂、采石、采挖野生植物、破坏植被或者凿井、爆破、建坟、筑塘等活动。

[第 14 条 · 法定活动范围 · 查看 Lean 形式化](库鲁斯台草原生态保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定活动范围。在草原内禁止设置砖瓦窑、采砂采石、毁坏植物及其他列明活动。 -/
def grasslandActivityBan14 (onProtectedGrassland createsKiln mining harmsPlants otherSpecifiedWorks : Bool) : Bool := onProtectedGrassland && (createsKiln || mining || harmsPlants || otherSpecifiedWorks)
theorem grasslandActivityBan14Positive : grasslandActivityBan14 true false true false false = true := rfl
example : grasslandActivityBan14 true false true false false = true := rfl
example : grasslandActivityBan14 false true true true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [伊犁哈萨克自治州乡村清洁条例](原文/伊犁哈萨克自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14004.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14020.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [5](伊犁哈萨克自治州乡村清洁条例.lean#L11) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 7 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14038.lean#L11) · [第 9 条 · 政策表述与事项](条文补录14029.lean#L13) · [第 10 条 · 机构身份与应办事项记录](条文补录14026.lean#L10) · [第 11 条 · 职责清单中适用项目的记录](条文补录14016.lean#L12) · [第 12 条 · 职责清单中适用项目的记录](条文补录14016.lean#L29) · [第 13 条 · 列明手段与对应事项核对](条文补录14019.lean#L11) · [第 14 条 · 机构身份与应办事项记录](条文补录14026.lean#L28) · [第 15 条 · 适用语境与履行义务](条文补录14038.lean#L28) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 17 条 · 加强工作](条文补录14003.lean#L12) · [第 18 条 · 机构身份与应办事项记录](条文补录14026.lean#L46) · [第 19 条 · 机构身份与应办事项记录](条文补录14026.lean#L64) · [第 20 条 · 适用语境与履行义务](条文补录14038.lean#L45) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [23](伊犁哈萨克自治州乡村清洁条例.lean#L28) · [第 24 条 · 机构身份与应办事项记录](条文补录14026.lean#L82) · [第 25 条 · 适用语境与履行义务](条文补录14038.lean#L62) · [第 26 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 27 条 · 主语或事项与履行记录](条文补录14014.lean#L12) · [第 28 条 · 制度运行与推行核对](条文补录14022.lean#L11) · [第 29 条 · 机构身份与应办事项记录](条文补录14026.lean#L100) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [33](伊犁哈萨克自治州乡村清洁条例.lean#L53) · [第 34 条 · 直接禁止行为](条文补录14036.lean#L13) · [第 35 条 · 逐项履行和适用性核对](条文补录14025.lean#L12) · [第 36 条 · 正向行为及其限定核对](条文补录14034.lean#L12) · [第 37 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L11) · [第 38 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 39 条 · 赔偿和致损归属核对](条文补录14012.lean#L11) · [第 40 条 · 转引依据与办理记录](条文补录14021.lean#L10) · [第 41 条 · 何时开始施行](条文补录14201.lean#L14) |
| [伊犁哈萨克自治州人民代表大会及其常务委员会立法条例](原文/伊犁哈萨克自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [第 4 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 明示途径核对](条文补录2701.lean#L12) · [第 11 条 · 办理程度核对](条文补录2501.lean#L13) · [第 12 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 13 条 · 分句条件义务](条文补录601.lean#L14) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 16 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 报告报送要求](条文补录2401.lean#L11) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 并列行为核对](条文补录2301.lean#L12) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 24 条 · 分句条件义务](条文补录601.lean#L27) · [第 25 条 · 分句条件义务](条文补录601.lean#L40) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 决定审批主体](条文补录2201.lean#L12) · [第 28 条 · 决定审批主体](条文补录2201.lean#L25) · [第 29 条 · 决定审批主体](条文补录2201.lean#L38) · [第 30 条 · 可选决策程序](条文补录3101.lean#L40) · [第 31 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 33 条 · 条件义务](条文补录401.lean#L15) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 可选行为记录](条文补录9901.lean#L12) · [36](伊犁哈萨克自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 38 条 · 过半数](条文补录101.lean#L26) · [第 39 条 · 报告报送要求](条文补录2401.lean#L24) · [第 40 条 · 派员职责核对](条文补录2801.lean#L13) · [第 41 条 · 过半数](条文补录101.lean#L41) · [第 42 条 · 及时办理](条文补录1201.lean#L13) · [第 43 条 · 义务](行为规范001.lean#L19) · [第 44 条 · 报告报送要求](条文补录2401.lean#L37) · [第 45 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 46 条 · 日数余量](条文补录001.lean#L14) · [第 47 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 48 条 · 分句条件义务](条文补录601.lean#L53) · [第 49 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 50 条 · 何时开始施行](条文补录14201.lean#L28) |
| [伊犁哈萨克自治州人民代表大会议事规则](原文/伊犁哈萨克自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [3](伊犁哈萨克自治州人民代表大会议事规则.lean#L11) · [第 4 条 · 决定审批主体](条文补录2201.lean#L51) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 比例下限](条文补录101.lean#L57) · [第 7 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 11 条 · 组织职责核对](条文补录2801.lean#L26) · [第 12 条 · 过半数](条文补录101.lean#L70) · [13](伊犁哈萨克自治州人民代表大会议事规则.lean#L27) · [第 14 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 15 条 · 决定审批主体](条文补录2201.lean#L64) · [第 16 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 19 条 · 条件许可行为](条文补录901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 21 条 · 决定审批主体](条文补录2201.lean#L77) · [22](伊犁哈萨克自治州人民代表大会议事规则.lean#L57) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 24 条 · 附件内容核对](条文补录3001.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 27 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 31 条 · 并列行为核对](条文补录2301.lean#L26) · [32](伊犁哈萨克自治州人民代表大会议事规则.lean#L71) · [第 33 条 · 制定编制主体](条文补录2201.lean#L90) · [第 34 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 36 条 · 义务接收对象核对](条文补录2901.lean#L12) · [37](伊犁哈萨克自治州人民代表大会议事规则.lean#L98) · [第 38 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 40 条 · 数量下限](条文补录101.lean#L83) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 42 条 · 决定审批主体](条文补录2201.lean#L103) · [第 43 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 44 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 45 条 · 登记备案要求](条文补录2401.lean#L50) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 47 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [48](伊犁哈萨克自治州人民代表大会议事规则.lean#L113) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 50 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 51 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 52 条 · 条件义务](条文补录401.lean#L54) · [第 53 条 · 可选行为记录](条文补录9901.lean#L31) · [第 54 条 · 主体许可行为](条文补录901.lean#L38) · [第 55 条 · 条件义务](条文补录401.lean#L67) · [第 56 条 · 义务](行为规范001.lean#L12) · [第 57 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 58 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 59 条 · 可选行为记录](条文补录9901.lean#L50) · [第 60 条 · 过半数](条文补录101.lean#L95) · [第 61 条 · 主体权利行使](条文补录901.lean#L51) · [第 62 条 · 何时开始施行](条文补录14201.lean#L42) |
| [伊犁哈萨克自治州伊犁马保护与利用条例](原文/伊犁哈萨克自治州伊犁马保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c) | 27 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [2](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L54) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [4](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L64) · [5](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L11) · [第 6 条 · 分工和事项分别核对](条文补录15001.lean#L10) · [第 7 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 8 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [9](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L74) · [第 10 条 · 制定文件](条文补录14023.lean#L12) · [第 11 条 · 适用语境与履行义务](条文补录14038.lean#L79) · [12](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L84) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 14 条 · 适用语境与履行义务](条文补录14038.lean#L96) · [第 15 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 16 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 17 条 · 适用语境与履行义务](条文补录14038.lean#L113) · [第 18 条 · 两项措施逐项核对](条文补录14028.lean#L12) · [第 19 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [第 20 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L41) · [第 21 条 · 适用语境与履行义务](条文补录14038.lean#L130) · [22](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L26) · [第 23 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [第 24 条 · 处分对象及认定核对](条文补录14012.lean#L29) · [第 25 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [26](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L95) · [27](伊犁哈萨克自治州伊犁马保护与利用条例.lean#L105) |
| [伊犁哈萨克自治州全域旅游促进条例](原文/伊犁哈萨克自治州全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b) | 63 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 完整前件与适用依据分支](条文补录14011.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 5 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 6 条 · 适用语境与履行义务](条文补录14038.lean#L147) · [第 7 条 · 同一义务下的连续要求记录](条文补录14001.lean#L79) · [第 8 条 · 机构身份与应办事项记录](条文补录14026.lean#L118) · [第 9 条 · 机构身份与应办事项记录](条文补录14026.lean#L136) · [第 10 条 · 机构身份与职责记录](条文补录14026.lean#L154) · [11](伊犁哈萨克自治州全域旅游促进条例.lean#L53) · [第 12 条 · 同一义务下的连续要求记录](条文补录14001.lean#L96) · [第 13 条 · 表彰适用对象核对](条文补录14009.lean#L12) · [第 14 条 · 同一义务下的连续要求记录](条文补录14001.lean#L113) · [第 15 条 · 指定主体实际经办的核对](条文补录14024.lean#L10) · [第 16 条 · 适用语境与履行义务](条文补录14038.lean#L164) · [17](伊犁哈萨克自治州全域旅游促进条例.lean#L11) · [第 18 条 · 同一义务下的连续要求记录](条文补录14001.lean#L130) · [第 19 条 · 适用语境与履行义务](条文补录14038.lean#L181) · [第 20 条 · 适用语境与履行义务](条文补录14038.lean#L198) · [第 21 条 · 机构身份与应办事项记录](条文补录14026.lean#L172) · [第 22 条 · 机构身份与应办事项记录](条文补录14026.lean#L190) · [第 23 条 · 指定主体实际经办的核对](条文补录14024.lean#L27) · [第 24 条 · 工作措施与目标分列核对](条文补录14028.lean#L31) · [第 25 条 · 机构身份与应办事项记录](条文补录14026.lean#L208) · [第 26 条 · 同一义务下的连续要求记录](条文补录14001.lean#L147) · [第 27 条 · 适用语境与履行义务](条文补录14038.lean#L215) · [第 28 条 · 适用语境与履行义务](条文补录14038.lean#L232) · [第 29 条 · 同一义务下的连续要求记录](条文补录14001.lean#L164) · [第 30 条 · 适用语境与履行义务](条文补录14038.lean#L249) · [第 31 条 · 同句分段核对义务与义务](条文补录14027.lean#L12) · [第 32 条 · 同一义务下的连续要求记录](条文补录14001.lean#L181) · [第 33 条 · 机构身份与应办事项记录](条文补录14026.lean#L226) · [第 34 条 · 同一义务下的连续要求记录](条文补录14001.lean#L198) · [第 35 条 · 适用语境与履行义务](条文补录14038.lean#L266) · [第 36 条 · 适用语境与履行义务](条文补录14038.lean#L283) · [第 37 条 · 适用语境与履行义务](条文补录14038.lean#L300) · [第 38 条 · 适用语境与履行义务](条文补录14038.lean#L317) · [第 39 条 · 适用语境与履行义务](条文补录14038.lean#L334) · [40](伊犁哈萨克自治州全域旅游促进条例.lean#L63) · [41](伊犁哈萨克自治州全域旅游促进条例.lean#L73) · [第 42 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 43 条 · 同一义务下的连续要求记录](条文补录14001.lean#L215) · [第 44 条 · 同一义务下的连续要求记录](条文补录14001.lean#L232) · [第 45 条 · 机构身份与应办事项记录](条文补录14026.lean#L244) · [第 46 条 · 单项政策用词核对](条文补录14030.lean#L10) · [第 47 条 · 两项措施逐项核对](条文补录14028.lean#L50) · [第 48 条 · 同一义务下的连续要求记录](条文补录14001.lean#L249) · [49](伊犁哈萨克自治州全域旅游促进条例.lean#L26) · [第 50 条 · 机构身份与应办事项记录](条文补录14026.lean#L262) · [第 51 条 · 指定主体实际经办的核对](条文补录14024.lean#L44) · [第 52 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 54 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 55 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 57 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 58 条 · 适用语境与履行义务](条文补录14038.lean#L351) · [第 59 条 · 同一义务下的连续要求记录](条文补录14802.lean#L11) · [第 60 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 61 条 · 处分对象及认定核对](条文补录14012.lean#L47) · [第 62 条 · 处罚条件及认定核对](条文补录14012.lean#L65) · [第 63 条 · 何时开始施行](条文补录14201.lean#L59) |
| [伊犁哈萨克自治州各民族交往交流交融促进条例](原文/伊犁哈萨克自治州各民族交往交流交融促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e) | 19 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14037.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录14014.lean#L30) · [第 4 条 · 机构身份与职责记录](条文补录14026.lean#L280) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 6 条 · 单项政策用词核对](条文补录14030.lean#L29) · [7](伊犁哈萨克自治州各民族交往交流交融促进条例.lean#L11) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L29) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 10 条 · 机构身份与应办事项记录](条文补录14026.lean#L298) · [11](伊犁哈萨克自治州各民族交往交流交融促进条例.lean#L34) · [第 12 条 · 机构身份与应办事项记录](条文补录14026.lean#L316) · [第 13 条 · 机构身份与应办事项记录](条文补录14026.lean#L334) · [第 14 条 · 机构身份与应办事项记录](条文补录14026.lean#L352) · [第 15 条 · 机构身份与应办事项记录](条文补录14026.lean#L370) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 17 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L57) · [第 18 条 · 处分对象及认定核对](条文补录14012.lean#L83) · [第 19 条 · 何时开始施行](条文补录14201.lean#L73) |
| [伊犁哈萨克自治州新疆黑蜂遗传资源保护条例](原文/伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6) | 31 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [4](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L54) · [5](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L64) · [6](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L11) · [7](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L74) · [第 8 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [9](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L85) · [第 10 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 12 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [14](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L95) · [第 15 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 18 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 24 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 25 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [26](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L26) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 29 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [30](伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.lean#L105) · [第 31 条 · 何时开始施行](条文补录18101.lean#L14) |
| [伊犁哈萨克自治州民宿管理与促进条例](原文/伊犁哈萨克自治州民宿管理与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L65) · [第 2 条 · 直接适用与事项核对](条文补录14004.lean#L25) · [3](伊犁哈萨克自治州民宿管理与促进条例.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14038.lean#L368) · [第 5 条 · 指定主体实际经办的核对](条文补录14024.lean#L61) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 两项措施逐项核对](条文补录14028.lean#L69) · [第 8 条 · 同句分段核对禁止与义务](条文补录14027.lean#L30) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 10 条 · 条件与行为同案核对](条文补录14804.lean#L11) · [第 11 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 12 条 · 限定方式与履行义务](条文补录14038.lean#L385) · [第 13 条 · 同句分段核对义务与禁止](条文补录14027.lean#L48) · [第 14 条 · 机构身份与应办事项记录](条文补录14026.lean#L388) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 16 条 · 机构身份与应办事项记录](条文补录14026.lean#L406) · [第 17 条 · 工作措施与目标分列核对](条文补录14028.lean#L88) · [18](伊犁哈萨克自治州民宿管理与促进条例.lean#L33) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 20 条 · 机构身份与应办事项记录](条文补录14026.lean#L424) · [第 21 条 · 机构身份与应办事项记录](条文补录14026.lean#L442) · [第 22 条 · 工作措施与目标分列核对](条文补录14028.lean#L107) · [第 23 条 · 指定主体实际经办的核对](条文补录14024.lean#L78) · [第 24 条 · 处分对象及认定核对](条文补录14012.lean#L101) · [第 25 条 · 转引依据与办理记录](条文补录14021.lean#L26) · [26](施行日期.lean#L1) |
| [伊犁哈萨克自治州渔业资源保护条例](原文/伊犁哈萨克自治州渔业资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba) | 38 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [3](伊犁哈萨克自治州渔业资源保护条例.lean#L67) · [第 4 条 · 指定主体实际经办的核对](条文补录14024.lean#L95) · [第 5 条 · 机构身份与职责记录](条文补录14805.lean#L10) · [第 6 条 · 并列主体义务核对](条文补录14033.lean#L11) · [第 7 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [8](伊犁哈萨克自治州渔业资源保护条例.lean#L11) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 10 条 · 同句分段核对义务与义务](条文补录14027.lean#L66) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 12 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L66) · [第 13 条 · 明示办理主体与职责范围](条文补录27201.lean#L51) · [第 14 条 · 适用语境与履行义务](条文补录14038.lean#L402) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 16 条 · 并列主体的行为义务](条文补录14032.lean#L11) · [第 17 条 · 完整前件与禁止分支](条文补录14011.lean#L28) · [第 18 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [20](伊犁哈萨克自治州渔业资源保护条例.lean#L77) · [第 21 条 · 工作措施与目标分列核对](条文补录14028.lean#L126) · [第 22 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 23 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [24](伊犁哈萨克自治州渔业资源保护条例.lean#L87) · [25](伊犁哈萨克自治州渔业资源保护条例.lean#L29) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 27 条 · 适用语境与履行义务](条文补录14038.lean#L419) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 29 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 30 条 · 责令事项及前提核对](条文补录14012.lean#L119) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 32 条 · 处罚条件及认定核对](条文补录14012.lean#L137) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 34 条 · 处理依据转引核对](条文补录14012.lean#L155) · [第 35 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 36 条 · 处分对象及认定核对](条文补录14012.lean#L173) · [第 37 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 38 条 · 何时开始施行](条文补录27401.lean#L14) |
| [伊犁哈萨克自治州绿化管理条例](原文/伊犁哈萨克自治州绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14037.lean#L26) · [第 3 条 · 原则的逐项及关联记录](条文补录14031.lean#L12) · [第 4 条 · 机构身份与职责记录](条文补录14026.lean#L460) · [第 5 条 · 指定主体实际经办的核对](条文补录14024.lean#L112) · [第 6 条 · 机构身份与应办事项记录](条文补录14026.lean#L478) · [第 7 条 · 机构身份与应办事项记录](条文补录14026.lean#L496) · [第 8 条 · 机构身份与应办事项记录](条文补录14026.lean#L514) · [第 9 条 · 适用语境与履行义务](条文补录14038.lean#L436) · [第 10 条 · 指定主体共同办理的核对](条文补录14024.lean#L129) · [第 11 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 12 条 · 机构身份与应办事项记录](条文补录14026.lean#L532) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 14 条 · 禁令和义务分句分别核对](条文补录14039.lean#L12) · [第 15 条 · 适用语境与履行义务](条文补录14038.lean#L453) · [16](伊犁哈萨克自治州绿化管理条例.lean#L11) · [第 17 条 · 完整前件与应办分支](条文补录14011.lean#L45) · [第 18 条 · 完整前件与指定办理分支](条文补录14011.lean#L62) · [第 19 条 · 对字限定与同案行为核对](条文补录14008.lean#L11) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 22 条 · 机构身份与应办事项记录](条文补录14026.lean#L550) · [第 23 条 · 同句分段核对禁止与义务](条文补录14027.lean#L84) · [第 24 条 · 指定主体实际经办的核对](条文补录14024.lean#L146) · [25](伊犁哈萨克自治州绿化管理条例.lean#L77) · [26](伊犁哈萨克自治州绿化管理条例.lean#L39) · [第 27 条 · 同句分段核对义务与义务](条文补录14027.lean#L102) · [第 28 条 · 完整前件与应办分支](条文补录14011.lean#L79) · [第 29 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 30 条 · 机构身份与应办事项记录](条文补录14026.lean#L568) · [第 31 条 · 完整前件与应办分支](条文补录14011.lean#L96) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 33 条 · 处分对象及认定核对](条文补录14012.lean#L191) · [第 34 条 · 责令事项及前提核对](条文补录14012.lean#L209) · [第 35 条 · 刑事责任分支](条文补录14035.lean#L13) · [第 36 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 37 条 · 何时开始施行](条文补录14201.lean#L87) |
| [伊犁哈萨克自治州野生果林资源保护条例](原文/伊犁哈萨克自治州野生果林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341) | 24 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 3 条 · 直接适用与事项核对](条文补录14803.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14038.lean#L470) · [第 5 条 · 机构身份与应办事项记录](条文补录14026.lean#L586) · [第 6 条 · 指定主体实际经办的核对](条文补录14024.lean#L163) · [第 7 条 · 机构身份与应办事项记录](条文补录14026.lean#L604) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 9 条 · 适用语境与履行义务](条文补录14038.lean#L487) · [第 10 条 · 同一义务下的连续要求记录](条文补录14001.lean#L266) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [12](伊犁哈萨克自治州野生果林资源保护条例.lean#L11) · [第 13 条 · 指定主体共同办理的核对](条文补录14024.lean#L180) · [14](伊犁哈萨克自治州野生果林资源保护条例.lean#L38) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L63) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 17 条 · 指定主体共同办理的核对](条文补录14024.lean#L197) · [第 18 条 · 政策表述与事项](条文补录14029.lean#L27) · [第 19 条 · 适用语境与选择办理](条文补录14038.lean#L504) · [第 20 条 · 工作措施与目标分列核对](条文补录14028.lean#L145) · [第 21 条 · 并列主体义务核对](条文补录14033.lean#L25) · [第 22 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 23 条 · 处分对象及认定核对](条文补录14012.lean#L227) · [第 24 条 · 何时开始施行](条文补录14201.lean#L101) |
| [伊犁哈萨克自治州饮用水水源保护条例](原文/伊犁哈萨克自治州饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14037.lean#L41) · [第 3 条 · 指定主体实际经办的核对](条文补录14024.lean#L214) · [4](伊犁哈萨克自治州饮用水水源保护条例.lean#L11) · [第 5 条 · 机构身份与职责记录](条文补录14026.lean#L622) · [第 6 条 · 指定主体实际经办的核对](条文补录14024.lean#L231) · [第 7 条 · 同一义务下的连续要求记录](条文补录14001.lean#L283) · [第 8 条 · 适用语境与禁止行为](条文补录14038.lean#L521) · [第 9 条 · 明示承办与办理环节](条文补录14005.lean#L10) · [第 10 条 · 单项禁止记录核对](条文补录14006.lean#L12) · [第 11 条 · 适用语境与履行义务](条文补录14038.lean#L538) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 13 条 · 完整前件与应办分支](条文补录14011.lean#L113) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14038.lean#L555) · [第 16 条 · 正向行为及其限定核对](条文补录14034.lean#L28) · [第 17 条 · 制度建立和完善分项核对](条文补录14022.lean#L26) · [18](伊犁哈萨克自治州饮用水水源保护条例.lean#L31) · [第 19 条 · 机构身份与应办事项记录](条文补录14026.lean#L640) · [第 20 条 · 责令事项及前提核对](条文补录14012.lean#L245) · [第 21 条 · 处分对象及认定核对](条文补录14012.lean#L263) · [第 22 条 · 转引依据与办理记录](条文补录14021.lean#L42) · [第 23 条 · 本法规术语与完整定义的双向比对](条文补录14020.lean#L30) · [第 24 条 · 何时开始施行](条文补录14201.lean#L115) |
| [伊犁河谷生态环境保护条例](原文/伊犁河谷生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L119) · [第 2 条 · 直接适用与事项核对](条文补录14004.lean#L39) · [第 3 条 · 适用语境与履行义务](条文补录14038.lean#L572) · [第 4 条 · 机构身份与应办事项记录](条文补录14026.lean#L658) · [第 5 条 · 指定主体实际经办的核对](条文补录14024.lean#L248) · [第 6 条 · 适用语境与履行义务](条文补录14038.lean#L589) · [第 7 条 · 工作措施与目标分列核对](条文补录14028.lean#L164) · [第 8 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [9](伊犁河谷生态环境保护条例.lean#L11) · [第 10 条 · 同一义务下的连续要求记录](条文补录14001.lean#L300) · [第 11 条 · 同一义务下的连续要求记录](条文补录14001.lean#L317) · [第 12 条 · 正向行为及其限定核对](条文补录14034.lean#L44) · [第 13 条 · 同一义务下的连续要求记录](条文补录14001.lean#L334) · [第 14 条 · 机构身份与应办事项记录](条文补录14026.lean#L676) · [第 15 条 · 制度运行与推行核对](条文补录14022.lean#L41) · [第 16 条 · 适用语境与履行义务](条文补录14038.lean#L606) · [17](伊犁河谷生态环境保护条例.lean#L60) · [第 18 条 · 机构身份与应办事项记录](条文补录14026.lean#L694) · [第 19 条 · 同一记录办理事项核对](条文补录14002.lean#L11) · [第 20 条 · 所据情况和办理记录](条文补录14007.lean#L12) · [第 21 条 · 同句分段核对义务与义务](条文补录14027.lean#L120) · [22](伊犁河谷生态环境保护条例.lean#L70) · [第 23 条 · 同句分段核对义务与禁止](条文补录14027.lean#L138) · [24](伊犁河谷生态环境保护条例.lean#L80) · [第 25 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L9) · [第 26 条 · 义务和禁令分句分别核对](条文补录14039.lean#L28) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 28 条 · 适用语境与履行义务](条文补录14038.lean#L623) · [第 29 条 · 同一义务下的连续要求记录](条文补录14001.lean#L351) · [第 30 条 · 机构身份与应办事项记录](条文补录14026.lean#L712) · [第 31 条 · 指定主体实际经办的核对](条文补录14024.lean#L265) · [第 32 条 · 适用语境与履行义务](条文补录14038.lean#L640) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 34 条 · 适用语境与履行义务](条文补录14038.lean#L657) · [第 35 条 · 适用语境与履行义务](条文补录14038.lean#L674) · [第 36 条 · 机构身份与应办事项记录](条文补录14026.lean#L730) · [第 37 条 · 机构身份与应办事项记录](条文补录14026.lean#L748) · [第 38 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 39 条 · 同一义务下的连续要求记录](条文补录14001.lean#L368) · [第 40 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 41 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 43 条 · 主语或事项与履行记录](条文补录14014.lean#L49) · [第 44 条 · 适用语境与履行义务](条文补录14038.lean#L691) · [第 45 条 · 同一义务下的连续要求记录](条文补录14001.lean#L385) · [第 46 条 · 单项禁止记录核对](条文补录14006.lean#L32) · [第 47 条 · 义务中的两项关联记录](条文补录14018.lean#L12) · [第 48 条 · 同句分段核对义务与义务](条文补录14027.lean#L156) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 50 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 51 条 · 适用语境与履行义务](条文补录14038.lean#L708) · [第 52 条 · 机构身份与职责记录](条文补录14026.lean#L766) · [第 53 条 · 同句分段核对义务与义务](条文补录14027.lean#L174) · [54](伊犁河谷生态环境保护条例.lean#L30) · [第 55 条 · 处理依据转引核对](条文补录14012.lean#L281) · [第 56 条 · 处分对象与直接责任核对](条文补录14013.lean#L11) · [第 57 条 · 转引依据与办理记录](条文补录14021.lean#L58) · [第 58 条 · 何时开始施行](条文补录14201.lean#L129) |
| [库鲁斯台草原生态保护条例](原文/库鲁斯台草原生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L137) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [3](库鲁斯台草原生态保护条例.lean#L57) · [第 4 条 · 机构身份与应办事项记录](条文补录14026.lean#L784) · [第 5 条 · 指定主体实际经办的核对](条文补录14024.lean#L282) · [6](库鲁斯台草原生态保护条例.lean#L11) · [7](库鲁斯台草原生态保护条例.lean#L29) · [第 8 条 · 两项措施逐项核对](条文补录14028.lean#L183) · [第 9 条 · 并列主体的禁止行为](条文补录14032.lean#L26) · [第 10 条 · 机构身份与应办事项记录](条文补录14026.lean#L802) · [第 11 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 12 条 · 机构身份与应办事项记录](条文补录14026.lean#L820) · [第 13 条 · 明列事项的承办核对](条文补录14017.lean#L12) · [14](库鲁斯台草原生态保护条例.lean#L67) · [第 15 条 · 按起止月日核对年度区间](条文补录31101.lean#L8) · [第 16 条 · 两处明示条件及对应事项核对](条文补录14010.lean#L12) · [第 17 条 · 机构身份与应办事项记录](条文补录14026.lean#L838) · [第 18 条 · 机构身份与应办事项记录](条文补录14026.lean#L856) · [第 19 条 · 义务和禁令分句分别核对](条文补录14039.lean#L44) · [第 20 条 · 指定主体实际经办的核对](条文补录14024.lean#L299) · [第 21 条 · 处分对象及认定核对](条文补录14012.lean#L299) · [第 22 条 · 转引依据与办理记录](条文补录14021.lean#L74) · [第 23 条 · 何时开始施行](条文补录14201.lean#L143) |
| [吉木乃县萨吾尔山冰川水资源保护区域管理条例](原文/吉木乃县萨吾尔山冰川水资源保护区域管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1d81e5201558) | 待核 | [原文第 45 行](原文/吉木乃县萨吾尔山冰川水资源保护区域管理条例.md?plain=1#L45) · [节选 · 适用范围](条文节选.lean#L8) |
| [塔城市河流生态保护条例](原文/塔城市河流生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860c7f0b3c4c99) | 待核 | [原文第 108 行](原文/塔城市河流生态保护条例.md?plain=1#L108) · [节选 · 自公布之日起算](条文节选.lean#L28) |
