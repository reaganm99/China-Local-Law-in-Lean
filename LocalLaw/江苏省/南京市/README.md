# 南京市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 93 件**　共归档 93 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 4,406 / 4,406 个可计条号，其中 4,316 条涉及具体规则，另有 90 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [南京历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f)

索引公布日 2026-04-10，施行日 2026-07-01。

> 第十二条　南京历史文化名城的范围涵盖本市行政区域，整体保护体现南京特色的长江、秦淮河、玄武湖、宁镇山脉等名城山水环境，六朝、南唐、明代、民国等历代都城格局，“襟江带湖”、“龙盘虎踞”的历史城区城址环境，中华路、御道街、中山北路—中山路—中山东路等历史轴线。

[第 12 条 · 全文 · 查看 Lean 形式化](南京历史文化名城保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。南京范围涵盖本市行政区域，对代表性山水、都城格局、历史城址和轴线作整体保护。 -/
def historicCityProtection12 (inCity landscape historicCapitalLayout citySite historicAxis : Bool) : Bool := inCity && (landscape || historicCapitalLayout || citySite || historicAxis)
theorem historicCityProtection12Positive : historicCityProtection12 true false false false true = true := rfl
example : historicCityProtection12 true false false false true = true := rfl
example : historicCityProtection12 false false false false true = false := rfl
```

</details>

> 第二十三条　依法批准的保护规划，不得擅自修改；确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。修改后的保护规划，应当按照原审批程序报送审批。

[第 23 条 · 依法批准的保护规划确需修改 · 查看 Lean 形式化](南京历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法批准的保护规划确需修改。原审批机关须同意组织编制机关的专题报告，方可编制修改方案。修改后的规划须按原程序报批。 -/
def amendmentComplies (reportSubmitted originalAuthorityAgrees usesOriginalProcedure : Bool) : Bool :=
  reportSubmitted && originalAuthorityAgrees && usesOriginalProcedure

theorem differentProcedurePreventsCompliance (reportSubmitted originalAuthorityAgrees : Bool) :
    amendmentComplies reportSubmitted originalAuthorityAgrees false = false := by
  cases reportSubmitted <;> cases originalAuthorityAgrees <;> decide

example : amendmentComplies true true true = true := by decide
example : amendmentComplies true false true = false := by decide
```

</details>

> 第四十五条　活化利用历史建筑，在保持原有外观风貌、典型构件的基础上，符合相关保护规划、历史文化名城传承利用正负面清单以及结构、防火安全保障方案等要求，不改变不动产登记用途的，可以进行内部装修或者变更使用功能。

[第 45 条 · 历史建筑活化利用中的内部装修或使用功能变更 · 查看 Lean 形式化](南京历史文化名城保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑活化利用中的内部装修或使用功能变更。保持外观风貌和典型构件，符合保护规划、正负面清单及结构和防火安全保障方案等要求，并保持登记用途。 -/
def adaptiveReuseEligible (preservesAppearance preservesComponents meetsPlan meetsList
    meetsSafetyAndOtherRequirements preservesRegisteredUse : Bool) : Bool :=
  preservesAppearance && preservesComponents && meetsPlan && meetsList &&
    meetsSafetyAndOtherRequirements && preservesRegisteredUse

theorem registrationUseChangePreventsEligibility :
    adaptiveReuseEligible true true true true true false = false := by decide

example : adaptiveReuseEligible true true true true true true = true := by decide
example : adaptiveReuseEligible true false true true true true = false := by decide
```

</details>

### [南京城墙保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e)

索引公布日 2015-01-23。

> 第十七条　城墙保护应当设立保护标志，载明城墙的名称、修筑年代、保护级别、保护范围、建设控制地带等。
> 城墙遗址应当设置永久性标志，城墙遗迹的土芯夯土层应当保持稳固。

[第 17 条 · 城墙保护标志及遗存维护 · 查看 Lean 形式化](南京城墙保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城墙保护标志及遗存维护。保护标志需载明所列五项信息，城墙遗址须另满足永久性标志要求，城墙遗迹的土芯夯土层须稳固。 -/
def wallMarkingMeetsListedRequirements
    (hasName hasEra hasProtectionLevel hasProtectionArea hasControlZone
      isSite permanentMarker isRemains stableRammedEarth : Bool) : Bool :=
  hasName && hasEra && hasProtectionLevel && hasProtectionArea && hasControlZone &&
    (!isSite || permanentMarker) && (!isRemains || stableRammedEarth)

theorem siteAndRemainsRequireBothSafeguards
    (hasName hasEra hasProtectionLevel hasProtectionArea hasControlZone
      permanentMarker stableRammedEarth : Bool)
    (h : wallMarkingMeetsListedRequirements hasName hasEra hasProtectionLevel
      hasProtectionArea hasControlZone true permanentMarker true stableRammedEarth = true) :
    permanentMarker = true ∧ stableRammedEarth = true := by
  simp [wallMarkingMeetsListedRequirements, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : wallMarkingMeetsListedRequirements true true true true true true true true true = true := by decide
example : wallMarkingMeetsListedRequirements true true true true true true false true true = false := by decide
example : wallMarkingMeetsListedRequirements true true true true true false false true false = false := by decide
```

</details>

> 第三十一条　城墙修缮应当最大限度使用原材料、原工艺，保留历史信息，保持原有位置和形制。城墙修复部分应当与原城墙风格相协调，并可识别。
> 城墙保护管理机构应当对城墙修复部分制作记录档案，设置永久性年代标志。

[第 31 条 · 城墙修复部分的风格、可识别性与留档标志 · 查看 Lean 形式化](南京城墙保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城墙修复部分的风格、可识别性与留档标志。修复部分须协调且可识别，城墙保护管理机构须制作修复记录档案并设置永久性年代标志。 -/
def restoredPartMeetsRequirements
    (harmonizes identifiable hasArchive hasPermanentDateMarker : Bool) : Bool :=
  harmonizes && identifiable && hasArchive && hasPermanentDateMarker

theorem restorationRequiresIdentificationAndRecords
    (harmonizes identifiable hasArchive hasPermanentDateMarker : Bool)
    (h : restoredPartMeetsRequirements harmonizes identifiable hasArchive hasPermanentDateMarker = true) :
    identifiable = true ∧ hasArchive = true ∧ hasPermanentDateMarker = true := by
  simp [restoredPartMeetsRequirements, Bool.and_eq_true] at h
  exact ⟨h.1.1.2, h.1.2, h.2⟩

example : restoredPartMeetsRequirements true true true true = true := by decide
example : restoredPartMeetsRequirements true true true false = false := by decide
example : restoredPartMeetsRequirements true false true true = false := by decide
```

</details>

### [南京市中小学幼儿园用地保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781)

索引公布日 2018-08-13，施行日 2018-09-01。

> 第十条　中小学、幼儿园规划用地不得擅自变更。因公共利益确需变更的，市规划行政主管部门应当征求市教育行政主管部门的意见，报市人民政府批准。

[第 10 条 · 规划用地变更 · 查看 Lean 形式化](南京市中小学幼儿园用地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划用地变更。因公共利益确需变更时，市规划行政主管部门应征求市教育行政主管部门意见并报市人民政府批准。 -/
def landChangeConditionsMet (publicInterestNecessity educationConsulted cityApproved : Bool) : Bool :=
  publicInterestNecessity && educationConsulted && cityApproved

theorem missingEducationConsultationFails (approved : Bool) :
    landChangeConditionsMet true false approved = false := by
  cases approved <;> decide

example : landChangeConditionsMet true true true = true := by decide
example : landChangeConditionsMet true true false = false := by decide
```

</details>

> 第十四条　配套建设的中小学、幼儿园应当和开发建设首期项目同步规划、同步建设、同步交付使用。

[第 14 条 · 开发建设首期配套学校和幼儿园 · 查看 Lean 形式化](南京市中小学幼儿园用地保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发建设首期配套学校和幼儿园。配套学校和幼儿园需与开发建设首期项目同步规划、建设和交付使用。 -/
def synchronizedWithFirstPhase (planning construction delivery : Bool) : Bool :=
  planning && construction && delivery

theorem lateDeliveryFailsSynchronization (planning construction : Bool) :
    synchronizedWithFirstPhase planning construction false = false := by
  cases planning <;> cases construction <;> decide

example : synchronizedWithFirstPhase true true true = true := by decide
example : synchronizedWithFirstPhase false true true = false := by decide
```

</details>

### [南京市中山陵园风景区保护和管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff)

索引公布日 2010-11-19。

> 第二条　中山陵园风景区（以下简称风景区）是国家重点风景名胜区钟山风景名胜区的主体部分，是民主革命先行者孙中山先生的陵寝及世界文化遗产明孝陵所在地，拥有独特的历史文化、自然景观和生态资源。其范围包括:中山门、宁杭公路、孝陵卫至马群以北；环陵路至岔路口以西；岔路口、王家湾、蒋王庙、太平门沿城墙至中山门以东围合的区域。
> 风景区分核心景区和核心景区外围地带，其范围按照依法批准的钟山风景名胜区中山陵园风景区详细规划确定的界线划定，并向社会公告。

[第 2 条 · 分区界线依据依法批准的详细规划划定，且向社会公告。 · 查看 Lean 形式化](南京市中山陵园风景区保护和管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分区界线依据依法批准的详细规划划定，且向社会公告。。分区界线依据依法批准的详细规划划定，且向社会公告。 -/
def scenicDivision (planApproved followsPlan announced : Bool) : Bool := planApproved && followsPlan && announced
theorem scenicDivision_criteria (planApproved followsPlan announced : Bool) : scenicDivision planApproved followsPlan announced = (planApproved && followsPlan && announced) := rfl
example : scenicDivision true true true = true := by decide
example : scenicDivision true true false = false := by decide
```

</details>

> 第七条　编制风景区详细规划和制定各景区设计必须遵循以下原则:
> （一）坚持科学规划和统一管理，符合有关保护、利用和管理风景名胜资源的法律、法规的规定；
> （二）符合城市总体规划和钟山风景名胜区总体规划；
> （三）保持自然景观和人文景观的原有风貌，维护风景区的生态平衡，各项建设项目应当与风景区环境相协调。

[第 7 条 · 风景区详细规划和各景区设计 · 查看 Lean 形式化](南京市中山陵园风景区保护和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区详细规划和各景区设计。同时满足法定规划原则、相关总体规划、景观生态保护和建设协调要求 -/
def planningPrinciplesMet (scientificUnified lawful cityPlan zhongshanPlan
    preservesCharacter ecologicalBalance projectHarmony : Bool) : Bool :=
  scientificUnified && lawful && cityPlan && zhongshanPlan &&
    preservesCharacter && ecologicalBalance && projectHarmony

theorem planningRequiresEcologicalBalance (a b c d e f : Bool) :
    planningPrinciplesMet a b c d e false f = false := by
  simp [planningPrinciplesMet]

example : planningPrinciplesMet true true true true true true true = true := by decide
example : planningPrinciplesMet true true false true true true true = false := by decide
```

</details>

> 第十六条　核心景区内的林木，任何单位和个人不得擅自砍伐、移植。确需采伐、移植、更新林木的，由风景区管理机构报市人民政府批准后方可实施。
> 核心景区外围地带内，因风景区的保护性建设确需砍伐、移植少量非珍贵树木的，必须报风景区管理机构审批；砍伐、移植树木十棵以上的，经风景区管理机构审核，报市人民政府审批。

[第 16 条 · 核心景区外围树木砍伐或移植的十棵门槛 · 查看 Lean 形式化](南京市中山陵园风景区保护和管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心景区外围树木砍伐或移植的十棵门槛。外围地带砍伐或移植树木达到十棵的，适用管理机构审核并报市人民政府审批 -/
def requiresOuterZoneMunicipalReview (outsideCore fellingOrTransplanting : Bool)
    (treeCount : Nat) : Bool :=
  outsideCore && fellingOrTransplanting && decide (10 ≤ treeCount)

theorem tenTreesReachMunicipalReviewThreshold :
    requiresOuterZoneMunicipalReview true true 10 = true := by decide

example : requiresOuterZoneMunicipalReview true true 11 = true := by decide
example : requiresOuterZoneMunicipalReview true true 9 = false := by decide
```

</details>

> 第十七条　进入风景区采集物种标本的，应当报经风景区管理机构同意后，在指定地点限量采集。

[第 17 条 · 标本采集需经管理机构同意，在指定地点并遵守限量。 · 查看 Lean 形式化](南京市中山陵园风景区保护和管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标本采集需经管理机构同意，在指定地点并遵守限量。。标本采集需经管理机构同意，在指定地点并遵守限量。 -/
def specimenAuthorization (assent designated withinLimit : Bool) : Bool := assent && designated && withinLimit
theorem specimenAuthorization_criteria (assent designated withinLimit : Bool) : specimenAuthorization assent designated withinLimit = (assent && designated && withinLimit) := rfl
example : specimenAuthorization true true true = true := by decide
example : specimenAuthorization true false true = false := by decide
```

</details>

### [南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991)

索引公布日 1999-04-08。

> 第九条　市人民政府应当在市人民代表大会会议举行的十日前向常务委员会提交以下材料：
> （一）上一期计划执行情况和本期计划草案的报告；
> （二）计划草案；
> （三）上年度预算执行情况和本年度预算草案的报告；
> （四）预算草案。
> 常务委员会应当在市人民代表大会会议举行前，将前款所列材料发给市人民代表大会全体代表。

[第 9 条 · 会议材料的报送与分发 · 查看 Lean 形式化](南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议材料的报送与分发。会前至少十日向常委会提交四项材料，常委会须在会议前将所列材料发给全体代表。 -/
def meetingPacketCompliant (daysAhead : Nat)
    (planReport planDraft budgetReport budgetDraft distributedBeforeMeeting : Bool) : Prop :=
  10 ≤ daysAhead ∧ planReport = true ∧ planDraft = true ∧
    budgetReport = true ∧ budgetDraft = true ∧ distributedBeforeMeeting = true

theorem meetingPacketDeadlineAndDistribution (daysAhead : Nat)
    (planReport planDraft budgetReport budgetDraft distributedBeforeMeeting : Bool)
    (h : meetingPacketCompliant daysAhead planReport planDraft budgetReport budgetDraft
      distributedBeforeMeeting) : 10 ≤ daysAhead ∧ distributedBeforeMeeting = true :=
  ⟨h.1, h.2.2.2.2.2⟩

example : meetingPacketCompliant 10 true true true true true := by
  unfold meetingPacketCompliant
  decide

example : ¬ meetingPacketCompliant 9 true true true true true := by
  unfold meetingPacketCompliant
  decide

example : ¬ meetingPacketCompliant 10 true true false true true := by
  unfold meetingPacketCompliant
  decide
```

</details>

> 第二十五条　市人民政府应当在常务委员会举行会议的十五日前，向常务委员会提交下列材料：
> （一）决算草案及附表；
> （二）关于决算草案的报告；
> （三）市审计机关对市本级预算执行和其他财政收支的审计工作报告。

[第 25 条 · 决算审查材料的提交 · 查看 Lean 形式化](南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 决算审查材料的提交。常委会会议至少十五日前须提交决算草案、附表、草案报告和审计工作报告。 -/
def accountsPacketCompliant (daysAhead : Nat)
    (draft tables draftReport auditReport : Bool) : Prop :=
  15 ≤ daysAhead ∧ draft = true ∧ tables = true ∧ draftReport = true ∧ auditReport = true

theorem accountsWithoutTablesFail (daysAhead : Nat) (draft draftReport auditReport : Bool) :
    ¬ accountsPacketCompliant daysAhead draft false draftReport auditReport := by
  intro h
  cases h.2.2.1

example : accountsPacketCompliant 15 true true true true := by
  unfold accountsPacketCompliant
  decide

example : ¬ accountsPacketCompliant 14 true true true true := by
  unfold accountsPacketCompliant
  decide

example : ¬ accountsPacketCompliant 15 true false true true := by
  unfold accountsPacketCompliant
  decide
```

</details>

### [南京市人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65)

索引公布日 2023-10-10，施行日 2023-10-10。

> 第五条　除市人民代表大会交付的外，提请市人大常委会讨论、决定的重大事项的议案或者报告，可以由下列主体提出：
> （一）市人大常委会主任会议（以下简称主任会议）；
> （二）市人民政府、市监察委员会、市中级人民法院、市人民检察院；
> （三）市人民代表大会各专门委员会；
> （四）市人大常委会组成人员五人以上联名。

[第 5 条 · 非市人民代表大会交付的重大事项 · 查看 Lean 形式化](南京市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非市人民代表大会交付的重大事项。市人大常委会组成人员可以五人以上联名提出。 -/
def memberProposalMeetsThreshold (members : Nat) : Bool :=
  decide (5 ≤ members)

theorem fiveMembersMayJointlySubmit : memberProposalMeetsThreshold 5 = true := by decide

example : memberProposalMeetsThreshold 6 = true := by decide
example : memberProposalMeetsThreshold 4 = false := by decide
```

</details>

> 第六条　拟提请市人大常委会审议的重大事项，应当在每年年初提出议题，经主任会议讨论通过后，列入市人大常委会年度工作计划。特殊情况需要增加的，经主任会议同意可以提请市人大常委会审议。
> 向市人大常委会提出的重大事项议案、报告，应当在市人大常委会会议举行十日前送交市人大常委会办公厅。

[第 6 条 · 重大事项的议题安排与材料送交 · 查看 Lean 形式化](南京市人民代表大会常务委员会讨论决定重大事项的规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项的议题安排与材料送交。常规议题须年初提出并经主任会议讨论通过，特殊增补须经主任会议同意，议案和报告须至少提前十日送交。 -/
def agendaAndDeliveryReady
    (raisedAtStart approvedForAnnualPlan specialAddition approvedForAddition : Bool)
    (daysBeforeMeeting : Nat) : Bool :=
  ((raisedAtStart && approvedForAnnualPlan) || (specialAddition && approvedForAddition)) &&
    decide (10 ≤ daysBeforeMeeting)

theorem specialAdditionWithTimelyDelivery :
    agendaAndDeliveryReady false false true true 10 = true := by decide

example : agendaAndDeliveryReady true true false false 11 = true := by decide
example : agendaAndDeliveryReady true true false false 9 = false := by decide
example : agendaAndDeliveryReady false false true false 10 = false := by decide
```

</details>

### [南京市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380)

索引公布日 2024-04-07，施行日 2024-04-07。

> 第五十五条　市人民代表大会会议期间，代表十人以上联名，可以书面提出对市人民政府和它所属各工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案。
> 质询案应当写明质询的对象、质询的问题和内容。

[第 55 条 · 质询案提出 · 查看 Lean 形式化](南京市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案提出。会议期间十名以上代表联名书面提出，且载明法定对象、问题和内容。 -/
inductive InquiryTarget where
  | government | department | supervision | intermediateCourt | procuratorate | other
  deriving DecidableEq

def inquiryEligible (signers : Nat) (target : InquiryTarget)
    (inSession written namesTarget statesQuestion statesContent : Bool) : Prop :=
  10 ≤ signers ∧ target ≠ .other ∧ inSession = true ∧ written = true ∧
  namesTarget = true ∧ statesQuestion = true ∧ statesContent = true

theorem inquiry_requires_ten {signers target inSession written namesTarget statesQuestion statesContent}
    (h : inquiryEligible signers target inSession written namesTarget statesQuestion statesContent) :
    10 ≤ signers := h.1

example : inquiryEligible 10 .procuratorate true true true true true := by
  unfold inquiryEligible
  decide
example : ¬ inquiryEligible 9 .government true true true true true := by
  unfold inquiryEligible
  decide
```

</details>

> 第六十三条　代表要求在大会全体会议上发言的，应当在会前向秘书处报名，由大会执行主席安排发言顺序。代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
> 主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
> 经会议主持人许可，发言时间可以适当延长。

[第 63 条 · 主席团会议同一议题发言限次限时 · 查看 Lean 形式化](南京市人民代表大会议事规则.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团会议同一议题发言限次限时。适格发言人就同一议题可发言两次，第一次十五分钟、第二次十分钟为通常上限，经主持人许可可适当延长。 -/
def presidiumSpeechWithinLimits (eligible : Bool) (ordinal minutes : Nat)
    (approvedAppropriateExtension : Bool) : Prop :=
  eligible = true ∧
    ((ordinal = 1 ∧ (minutes ≤ 15 ∨ approvedAppropriateExtension = true)) ∨
     (ordinal = 2 ∧ (minutes ≤ 10 ∨ approvedAppropriateExtension = true)))

theorem presidium_no_third_speech (eligible : Bool) (minutes : Nat) (extension : Bool) :
    ¬ presidiumSpeechWithinLimits eligible 3 minutes extension := by
  simp [presidiumSpeechWithinLimits]

example : presidiumSpeechWithinLimits true 2 11 true := by
  unfold presidiumSpeechWithinLimits
  decide
example : ¬ presidiumSpeechWithinLimits true 2 11 false := by
  unfold presidiumSpeechWithinLimits
  decide
```

</details>

### [南京市企业国有资产监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b)

索引公布日 2015-07-31。

> 第十二条　国有及国有控股企业管理者实行任期制，每届任期三年。国有独资公司的董事长、总经理在同一职位任职一般不得超过三届，监事会主席和总会计师在同一职位任职一般不得超过两届。

[第 12 条 · 国有及国有控股企业管理者的任期和国有独资公司的同岗届数 · 查看 Lean 形式化](南京市企业国有资产监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有及国有控股企业管理者的任期和国有独资公司的同岗届数。每届任期三年。国有独资公司的董事长、总经理同岗通常至多三届，监事会主席、总会计师通常至多两届。 -/
inductive Position where
  | chair | generalManager | supervisoryChair | chiefAccountant

def ordinaryTermLimit : Position → Nat
  | .chair | .generalManager => 3
  | .supervisoryChair | .chiefAccountant => 2

def ordinaryTenure (position : Position) (yearsPerTerm terms : Nat) : Bool :=
  decide (yearsPerTerm = 3) && decide (terms ≤ ordinaryTermLimit position)

theorem threeTermsAllowedForChairButNotChiefAccountant :
    ordinaryTenure .chair 3 3 = true ∧ ordinaryTenure .chiefAccountant 3 3 = false := by
  decide

example : ordinaryTenure .supervisoryChair 3 2 = true := by decide
example : ordinaryTenure .generalManager 4 2 = false := by decide
```

</details>

> 第十七条　国有及国有控股企业就重大事项作出决策前，应当充分论证，按照法律、法规和企业章程规定履行经理办公会、董事会、股东会（股东大会）等程序，并记录参会人员意见，经签名确认后存档。监事会主席或者监事应当列席前述会议。

[第 17 条 · 国有及国有控股企业重大事项的决策程序 · 查看 Lean 形式化](南京市企业国有资产监督管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有及国有控股企业重大事项的决策程序。决策前须充分论证并履行适用的会议程序，记录参会人员意见，经签名确认后存档，且须有监事会主席或监事列席。 -/
structure MajorDecisionRecord where
  evaluated : Bool
  requiredMeetingsHeld : Bool
  opinionsRecorded : Bool
  opinionsSignedBeforeFiling : Bool
  opinionsFiled : Bool
  supervisoryChairAttended : Bool
  supervisorAttended : Bool

def decisionProcedureMet (record : MajorDecisionRecord) : Bool :=
  record.evaluated && record.requiredMeetingsHeld && record.opinionsRecorded &&
    record.opinionsSignedBeforeFiling && record.opinionsFiled &&
    (record.supervisoryChairAttended || record.supervisorAttended)

theorem absenceOfBothSupervisoryRolesFails (record : MajorDecisionRecord)
    (chairAbsent : record.supervisoryChairAttended = false)
    (supervisorAbsent : record.supervisorAttended = false) :
    decisionProcedureMet record = false := by
  simp [decisionProcedureMet, chairAbsent, supervisorAbsent]

example : decisionProcedureMet ⟨true, true, true, true, true, false, true⟩ = true := by decide
example : decisionProcedureMet ⟨true, true, true, false, true, true, false⟩ = false := by decide
```

</details>

### [南京市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37)

索引公布日 2024-08-08，施行日 2024-10-01。

> 第十八条　业主小组推选业主代表，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经本小组参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
> 业主代表应当为本业主小组内的业主，其资格条件、任期等参照业主委员会成员设置条件，在业主大会议事规则中规定。

[第 18 条 · 业主小组推选业主代表的表决门槛 · 查看 Lean 形式化](南京市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主小组推选业主代表的表决门槛。参与面积和人数均至少三分之二，同意面积和人数均超过参与表决的半数。 -/
def meetingVotePasses (totalArea totalOwners votingArea votingOwners yesArea yesOwners : Nat) : Prop :=
  2 * totalArea ≤ 3 * votingArea ∧ 2 * totalOwners ≤ 3 * votingOwners ∧
  votingArea < 2 * yesArea ∧ votingOwners < 2 * yesOwners

theorem exact_half_area_fails {totalArea totalOwners votingArea votingOwners yesArea yesOwners : Nat}
    (half : 2 * yesArea = votingArea) :
    ¬ meetingVotePasses totalArea totalOwners votingArea votingOwners yesArea yesOwners := by
  intro passed
  exact (Nat.lt_irrefl votingArea) (half ▸ passed.2.2.1)

example : meetingVotePasses 90 30 60 20 31 11 := by
  unfold meetingVotePasses
  decide

example : ¬ meetingVotePasses 90 30 60 20 30 11 := by
  unfold meetingVotePasses
  decide
```

</details>

> 第二十七条　除本条例第二十条第二款规定的情形外，住宅小区无业主委员会或者业主委员会未完成换届选举，经物业所在地的街道办事处（镇人民政府）多次指导后仍未能产生业主委员会或者新一届业主委员会的，可以成立物业管理委员会代行业主委员会职责。

[第 27 条 · 物业管理委员会的成立条件 · 查看 Lean 形式化](南京市住宅物业管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理委员会的成立条件。第二十条第二款情形除外。无业主委员会或未完成换届选举，且经多次指导仍未能产生相应委员会时，可以成立物业管理委员会代行职责。 -/
def mayFormManagementCommittee
    (exceptionApplies noCommittee electionIncomplete stillAbsentAfterRepeatedGuidance : Bool) : Bool :=
  !exceptionApplies && (noCommittee || electionIncomplete) && stillAbsentAfterRepeatedGuidance

theorem exception_excludes_formation (noCommittee electionIncomplete stillAbsent : Bool) :
    mayFormManagementCommittee true noCommittee electionIncomplete stillAbsent = false := by
  rfl

example : mayFormManagementCommittee false false true true = true := by decide
example : mayFormManagementCommittee false true false false = false := by decide
```

</details>

### [南京市住房公积金管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5)

索引公布日 2006-09-27。

> 第二十一条　享受城乡居民最低生活保障且生活特别困难的借款人，在申请住房公积金贷款购买经济适用房时，可以向管理中心申请住房公积金贷款利息补贴。具体办法由管委会另行制定。

[第 21 条 · 经济适用房公积金贷款利息补贴 · 查看 Lean 形式化](南京市住房公积金管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济适用房公积金贷款利息补贴。借款人享受城乡居民最低生活保障且生活特别困难，在申请住房公积金贷款购买经济适用房时，可以向管理中心申请利息补贴。 -/
def mayApplyInterestSubsidy (minimumIncomeSupport severeHardship appliesForFundLoan buysAffordableHousing : Bool) : Bool :=
  minimumIncomeSupport && severeHardship && appliesForFundLoan && buysAffordableHousing

theorem hardship_required_for_interest_subsidy (severeHardship : Bool) :
    mayApplyInterestSubsidy true severeHardship true true = severeHardship := by
  cases severeHardship <;> rfl

example : mayApplyInterestSubsidy true true true true = true := rfl
example : mayApplyInterestSubsidy true true true false = false := rfl
```

</details>

> 第二十五条　住房公积金贷款资金应当划入售房单位（售房人）或者建房、修房承担方在银行开设的账户内，不得直接划入借款人账户或者支付现金给借款人。

[第 25 条 · 贷款资金划转对象 · 查看 Lean 形式化](南京市住房公积金管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 贷款资金划转对象。贷款资金应划入售房方或建房、修房承担方开设的银行账户。 -/
inductive LoanPaymentTarget where
  | sellerBankAccount
  | contractorBankAccount
  | borrowerBankAccount
  | borrowerCash

def conformsToLoanPaymentRule : LoanPaymentTarget → Bool
  | .sellerBankAccount | .contractorBankAccount => true
  | .borrowerBankAccount | .borrowerCash => false

theorem loan_payment_excludes_direct_borrower_payments (target : LoanPaymentTarget) :
    conformsToLoanPaymentRule target = true ↔
      target = .sellerBankAccount ∨ target = .contractorBankAccount := by
  cases target <;> simp [conformsToLoanPaymentRule]

example : conformsToLoanPaymentRule .contractorBankAccount = true := rfl
example : conformsToLoanPaymentRule .borrowerCash = false := rfl
```

</details>

### [南京市体育经营活动管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe)

索引公布日 2025-08-11，施行日 2026-01-01。

> 第十三条　发行单用途预付卡的体育经营者有下列情形的，体育等行政部门应当综合投诉举报、检查执法以及有关政务数据等情况，及时实施风险警示：
> （一）体育经营者及其法定代表人、主要负责人、实际控制人被列为被执行人的；
> （二）被列入经营异常名录、纳入另册管理的；
> （三）停业、歇业、正在办理注销登记或者迁移服务场所的；
> （四）未按照规定备案的；
> （五）法律、法规规定的其他情形。

[第 13 条 · 单用途预付卡经营风险警示 · 查看 Lean 形式化](南京市体育经营活动管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单用途预付卡经营风险警示。发卡体育经营者出现条文所列任一风险情形时，行政部门应综合有关情况及时实施风险警示。 -/
def sportsWarning (issued enforcement listing closure filingFailure other : Bool) : Bool :=
  issued && (enforcement || listing || closure || filingFailure || other)

theorem filingFailureTriggersSportsWarning (enforcement listing closure other : Bool) :
    sportsWarning true enforcement listing closure true other = true := by
  cases enforcement <;> cases listing <;> cases closure <;> rfl

example : sportsWarning true false false false true false = true := rfl
example : sportsWarning false false false false true false = false := rfl
```

</details>

> 第十五条　消费者参加有关活动、接受有关服务应当依法履行合同义务，尊重公序良俗，遵守下列规定：
> （一）遵守体育经营场所的规定；
> （二）服从现场工作人员的指导和管理；
> （三）规范使用体育经营场所的设施和器材；
> （四）如实陈述与活动或者服务要求有关的年龄、身体状况、技能等事实。

[第 15 条 · 体育活动和服务的消费者遵守要求 · 查看 Lean 形式化](南京市体育经营活动管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育活动和服务的消费者遵守要求。对遵守场所规定、服从现场指导管理、规范使用设施器材、如实陈述相关事实四项作合取判断。 -/
def sportsRequirements (venue staff equipment truthful : Bool) : Bool :=
  venue && staff && equipment && truthful

theorem missingTruthfulDisclosureFailsSportsRequirements (venue staff equipment : Bool) :
    sportsRequirements venue staff equipment false = false := by
  simp [sportsRequirements]

example : sportsRequirements true true true true = true := rfl
example : sportsRequirements true true true false = false := rfl
```

</details>

### [南京市供水和节约用水管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd)

索引公布日 2020-10-13，施行日 2021-01-01。

> 第十六条　市、区人民政府和江北新区管理机构应当按照国家、省水源建设的规定，根据饮用水水源条件建设两个以上相对独立控制取水的饮用水源地；不具备双水源条件的地区，应当依法建设应急备用水源，或者实行区域联网供水。

[第 16 条 · 饮用水源建设 · 查看 Lean 形式化](南京市供水和节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水源建设。可建双水源的地区须建设至少两个相对独立控制取水的水源地。缺乏双水源条件的地区可依法建设应急备用水源或实行区域联网供水。 -/
def sourceArrangementCompliant (dualSourceFeasible : Bool) (independentSites : Nat)
    (lawfulBackup connectedSupply : Bool) : Bool :=
  if dualSourceFeasible then decide (2 ≤ independentSites)
  else lawfulBackup || connectedSupply

theorem dualSourceRequiresTwo (sites : Nat) (backup connected : Bool) (h : sites < 2) :
    sourceArrangementCompliant true sites backup connected = false := by
  simp [sourceArrangementCompliant, Nat.not_le.mpr h]

example : sourceArrangementCompliant false 0 false true = true := by decide
example : sourceArrangementCompliant true 1 true true = false := by decide
example : sourceArrangementCompliant true 2 false false = true := by decide
```

</details>

> 第二十七条　非居民用户用水量超出用水定额或者用水计划的，超出部分应当按照规定缴纳超定额超计划累进加价水费。
> 超定额超计划累进加价水费由供节水行政主管部门或者其委托的单位依法收取。超定额超计划累进加价水费应当全额上缴财政，纳入财政预算管理。

[第 27 条 · 非居民用水超额部分 · 查看 Lean 形式化](南京市供水和节约用水管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非居民用水超额部分。非居民用户超出适用定额或计划的部分适用累进加价。模型以适用的单个定额或计划为输入。 -/
def surchargeVolume (nonResidential : Bool) (used applicableLimit : Nat) : Nat :=
  if nonResidential then used - applicableLimit else 0

theorem noSurchargeAtOrBelowLimit (nonResidential : Bool) (used limit : Nat)
    (h : used ≤ limit) : surchargeVolume nonResidential used limit = 0 := by
  simp [surchargeVolume, Nat.sub_eq_zero_of_le h]

example : surchargeVolume true 105 100 = 5 := by decide
example : surchargeVolume false 105 100 = 0 := by decide
```

</details>

> 第三十八条　供水设备、管网投入使用或者经过改造的，应当清洗消毒，并经具备法定资质的水质检测机构检验合格后，方可投入使用。

[第 38 条 · 全文 · 查看 Lean 形式化](南京市供水和节约用水管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。供水设备管网投入使用前及改造后均须清洗消毒，经合格资质机构检验合格。 -/
def waterCommissioningGate38 (equipmentOrNetwork commissionedOrAltered cleanedDisinfected statutorilyQualifiedTester passed : Bool) : Bool := equipmentOrNetwork && commissionedOrAltered && cleanedDisinfected && statutorilyQualifiedTester && passed
theorem waterCommissioningGate38Positive : waterCommissioningGate38 true true true true true = true := rfl
example : waterCommissioningGate38 true true true true true = true := rfl
example : waterCommissioningGate38 true true true false true = false := rfl
```

</details>

### [南京市促进中医药传承创新发展条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57)

索引公布日 2023-10-10，施行日 2023-11-16。

> 第三十六条　发展和改革、财政、人力资源和社会保障、医疗保障等有关行政主管部门制定中医药有关政策，应当听取同级中医药主管部门的意见。
> 中医药主管部门应当组织成立由医疗、教学、科研、管理等专业人员组成的中医药传承创新发展专家委员会，为有关部门制定中医药政策提供决策咨询和技术支持。

[第 36 条 · 第一款政策制定征求意见 · 查看 Lean 形式化](南京市促进中医药传承创新发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政策制定征求意见。有关行政主管部门制定中医药政策时，须听取同级中医药主管部门意见。 -/
def policyConsultationCompliant
    (relevantDepartment draftsRelatedPolicy heardPeerAuthority : Bool) : Bool :=
  !(relevantDepartment && draftsRelatedPolicy) || heardPeerAuthority

theorem higherLevelOpinionInsufficient (heardHigherAuthority : Bool) :
    (heardHigherAuthority && policyConsultationCompliant true true false) = false := by
  cases heardHigherAuthority <;> rfl

example : policyConsultationCompliant true true true = true := rfl
example : policyConsultationCompliant true true false = false := rfl
```

</details>

> 第四十三条　开展与中医药有关的下列活动，中医药主管部门应当会同有关行政主管部门成立中医药评审、评估、鉴定的专门组织，或者以中医药专家为主实行同行评议：
> （一）中医药科研项目评审、成果评价；
> （二）中医药团体或者个人表彰、奖励的评审；
> （三）中医药专业技术职务任职资格的评审；
> （四）中医医疗服务项目与价格的确定；
> （五）中医药医疗、教学、科研机构的评审；
> （六）法律、行政法规规定的其他活动。

[第 43 条 · 第二、三项的评审程序 · 查看 Lean 形式化](南京市促进中医药传承创新发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三项的评审程序。对表彰奖励和专业技术职务任职资格评审，应会同有关主管部门成立专门组织，或者以中医药专家为主实行同行评议。 -/
def reviewProcedureCompliant
    (awardReview qualificationReview jointEstablishment specialistBody
      peerReview predominantlyExperts : Bool) : Bool :=
  !(awardReview || qualificationReview) ||
    (jointEstablishment && specialistBody) || (peerReview && predominantlyExperts)

theorem unilateralOrganizationInsufficient (predominantlyExperts : Bool) :
    reviewProcedureCompliant true false false true false predominantlyExperts = false := rfl

example : reviewProcedureCompliant false true false false true true = true := rfl
example : reviewProcedureCompliant false true false false true false = false := rfl
```

</details>

### [南京市促进技术转移条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db)

索引公布日 2017-07-27，施行日 2017-10-01。

> 第八条　技术转移主体是指技术的供给方和需求方，包括企业、高等院校、科研机构及产学研合作组织。

[第 8 条 · 全文 · 查看 Lean 形式化](南京市促进技术转移条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。技术供需双方可包括企业、高校、科研机构和产学研合作组织。 -/
def technologyTransferActor8 (supplier demander business university researchInstitution collaborationOrganization : Bool) : Bool := (supplier || demander) && (business || university || researchInstitution || collaborationOrganization)
theorem technologyTransferActor8Positive : technologyTransferActor8 false true false true false false = true := rfl
example : technologyTransferActor8 false true false true false false = true := rfl
example : technologyTransferActor8 false false false true false false = false := rfl
```

</details>

> 第十三条　支持军工企业和科研机构开展民用技术开发和产业化，促进军用技术向民用领域转移。
> 支持地方企业和科研机构为军品生产提供配套，推进军民两用技术交流和发展。

[第 13 条 · 第一款民用扶持 · 查看 Lean 形式化](南京市促进技术转移条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款民用扶持。支持所列企业和科研机构开展民用技术开发与产业化。 -/
def civilianTechnologySupport13 (industrialEnterprise researchInstitution civilianUse development industrialization : Bool) : Bool := (industrialEnterprise || researchInstitution) && civilianUse && (development || industrialization)
theorem civilianTechnologySupport13Positive : civilianTechnologySupport13 false true true false true = true := rfl
example : civilianTechnologySupport13 false true true false true = true := rfl
example : civilianTechnologySupport13 false true false false true = false := rfl
```

</details>

> 第三十六条　高等院校、科研机构以技术转移方式将职务技术成果转移给企业实施，可以从技术转让所得的净收入中按照不低于百分之五十的比例，一次性奖励技术成果完成人以及对技术成果转移有突出贡献的人员；采用股份制形式实施转化的，可以将技术成果形成的股权，按照不低于百分之五十的比例，奖励给技术成果完成人以及对技术成果转移有突出贡献的人员。单位对职务技术成果转移的收益分配依法另有约定的从其约定。

[第 36 条 · 法定默认奖励方案 · 查看 Lean 形式化](南京市促进技术转移条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定默认奖励方案。高校或科研机构向企业转移职务技术成果实施且无依法另约时，择用一次性净收入奖励或股份制股权奖励，奖励比例不低于百分之五十。以自然数份额计，限定所选基数为正且受奖对象符合条文。 -/
def eligibleDefaultReward (institution transferToEnterprise separateAgreement equityMode
    oneTimeCash jointStock recipientsQualified : Bool) (reward base : Nat) : Prop :=
  institution = true ∧ transferToEnterprise = true ∧ separateAgreement = false ∧
    recipientsQualified = true ∧
    (if equityMode then jointStock = true else oneTimeCash = true) ∧
    0 < base ∧ reward ≤ base ∧ base ≤ 2 * reward

theorem defaultRewardAtLeastHalf {institution transfer agreement equity cash stock qualified : Bool}
    {reward base : Nat} (h : eligibleDefaultReward institution transfer agreement equity cash stock qualified reward base) :
    base ≤ 2 * reward := h.2.2.2.2.2.2.2

example : eligibleDefaultReward true true false true false true true 50 100 := by unfold eligibleDefaultReward; decide
example : ¬ eligibleDefaultReward true true false false true false true 49 100 := by unfold eligibleDefaultReward; decide
example : ¬ eligibleDefaultReward true true true false true false true 50 100 := by unfold eligibleDefaultReward; decide
```

</details>

> 第四十四条　鼓励高等院校、科研机构、企业公开其科研项目和技术成果的基本信息。
> 高等院校、科研机构、企业承担的财政性资金资助的科研项目及其形成的技术成果，除依法不得公开的以外，应当通过科技公共服务平台公开技术成果的基本信息。
> 高等院校、科研机构、企业和科技人员在科技公共服务平台发布技术转移信息的，科技行政部门应当支持、配合，做好服务工作。

[第 44 条 · 财政资助项目形成的技术成果基本信息 · 查看 Lean 形式化](南京市促进技术转移条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政资助项目形成的技术成果基本信息。高校、科研机构、企业承担财政资助科研项目并形成技术成果时，除依法不得公开外，应通过科技公共服务平台公开基本信息。 -/
def mustPublishResultBasics (coveredInstitution publicFunding resultProduced disclosureBarred : Bool) : Bool :=
  coveredInstitution && publicFunding && resultProduced && !disclosureBarred

theorem confidentialResultsExcluded (institution funding result : Bool) :
    mustPublishResultBasics institution funding result true = false := by
  simp [mustPublishResultBasics]

example : mustPublishResultBasics true true true false = true := by decide
example : mustPublishResultBasics true false true false = false := by decide
```

</details>

### [南京市公共客运管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9)

索引公布日 2011-07-28。

> 第八条　市交通运输行政主管部门会同市住房和城乡建设、规划、国土、公安等部门，根据城市总体规划编制本市公共客运发展规划和公共客运设施控地规划，报市人民政府批准后实施。
> 区、县人民政府根据本市公共客运发展规划组织编制本行政区域公共客运发展规划，报市交通运输行政主管部门备案。
> 编制公共客运发展规划应当广泛征求社会公众意见，并向社会公示规划草案。

[第 8 条 · 市、区、县公共客运发展规划编制 · 查看 Lean 形式化](南京市公共客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区、县公共客运发展规划编制。市级规划由市政府批准后实施，区县规划报市交通运输主管部门备案，发展规划编制时征求公众意见并公示草案。 -/
def developmentPlanProcedure (cityLevel approved filed consulted published : Bool) : Bool :=
  (if cityLevel then approved else filed) && (consulted && published)

theorem cityPlanRequiresApprovalAndConsultation (approved filed consulted published : Bool) :
    developmentPlanProcedure true approved filed consulted published =
      (approved && (consulted && published)) := by
  rfl

example : developmentPlanProcedure false false true true true = true := by decide
example : developmentPlanProcedure true true false true false = false := by decide
```

</details>

> 第三十七条　乘坐公共汽车应当主动购票或者出示有效乘车凭证。
> 下列人员可以免费乘坐公共汽车：
> （一）持有《革命伤残军人证》和《因公伤残警察证》的；
> （二）持有《老干部离休荣誉证》的；
> （三）盲人；
> （四）持有老年免费优惠卡的；
> （五）儿童身高符合免费乘车条件的。
> 六十至六十九周岁的老年人、十八周岁以下的在校学生，可以持卡优惠乘坐公共汽车。
> 禁止持伪造的免费、优惠凭证或者冒用他人免费、优惠凭证乘车。

[第 37 条 · 公交持卡优惠及凭证限制 · 查看 Lean 形式化](南京市公共客运管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公交持卡优惠及凭证限制。六十至六十九周岁老年人或十八周岁以下在校学生可持卡优惠乘车，禁止持伪造或冒用他人的优惠凭证乘车。 -/
def eligibleForBusDiscount (age : Nat) (currentlyEnrolled validOwnCard : Bool) : Bool :=
  validOwnCard &&
    ((decide (60 ≤ age) && decide (age ≤ 69)) ||
      (currentlyEnrolled && decide (age < 18)))

theorem studentAgedEighteenIneligible (validOwnCard : Bool) :
    eligibleForBusDiscount 18 true validOwnCard = false := by
  cases validOwnCard <;> decide

example : eligibleForBusDiscount 69 false true = true := by decide
example : eligibleForBusDiscount 17 true false = false := by decide
```

</details>

### [南京市公路路政管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f)

索引公布日 2017-07-27，施行日 2017-10-01。

> 第九条　各类管线因突发性故障需要抢修的，在采取必要的安全措施后，可以先行挖掘或者占用公路、公路用地，但必须在二日内到交通等有关部门补办手续。

[第 9 条 · 抢修后补办手续 · 查看 Lean 形式化](南京市公路路政管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抢修后补办手续。因突发故障抢修而先行占用或挖掘公路或公路用地的，须在二日内向交通等有关部门补办手续。 -/
def timelyEmergencyFiling (elapsedDays : Nat) (competentDepartment : Bool) : Bool :=
  decide (elapsedDays ≤ 2) && competentDepartment

theorem filingOnSecondDay : timelyEmergencyFiling 2 true = true := by decide

example : timelyEmergencyFiling 1 true = true := by decide
example : timelyEmergencyFiling 3 true = false := by decide
example : timelyEmergencyFiling 2 false = false := by decide
```

</details>

> 第二十三条　对《中华人民共和国公路管理条例》施行前，在公路两侧建筑控制区内已有的各类建筑，一律不得在原地改建、扩建、重建。
> 在《中华人民共和国公路管理条例》施行后至本条例施行前，在公路两侧建筑控制区内构筑的各类建筑，应当自行拆除或者迁出。

[第 23 条 · 建筑控制区既有建筑 · 查看 Lean 形式化](南京市公路路政管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑控制区既有建筑。国家条例施行前已有的建筑禁止原地改建、扩建、重建。国家条例施行后至本条例施行前构筑的建筑须自行拆除或者迁出。 -/
def existingBuildingComplies
    (builtBeforeNationalRule alteredInPlace selfDemolished movedOut : Bool) : Bool :=
  if builtBeforeNationalRule then !alteredInPlace else selfDemolished || movedOut

theorem eitherDispositionSuffices (alteredInPlace : Bool) :
    existingBuildingComplies false alteredInPlace true false = true ∧
    existingBuildingComplies false alteredInPlace false true = true := by
  exact ⟨rfl, rfl⟩

example : existingBuildingComplies true false false false = true := by decide
example : existingBuildingComplies true true false false = false := by decide
example : existingBuildingComplies false false false false = false := by decide
```

</details>

### [南京市关于禁止燃放烟花爆竹的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904)

索引公布日 2014-08-01，施行日 2015-01-01。

> 第二条　本规定所称烟花爆竹，是指能产生烟光、声响的各种烟花、鞭炮及礼花弹等。

[第 2 条 · 列举品类具有产生烟光或声响能力时，属于定义所指范围。 · 查看 Lean 形式化](南京市关于禁止燃放烟花爆竹的规定.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举品类具有产生烟光或声响能力时，属于定义所指范围。。列举品类具有产生烟光或声响能力时，属于定义所指范围。 -/
def listedFireworks (listedKind smokeAndLight sound : Bool) : Bool :=
  listedKind && (smokeAndLight || sound)
theorem listedFireworksQualify (smokeAndLight sound : Bool) :
    listedFireworks true smokeAndLight sound = (smokeAndLight || sound) := rfl
example : listedFireworks true false true = true := by decide
example : listedFireworks true false false = false := by decide
```

</details>

> 第四条　本规定由市、区人民政府组织实施。
> 各级公安机关是禁止燃放烟花爆竹工作的主管机关，负责本规定在辖区内的实施。
> 安全生产监督、工商、环境保护、交通运输、质量技术监督、城市管理、供销、教育、宣传等部门，按照各自职责，做好禁止燃放烟花爆竹相关工作。

[第 4 条 · 组织实施与部门协作 · 查看 Lean 形式化](南京市关于禁止燃放烟花爆竹的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织实施与部门协作。市、区人民政府组织实施，所列部门依职责协作。 -/
def organizedAndCoordinated (cityOrganized districtOrganized departmentWork : Bool) : Bool :=
  cityOrganized && districtOrganized && departmentWork

theorem coordinationRequiresDepartmentWork :
    organizedAndCoordinated true true false = false := rfl

example : organizedAndCoordinated true true true = true := rfl
example : organizedAndCoordinated true false true = false := rfl
```

</details>

> 第五条　各级人民政府，各单位，新闻、宣传机构，应当在公民中开展禁止燃放烟花爆竹的宣传教育。
> 学校教师和家长有义务对青少年进行禁止燃放烟花爆竹的教育。

[第 5 条 · 宣传教育职责 · 查看 Lean 形式化](南京市关于禁止燃放烟花爆竹的规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育职责。各级政府、单位及新闻宣传机构面向公民开展宣传教育，教师和家长还分别负有青少年教育义务。 -/
def educationDutiesMet (governmentEducation unitEducation mediaEducation
    teacherEducation parentEducation : Bool) : Bool :=
  governmentEducation && unitEducation && mediaEducation && teacherEducation && parentEducation

theorem teacherEducationDoesNotReplaceParentEducation :
    educationDutiesMet true true true true false = false := rfl

example : educationDutiesMet true true true true true = true := rfl
example : educationDutiesMet true true false true true = false := rfl
```

</details>

> 第六条　任何单位或者个人，不得非法生产、储存、销售烟花爆竹。

[第 6 条 · 禁止单位或个人非法生产、储存或销售烟花爆竹。 · 查看 Lean 形式化](南京市关于禁止燃放烟花爆竹的规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止单位或个人非法生产、储存或销售烟花爆竹。。禁止单位或个人非法生产、储存或销售烟花爆竹。 -/
def prohibitedActivity (fireworks unlawful production storage sale : Bool) : Bool := fireworks && unlawful && (production || storage || sale)
theorem prohibitedActivity_criteria (fireworks unlawful production storage sale : Bool) : prohibitedActivity fireworks unlawful production storage sale = (fireworks && unlawful && (production || storage || sale)) := rfl
example : prohibitedActivity true true false true false = true := by decide
example : prohibitedActivity true false true false false = false := by decide
```

</details>

> 第八条　禁止携带烟花爆竹进入旅馆、饭店等公共场所和乘坐公共交通工具。
> 禁止在托运、寄存和邮寄的行李、包裹、邮件中夹带烟花爆竹。

[第 8 条 · 禁止携带烟花爆竹进入公共场所或乘坐公共交通，也禁止在托运、寄存或邮寄物品中夹带。 · 查看 Lean 形式化](南京市关于禁止燃放烟花爆竹的规定.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止携带烟花爆竹进入公共场所或乘坐公共交通，也禁止在托运、寄存或邮寄物品中夹带。。禁止携带烟花爆竹进入公共场所或乘坐公共交通，也禁止在托运、寄存或邮寄物品中夹带。 -/
def prohibitedCarriage (carrying publicPlace transit enclosed consigned deposited mailed : Bool) : Bool := (carrying && (publicPlace || transit)) || (enclosed && (consigned || deposited || mailed))
theorem prohibitedCarriage_criteria (carrying publicPlace transit enclosed consigned deposited mailed : Bool) : prohibitedCarriage carrying publicPlace transit enclosed consigned deposited mailed = ((carrying && (publicPlace || transit)) || (enclosed && (consigned || deposited || mailed))) := rfl
example : prohibitedCarriage false false false true false false true = true := by decide
example : prohibitedCarriage true false false false false false false = false := by decide
```

</details>

> 第十条　违反本规定，在禁止燃放烟花爆竹地区燃放烟花爆竹的，非法生产、运输、销售或者携带烟花爆竹的，依据国务院《烟花爆竹安全管理条例》予以处罚。

[第 10 条 · 禁放区燃放或非法生产、运输、销售、携带烟花爆竹，按所援引的国务院条例处罚。 · 查看 Lean 形式化](南京市关于禁止燃放烟花爆竹的规定.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区燃放或非法生产、运输、销售、携带烟花爆竹，按所援引的国务院条例处罚。。禁放区燃放或非法生产、运输、销售、携带烟花爆竹，按所援引的国务院条例处罚。 -/
def penaltyReference (fireworks restrictedArea settingOff unlawful production transport sale carriage : Bool) : Bool := fireworks && ((restrictedArea && settingOff) || (unlawful && (production || transport || sale || carriage)))
theorem penaltyReference_criteria (fireworks restrictedArea settingOff unlawful production transport sale carriage : Bool) : penaltyReference fireworks restrictedArea settingOff unlawful production transport sale carriage = (fireworks && ((restrictedArea && settingOff) || (unlawful && (production || transport || sale || carriage)))) := rfl
example : penaltyReference true false false true false true false false = true := by decide
example : penaltyReference true false true false false false false false = false := by decide
```

</details>

### [南京市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779)

索引公布日 2007-08-20。

> 第五条　本市长江以南、绕城公路以内的区域为养犬重点管理区（以下简称"重点管理区"）。
> 其他区域和前款所列区域内的农村，为养犬一般管理区（以下简称"一般管理区"）。
> 一般管理区内的街道、建制镇和人口聚集的区域，经区、县人民政府确定并报市人民政府批准，按照重点管理区管理。

[第 5 条 · 南京市养犬重点管理区划分 · 查看 Lean 形式化](南京市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南京市养犬重点管理区划分。长江以南且绕城公路以内的非农村区域直接纳入重点管理。一般管理区内符合区域类型的地点，经区县政府确定并获市政府批准后纳入。 -/
def keyDogManagementArea (southOfYangtze insideRingRoad rural eligibleLocality
    districtDetermined cityApproved : Bool) : Bool :=
  (southOfYangtze && insideRingRoad && !rural) ||
    (eligibleLocality && districtDetermined && cityApproved)

theorem ruralEligibleAreaRequiresCityApproval (approved : Bool) :
    keyDogManagementArea true true true true true approved = approved := by
  cases approved <;> decide

example : keyDogManagementArea true true false false false false = true := by decide
example : keyDogManagementArea true true true true true false = false := by decide
```

</details>

> 第二十三条　不得携犬乘坐除小型出租汽车以外的公共交通工具。携犬乘坐小型出租汽车时，应当征得驾驶员同意。

[第 23 条 · 携犬乘坐公共交通工具 · 查看 Lean 形式化](南京市养犬管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬乘坐公共交通工具。公共交通中，仅小型出租汽车在驾驶员同意时可携犬乘坐。 -/
def mayTakeDogOnPublicTransport (smallTaxi driverConsents : Bool) : Bool :=
  smallTaxi && driverConsents

theorem otherPublicTransportDisallowsDogs (consent : Bool) :
    mayTakeDogOnPublicTransport false consent = false := by
  cases consent <;> decide

example : mayTakeDogOnPublicTransport true true = true := by decide
example : mayTakeDogOnPublicTransport true false = false := by decide
```

</details>

### [南京市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499)

索引公布日 2020-01-16，施行日 2020-07-01。

> 第十条　市、区人民政府和江北新区管理机构应当对在养老服务工作中作出显著成绩的单位、家庭和个人给予表彰或者奖励。

[第 10 条 · 表彰或奖励的适用条件 · 查看 Lean 形式化](南京市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰或奖励的适用条件。主体为市、区人民政府或江北新区管理机构且对象在养老服务工作中作出显著成绩。 -/
def recognitionDue (cityGovernment districtGovernment newAreaAdministration significantAchievement : Bool) : Bool :=
  (cityGovernment || districtGovernment || newAreaAdministration) && significantAchievement

theorem recognition_due_for_qualifying_achievement (city district newArea achievement : Bool)
    (eligible : (city || district || newArea) = true) (merit : achievement = true) :
    recognitionDue city district newArea achievement = true := by
  simp [recognitionDue, merit, eligible]

example : recognitionDue false false true true = true := by decide
example : recognitionDue true false false false = false := by decide
```

</details>

> 第五十四条　养老服务组织聘用的执业医师、注册护士和医技人员等专业技术人员，在职业资格、注册考核、职称评定以及职业技能鉴定等方面享受与其他医疗机构内执业的同类专业技术人员同等待遇。

[第 54 条 · 全文 · 查看 Lean 形式化](南京市养老服务条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。养老服务机构聘用专业人员享受与其他医疗机构同类人员同等待遇。 -/
def elderServiceProfessionalParity54 (employedByEldercareOrganization licensedProfessional qualifications registrationReview professionalTitle skillCertification : Bool) : Bool := employedByEldercareOrganization && licensedProfessional && (qualifications || registrationReview || professionalTitle || skillCertification)
theorem elderServiceProfessionalParity54Positive : elderServiceProfessionalParity54 true true false false false true = true := rfl
example : elderServiceProfessionalParity54 true true false false false true = true := rfl
example : elderServiceProfessionalParity54 true false false false false true = false := rfl
```

</details>

> 第六十二条　审计机关应当依法对政府投资举办或者接受政府补贴资金的养老服务组织财务状况以及资金使用情况进行审计监督，审计结果应当依法向社会公开。

[第 62 条 · 养老服务组织的审计监督 · 查看 Lean 形式化](南京市养老服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务组织的审计监督。政府投资举办或接受政府补贴资金的养老服务组织纳入审计，审计结果依法公开。 -/
def auditAndDisclosureRequired (eldercareOrganization governmentEstablished subsidized : Bool) : Bool :=
  eldercareOrganization && (governmentEstablished || subsidized)

theorem qualifying_organization_requires_audit_and_disclosure (organization established subsidized : Bool)
    (isOrganization : organization = true) (funding : (established || subsidized) = true) :
    auditAndDisclosureRequired organization established subsidized = true := by
  simp [auditAndDisclosureRequired, isOrganization, funding]

example : auditAndDisclosureRequired true false true = true := by decide
example : auditAndDisclosureRequired true false false = false := by decide
```

</details>

### [南京市农村公路条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11)

索引公布日 2009-11-08。

> 第十一条　农村公路建设不得增加农民负担，不得损害农民合法利益，不得强制向单位和个人集资，不得强行让农民出工、备料，鼓励农民自愿投工投劳。
> 农村公路建设造成沿线建筑物、构筑物毁损的，应当依法对建筑物、构筑物所有人或者管理人给予补偿，但是违法建筑物、构筑物除外。

[第 11 条 · 第二款补偿义务 · 查看 Lean 形式化](南京市农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款补偿义务。农村公路建设毁损沿线建筑物或构筑物时，原则上依法补偿其所有人或管理人，违法建筑物或构筑物除外。 -/
def roadConstructionCompensation (constructionDamage alongRoute unlawful : Bool) : Bool :=
  constructionDamage && alongRoute && !unlawful

theorem unlawfulStructureExcluded (constructionDamage alongRoute : Bool) :
    roadConstructionCompensation constructionDamage alongRoute true = false := by
  cases constructionDamage <;> cases alongRoute <;> decide

example : roadConstructionCompensation true true false = true := by decide
example : roadConstructionCompensation true false false = false := by decide
```

</details>

> 第十六条　农村公路养护应当按照技术规范和操作规程进行，做到路基、边坡稳定，路面、构造物完好，排水畅通，保证公路处于良好使用状态。

[第 16 条 · 全文 · 查看 Lean 形式化](南京市农村公路条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。农村公路按规范养护并保障路基边坡、路面构造物及排水状态。 -/
def ruralRoadUpkeep16 (ruralRoad standardsFollowed stableSubgradeAndSlope intactSurfaceAndStructures clearDrainage : Bool) : Bool := ruralRoad && standardsFollowed && stableSubgradeAndSlope && intactSurfaceAndStructures && clearDrainage
theorem ruralRoadUpkeep16Positive : ruralRoadUpkeep16 true true true true true = true := rfl
example : ruralRoadUpkeep16 true true true true true = true := rfl
example : ruralRoadUpkeep16 true true true true false = false := rfl
```

</details>

> 第十七条　农村公路养护工程按照作业性质、复杂程度、规模大小分为小修保养、中修、大修和改建工程。
> 中修、大修和改建工程符合招投标条件的，应当按照国家规定采取招投标方式确定养护作业单位，但是紧急抢险工程可以除外。
> 县道的小修保养由县（区）公路管理机构组织实施。乡道、村道的小修保养由镇人民政府（街道办事处）采取专业养护、群众性养护或者分段承包等方式组织实施。

[第 17 条 · 第二款招投标与紧急抢险例外 · 查看 Lean 形式化](南京市农村公路条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款招投标与紧急抢险例外。中修、大修或改建工程符合招投标条件时，应以招投标确定养护作业单位，紧急抢险工程可以例外。 -/
inductive MaintenanceType where
  | minor | medium | major | reconstruction

def maintenanceBiddingRequired (kind : MaintenanceType) (eligible emergency : Bool) : Bool :=
  match kind with
  | .minor => false
  | .medium | .major | .reconstruction => eligible && !emergency

theorem eligibleNonEmergencyRequiresBidding (kind : MaintenanceType)
    (specifiedType : kind ≠ .minor) :
    maintenanceBiddingRequired kind true false = true := by
  cases kind with
  | minor => exact False.elim (specifiedType rfl)
  | medium | major | reconstruction => decide

example : maintenanceBiddingRequired .medium true false = true := by decide
example : maintenanceBiddingRequired .major true true = false := by decide
```

</details>

### [南京市农田水利条例](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7)

索引公布日 2022-08-08，施行日 2022-08-08。

> 第十四条　农田水利工程监测、通讯、道路、房屋等管护设施应当与农田水利工程同时设计、同时建设、同时投入使用，其建设资金应当纳入工程概算。

[第 14 条 · 农田水利工程管护设施 · 查看 Lean 形式化](南京市农田水利条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农田水利工程管护设施。管护设施须与工程同时设计、建设和投入使用，建设资金须纳入工程概算。 -/
def article14Compliant (design build use budget : Bool) : Bool :=
  design && build && use && budget

theorem article14_budget_required :
    article14Compliant true true true false = false := by decide

example : article14Compliant true true true true = true := by decide
example : article14Compliant true true false true = false := by decide
```

</details>

> 第二十三条　农田水利工程符合下列情形之一的，其所有者或者管理主体应当依法向水行政主管部门申请注销登记，并按照有关规定及时处置：
> （一）超过设计使用年限，不能使用的；
> （二）严重毁坏或者灌溉、排水功能基本丧失，不能使用的；
> （三）被其他工程替代或者服务对象的用途发生变化，已无使用必要的；
> （四）法律、法规规定的其他情形。

[第 23 条 · 农田水利工程注销与处置 · 查看 Lean 形式化](南京市农田水利条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农田水利工程注销与处置。超期或严重毁坏或灌排功能基本丧失，须同时不能使用。被替代或服务对象用途变化，须同时已无使用必要。法律法规规定的其他情形独立触发。 -/
def article23Triggered
    (expired destroyed functionLost unusable replaced purposeChanged unnecessary otherGround : Bool) : Bool :=
  ((expired || destroyed || functionLost) && unusable) ||
  ((replaced || purposeChanged) && unnecessary) || otherGround

theorem article23_expiry_alone_insufficient :
    article23Triggered true false false false false false false false = false := by decide

example : article23Triggered false false false false true false true false = true := by decide
example : article23Triggered false false true true false false false false = true := by decide
example : article23Triggered false false false false true false false false = false := by decide
```

</details>

### [南京市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3)

索引公布日 2024-04-03，施行日 2024-04-15。

> 第三十三条　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。

[第 33 条 · 市人民代表大会会议议程内法规案的表决前撤回 · 查看 Lean 形式化](南京市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会会议议程内法规案的表决前撤回。提案人表决前要求撤回并说明理由，经主席团同意且向大会报告后，审议即行终止。 -/
def withdrawalTerminates
    (onAgenda beforeVote requested reasonGiven approved reported : Bool) : Bool :=
  onAgenda && beforeVote && requested && reasonGiven && approved && reported

theorem withdrawalWithoutReportDoesNotTerminate
    (onAgenda beforeVote requested reasonGiven approved : Bool) :
    withdrawalTerminates onAgenda beforeVote requested reasonGiven approved false = false := by
  simp [withdrawalTerminates]

example : withdrawalTerminates true true true true true true = true := by decide
example : withdrawalTerminates true true true true false true = false := by decide
```

</details>

> 第五十八条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。

[第 58 条 · 因重大分歧搁置或暂不付表决后的审议终止 · 查看 Lean 形式化](南京市制定地方性法规条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因重大分歧搁置或暂不付表决后的审议终止。对列入常委会会议审议的法规案，因重大分歧搁置满一年，或暂不付表决后满一年未再次列入议程审议，主任会议可决定终止审议并向常委会报告。 -/
def terminationPermitted (listed majorDisagreementShelving voteDeferred relisted : Bool)
    (shelvedFullYears deferredFullYears : Nat) : Bool :=
  listed && ((majorDisagreementShelving && decide (1 ≤ shelvedFullYears)) ||
    (voteDeferred && !relisted && decide (1 ≤ deferredFullYears)))

theorem noTerminationBeforeOneYearWithoutOtherGround
    (listed voteDeferred : Bool) (deferredFullYears : Nat) :
    terminationPermitted listed true voteDeferred true 0 deferredFullYears = false := by
  simp [terminationPermitted]

example : terminationPermitted true true false false 1 0 = true := by decide
example : terminationPermitted true false true false 0 1 = true := by decide
example : terminationPermitted true false true true 0 1 = false := by decide
```

</details>

### [南京市动物重大疫病免疫条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775)

索引公布日 2007-12-22。

> 第十二条　农村动物散养户饲养动物的强制免疫注射由村级防疫员负责。
> 村级防疫员应当在实施强制免疫注射后，按照规定对动物加施标识，发放动物免疫证明，并在强制免疫档案内进行记录。标识载明的信息应当与动物免疫证明、强制免疫档案一致。
> 动物散养户应当妥善保管动物免疫证明。村级防疫员应当定期向基层兽医机构移交强制免疫档案。

[第 12 条 · 档案、凭证和责任主体 · 查看 Lean 形式化](南京市动物重大疫病免疫条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案、凭证和责任主体。防疫员按规定记录并移交档案，标识证件档案一致，散养户妥善保管凭证。 -/
def animalImmunizationEvidence12 (villageOfficer markMatchesRecordAndCertificate periodicallyTransfersFile holderKeepsCertificate : Bool) : Bool := villageOfficer && markMatchesRecordAndCertificate && periodicallyTransfersFile && holderKeepsCertificate
theorem animalImmunizationEvidence12Positive : animalImmunizationEvidence12 true true true true = true := rfl
example : animalImmunizationEvidence12 true true true true = true := rfl
example : animalImmunizationEvidence12 true true false true = false := rfl
```

</details>

> 第二十九条　动物屠宰场应当建立查验标识和动物检疫证明屠宰动物的制度。禁止屠宰没有检疫证明和应当加施标识而没有标识的动物。

[第 29 条 · 查验行政条件 · 查看 Lean 形式化](南京市动物重大疫病免疫条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 查验行政条件。屠宰场查验检疫证明和应施标识，未通过不得屠宰。 -/
def animalVerificationGate29 (slaughterhouse quarantineCertificate markRequired markPresent : Bool) : Bool := slaughterhouse && quarantineCertificate && (!markRequired || markPresent)
theorem animalVerificationGate29Positive : animalVerificationGate29 true true true true = true := rfl
example : animalVerificationGate29 true true true true = true := rfl
example : animalVerificationGate29 true true true false = false := rfl
```

</details>

> 第三十九条　本条例自2008年3月1日起施行。

[第 39 条 · 施行日期 · 查看 Lean 形式化](南京市动物重大疫病免疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。用年月日编码表示原文施行起点 -/
def commencementDate : Nat := 20080301

def hasCommenced (date : Nat) : Bool :=
  decide (commencementDate ≤ date)

theorem commencementBoundary :
    hasCommenced 20080229 = false ∧ hasCommenced 20080301 = true := by
  decide

example : hasCommenced 20080302 = true := by decide
example : hasCommenced 20071222 = false := by decide
```

</details>

### [南京市华侨权益保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013)

索引公布日 2015-06-05，施行日 2015-07-01。

> 第九条　区、镇人民代表大会代表选举期间，原籍本市或者出国前居住地在本市的华侨在国内的，可以依法参加选举。

[第 9 条 · 区、镇人大代表选举 · 查看 Lean 形式化](南京市华侨权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区、镇人大代表选举。选举期间在国内的华侨，原籍或出国前居住地有一项在本市即可满足条文所列地域条件。 -/
def electionConditions (overseasChinese electionPeriod inChina localOrigin priorLocalResidence : Bool) : Prop :=
  overseasChinese = true ∧ electionPeriod = true ∧ inChina = true ∧
    (localOrigin = true ∨ priorLocalResidence = true)

theorem election_requires_domestic_presence_and_local_tie
    {c e d o r : Bool} (h : electionConditions c e d o r) :
    d = true ∧ (o = true ∨ r = true) :=
  h.2.2

example : electionConditions true true true false true := by unfold electionConditions; decide
example : ¬ electionConditions true true false true true := by unfold electionConditions; decide
```

</details>

> 第十二条　华侨依法继承或者接受遗产、遗赠和赠与财产，其占有、使用、收益和处分的权利受法律保护。

[第 12 条 · 全文 · 查看 Lean 形式化](南京市华侨权益保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。华侨依法取得遗产、遗赠、赠与财产，有权占有使用收益及处分。 -/
def overseasChinesePropertyRights12 (overseasChinese lawfulAcquisition inheritance legacy gift possession use income disposal : Bool) : Bool := overseasChinese && lawfulAcquisition && (inheritance || legacy || gift) && (possession || use || income || disposal)
theorem overseasChinesePropertyRights12Positive : overseasChinesePropertyRights12 true true false true false false false false true = true := rfl
example : overseasChinesePropertyRights12 true true false true false false false false true = true := rfl
example : overseasChinesePropertyRights12 true false false true false false false false true = false := rfl
```

</details>

> 第十四条　华侨对合法的私有房屋享有占有、使用、收益和处分的权利。
> 因公共利益需要征收华侨国有土地上房屋的，依法给予补偿。征收华侨集体土地上房屋的，按照当地集体经济组织成员标准给予补偿。
> 征收华侨房屋应当依法公告，书面通知所有权人，并与其签订补偿安置协议。书面通知无法有效送达或者送达后无法达成协议的，依照法律规定处理。

[第 14 条 · 华侨房屋征收 · 查看 Lean 形式化](南京市华侨权益保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 华侨房屋征收。书面通知无法有效送达，或者已送达但未能达成补偿安置协议时，转入条款列明的依法处理情形。 -/
def expropriationFallback (noticeDelivered agreementReached : Bool) : Prop :=
  noticeDelivered = false ∨ (noticeDelivered = true ∧ agreementReached = false)

theorem effective_notice_and_agreement_exclude_fallback :
    ¬ expropriationFallback true true := by
  unfold expropriationFallback
  decide

example : expropriationFallback false false := by unfold expropriationFallback; decide
example : expropriationFallback true false := by unfold expropriationFallback; decide
example : ¬ expropriationFallback true true := effective_notice_and_agreement_exclude_fallback
```

</details>

### [南京市南朝陵墓石刻保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f)

索引公布日 2025-12-09，施行日 2026-03-01。

> 第五条　市文化遗产保护传承工作协调机构统筹协调南朝陵墓石刻保护跨部门重大事项，研究解决保护工作中的重要问题。
> 南朝陵墓石刻保护工作中专业性较强的事项，应当经过专家咨询、论证。

[第 5 条 · 南朝陵墓石刻保护工作中专业性较强的事项 · 查看 Lean 形式化](南京市南朝陵墓石刻保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南朝陵墓石刻保护工作中专业性较强的事项。专业性较强的保护事项需要同时经过专家咨询和论证。 -/
def expertProcedureMet (specialized consulted evaluated : Bool) : Bool :=
  !specialized || (consulted && evaluated)

theorem specializedMatterRequiresBothSteps (consulted evaluated : Bool) :
    expertProcedureMet true consulted evaluated = true ↔
      consulted = true ∧ evaluated = true := by
  cases consulted <;> cases evaluated <;> decide

example : expertProcedureMet true true true = true := by decide
example : expertProcedureMet true true false = false := by decide
```

</details>

> 第九条　本市南朝时期的陵墓石刻区域应当依法划定为地下文物埋藏区。经考古发现的南朝陵墓石刻相关不可移动文物，应当依法及时核定公布为文物保护单位或者登记公布为未定级不可移动文物。

[第 9 条 · 经考古发现的南朝陵墓石刻相关不可移动文物 · 查看 Lean 形式化](南京市南朝陵墓石刻保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经考古发现的南朝陵墓石刻相关不可移动文物。须依法及时核定公布为文物保护单位，或者登记公布为未定级不可移动文物。 -/
def relicPublicationMet (timely protectedDesignationPublished uncategorizedRegistrationPublished : Bool) : Bool :=
  timely && (protectedDesignationPublished || uncategorizedRegistrationPublished)

theorem archaeologicalRelicPublicationPaths (timely designated registered : Bool) :
    relicPublicationMet timely designated registered = true ↔
      timely = true ∧ (designated = true ∨ registered = true) := by
  cases timely <;> cases designated <;> cases registered <;> decide

example : relicPublicationMet true false true = true := by decide
example : relicPublicationMet true false false = false := by decide
example : relicPublicationMet false true false = false := by decide
```

</details>

### [南京市商品交易市场管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971)

索引公布日 2020-12-11，施行日 2021-01-01。

> 第九条　新建、改建、扩建市场，将非市场改为市场或者市场改为其他用途、业态市场的，应当符合城市商业网点规划和市场基础设施建设标准的规定。

[第 9 条 · 规定所列的市场新建、改扩建及改用情形 · 查看 Lean 形式化](南京市商品交易市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规定所列的市场新建、改扩建及改用情形。同时核对商业网点规划与市场基础设施建设标准。 -/
def marketProjectPasses (commercialPlan infrastructureStandard : Bool) : Bool :=
  commercialPlan && infrastructureStandard

theorem marketProject_passes_iff (commercialPlan infrastructureStandard : Bool) :
    marketProjectPasses commercialPlan infrastructureStandard = true ↔
      commercialPlan = true ∧ infrastructureStandard = true := by
  cases commercialPlan <;> cases infrastructureStandard <;> decide

example : marketProjectPasses true true = true := rfl
example : marketProjectPasses true false = false := rfl
```

</details>

> 第二十五条　场内经营者不得经营法律、法规禁止经营的商品，不得从事法律、法规禁止的活动。

[第 25 条 · 全文 · 查看 Lean 形式化](南京市商品交易市场管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。场内经营者不得经营法定禁品或从事禁止活动。 -/
def marketTradeProhibition25 (marketVendor legallyProhibitedGoods legallyProhibitedActivity : Bool) : Bool := marketVendor && (legallyProhibitedGoods || legallyProhibitedActivity)
theorem marketTradeProhibition25Positive : marketTradeProhibition25 true false true = true := rfl
example : marketTradeProhibition25 true false true = true := rfl
example : marketTradeProhibition25 false false true = false := rfl
```

</details>

> 第三十三条　农副产品市场应当配备复秤台、售货台以及清洗、消毒、冷藏、污水杂物处理、给排水、公厕、防尘、防蝇、防鼠等卫生设施。

[第 33 条 · 全文 · 查看 Lean 形式化](南京市商品交易市场管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。农副产品市场须具备复秤售货、清洁冷藏、污水杂物处理及卫生防护设施。 -/
def produceMarketAmenities33 (produceMarket reweighingAndSales cleaningAndStorage wastewaterAndWaste sanitaryFacilities pestProtection : Bool) : Bool := produceMarket && reweighingAndSales && cleaningAndStorage && wastewaterAndWaste && sanitaryFacilities && pestProtection
theorem produceMarketAmenities33Positive : produceMarketAmenities33 true true true true true true = true := rfl
example : produceMarketAmenities33 true true true true true true = true := rfl
example : produceMarketAmenities33 true true false true true true = false := rfl
```

</details>

> 第四十一条　市场监管、农业农村、卫生健康等行政主管部门应当在市场内公布投诉举报电话和联系方式，接到举报、投诉后应当做好记录，及时调查处理，并按照规定答复举报、投诉人。

[第 41 条 · 主管部门接到市场内举报或投诉后的处理 · 查看 Lean 形式化](南京市商品交易市场管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门接到市场内举报或投诉后的处理。处理流程应包括记录、及时调查处理及按规定答复。 -/
def complaintHandlingPasses (recorded timelyInvestigation prescribedReply : Bool) : Bool :=
  recorded && timelyInvestigation && prescribedReply

theorem complaintHandling_requires_reply (recorded timelyInvestigation prescribedReply : Bool)
    (passed : complaintHandlingPasses recorded timelyInvestigation prescribedReply = true) :
    prescribedReply = true := by
  cases prescribedReply <;> simp [complaintHandlingPasses] at passed ⊢

example : complaintHandlingPasses true true true = true := rfl
example : complaintHandlingPasses true true false = false := rfl
```

</details>

### [南京市固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df)

索引公布日 2023-08-10，施行日 2023-10-01。

> 第三十一条　本市实行生活垃圾分类制度。生活垃圾应当按照可回收物、有害垃圾、厨余垃圾和其他垃圾进行分类投放、分类收集、分类运输、分类处理。从生活垃圾中分类并集中收集的有害垃圾，属于危险废物的，应当按照危险废物管理。
> 市、区人民政府和江北新区管理机构应当规范设置有害垃圾收集点和集中贮存点。

[第 31 条 · 生活垃圾中分类并集中收集的危险废物 · 查看 Lean 形式化](南京市固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾中分类并集中收集的危险废物。有害垃圾经分类并集中收集且属于危险废物时，适用危险废物管理。 -/
def hazardousWasteManagement (sortedHarmful centrallyCollected hazardousWaste : Bool) : Bool :=
  sortedHarmful && centrallyCollected && hazardousWaste

theorem collectedHazardousWasteManaged :
    hazardousWasteManagement true true true = true := by decide

example : hazardousWasteManagement true true false = false := by decide
example : hazardousWasteManagement true false true = false := by decide
```

</details>

> 第三十三条　生态环境、教育、科学技术、农业农村、卫生健康等实验室设立单位的行政主管部门，在各自职责范围内负责各级各类实验室产生的固体废物污染环境防治的监督管理，推动实验室固体废物分类收集、贮存、运输、利用、处置一体化服务体系建设，实现全过程信息化管理和无害化处置。
> 各级各类实验室及其设立单位应当建立实验室固体废物管理制度，并按照国家、地方等有关标准对实验室产生的废药剂、废试剂及其他固体废物进行管理。
> 实验室固体废物属于危险废物的，应当按照危险废物管理。

[第 33 条 · 行政监管及分类责任 · 查看 Lean 形式化](南京市固体废物污染环境防治条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政监管及分类责任。主管部门在职责内监督，实验室及设立单位执行标准、建立制度，危险废物按危废管理。 -/
def labWasteResponsibility33 (competentDepartment withinDuties oversight laboratoryOrSponsor wasteSystem compliesStandards hazardousWaste managedAsHazardous : Bool) : Bool := (competentDepartment && withinDuties && oversight) || (laboratoryOrSponsor && wasteSystem && compliesStandards && (!hazardousWaste || managedAsHazardous))
theorem labWasteResponsibility33Positive : labWasteResponsibility33 false false false true true true true true = true := rfl
example : labWasteResponsibility33 false false false true true true true true = true := rfl
example : labWasteResponsibility33 false false false true true true true false = false := rfl
```

</details>

> 第四十四条　本市禁止审批无法落实危险废物利用、处置途径的项目。严格控制无本地危险废物配套利用、处置能力的项目，严格控制危险废物转入本市进行贮存、填埋。

[第 44 条 · 第一句 · 查看 Lean 形式化](南京市固体废物污染环境防治条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句。对未落实危废利用或处置途径的项目禁止审批。 -/
def hazardousProjectApprovalBar44 (projectReviewed securedHazardWasteRecovery securedHazardWasteDisposal : Bool) : Bool := projectReviewed && !securedHazardWasteRecovery && !securedHazardWasteDisposal
theorem hazardousProjectApprovalBar44Positive : hazardousProjectApprovalBar44 true false false = true := rfl
example : hazardousProjectApprovalBar44 true false false = true := rfl
example : hazardousProjectApprovalBar44 true false true = false := rfl
```

</details>

> 第四十九条　产生、收集、贮存、利用、处置危险废物的单位应当建设符合规定和标准的危险废物贮存设施或者设置贮存场所，根据危险废物的种类和特性在贮存设施或者贮存场所内分类贮存。贮存设施中不相容的危险废物存放区域之间应当采用有效隔离措施进行分区。

[第 49 条 · 危险废物贮存设施内的不相容废物存放区域 · 查看 Lean 形式化](南京市固体废物污染环境防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险废物贮存设施内的不相容废物存放区域。在贮存设施中，不相容危险废物的存放区域之间须采用有效隔离措施。 -/
def requiresEffectiveIsolation (inStorageFacility incompatible : Bool) : Bool :=
  inStorageFacility && incompatible

theorem incompatibleFacilityAreasRequireIsolation :
    requiresEffectiveIsolation true true = true := by decide

example : requiresEffectiveIsolation true false = false := by decide
example : requiresEffectiveIsolation false true = false := by decide
```

</details>

### [南京市国土空间规划条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d)

索引公布日 2022-12-02，施行日 2023-01-01。

> 第二十五条　在城镇开发边界外进行企业、设施以及村民住宅的建设，应当符合镇（街）国土空间总体规划和村庄规划。
> 规划发展类村庄优先使用原有宅基地和村内空闲土地，可以新增建设用地，优化建设用地布局，但不得超过国土空间总体规划确定的建设用地规模。
> 非规划发展类村庄应当进行建设控制。属于搬迁撤并类村庄的，纳入搬迁复垦范围，除改善环境和满足基本生活服务外，不得新建建设项目。

[第 25 条 · 城镇开发边界外规划发展类村庄新增建设用地 · 查看 Lean 形式化](南京市国土空间规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇开发边界外规划发展类村庄新增建设用地。新增建设用地受总体规划确定的规模约束。 -/
def developmentVillageLandCheck (townPlan villagePlan : Bool)
    (resultingArea plannedLimit : Nat) : Bool :=
  townPlan && villagePlan && decide (resultingArea ≤ plannedLimit)

theorem developmentVillageWithinPlan (resultingArea plannedLimit : Nat)
    (h : resultingArea ≤ plannedLimit) :
    developmentVillageLandCheck true true resultingArea plannedLimit = true := by
  simp [developmentVillageLandCheck, h]

example : developmentVillageLandCheck true true 10 10 = true := by decide
example : developmentVillageLandCheck true true 11 10 = false := by decide
example : developmentVillageLandCheck true false 9 10 = false := by decide
```

</details>

> 第五十二条　区人民政府、江北新区管理机构、镇人民政府、街道办事处负责辖区内违法用地管控工作，及时发现、制止并依法处置各类违反国土空间规划的违法用地行为；对符合国土空间规划，但未取得合法用地手续动工建设的违法用地行为，应当责令当事人停止建设。
> 规划和自然资源、农业农村等行政主管部门依法负责违法用地的查处工作。

[第 52 条 · 符合国土空间规划但未依法办理用地手续的建设 · 查看 Lean 形式化](南京市国土空间规划条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合国土空间规划但未依法办理用地手续的建设。在符合规划、欠缺合法用地手续且已动工的情形，应当责令停止建设。 -/
def mustOrderConstructionStopped
    (conformsToPlan hasLawfulLandProcedures startedBuilding : Bool) : Bool :=
  conformsToPlan && !hasLawfulLandProcedures && startedBuilding

theorem stopForUnauthorizedCommencement :
    mustOrderConstructionStopped true false true = true := by decide

example : mustOrderConstructionStopped true false true = true := by decide
example : mustOrderConstructionStopped true true true = false := by decide
example : mustOrderConstructionStopped true false false = false := by decide
```

</details>

### [南京市国家公祭保障条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7)

索引公布日 2018-11-29，施行日 2018-12-13。

> 第十五条　本市广播、电视、报纸等媒体在国家公祭日当天应当停止刊播一切娱乐性报道或者节目。
> 本市报纸应当按照要求以黑色封面刊登国家公祭活动相关内容。

[第 15 条 · 国家公祭日的本市媒体 · 查看 Lean 形式化](南京市国家公祭保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家公祭日的本市媒体。本市媒体在国家公祭日停刊停播娱乐性报道或者节目，本市报纸另有黑色封面刊登义务。 -/
def entertainmentPause (localMedia memorialDay : Bool) : Bool :=
  localMedia && memorialDay

def blackCoverDuty (localNewspaper memorialDay : Bool) : Bool :=
  localNewspaper && memorialDay

theorem local_newspaper_memorial_day (memorialDay : Bool) (h : memorialDay = true) :
    entertainmentPause true memorialDay = true ∧ blackCoverDuty true memorialDay = true := by
  subst memorialDay
  decide

example : entertainmentPause true true = true := by decide
example : entertainmentPause true false = false := by decide
example : blackCoverDuty false true = false := by decide
```

</details>

> 第十七条　侵华日军南京大屠杀遇难同胞纪念馆是悼念南京大屠杀死难者和所有在日本帝国主义侵华战争期间惨遭日本侵略者杀戮的死难者的永久性纪念设施。

[第 17 条 · 全文 · 查看 Lean 形式化](南京市国家公祭保障条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。纪念馆是纪念南京大屠杀及侵华战争期间死难者的永久设施。 -/
def permanentMemorialPurpose17 (nanjingMassacreMemorial commemoratesMassacreVictims commemoratesWartimeVictims : Bool) : Bool := nanjingMassacreMemorial && (commemoratesMassacreVictims || commemoratesWartimeVictims)
theorem permanentMemorialPurpose17Positive : permanentMemorialPurpose17 true false true = true := rfl
example : permanentMemorialPurpose17 true false true = true := rfl
example : permanentMemorialPurpose17 false false true = false := rfl
```

</details>

> 第二十四条　集体组织参观国家公祭设施时，带队人员应当事先对成员进行礼仪规范的宣讲教育，参观人员应当遵守相关行为规范。

[第 24 条 · 集体组织参观国家公祭设施的带队人员 · 查看 Lean 形式化](南京市国家公祭保障条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体组织参观国家公祭设施的带队人员。带队人员须事先向成员宣讲礼仪规范。 -/
def visitBriefingCompliant (groupVisit briefedBeforeVisit : Bool) : Bool :=
  !groupVisit || briefedBeforeVisit

theorem late_briefing_incomplete (groupVisit : Bool) (h : groupVisit = true) :
    visitBriefingCompliant groupVisit false = false := by
  subst groupVisit
  decide

example : visitBriefingCompliant true true = true := by decide
example : visitBriefingCompliant true false = false := by decide
example : visitBriefingCompliant false false = true := by decide
```

</details>

> 第二十九条　禁止在国家公祭设施、抗战遗址和抗战纪念馆等地使用具有日本军国主义象征意义的军服、旗帜、图标或者相关道具，拍照、录制视频或者通过网络对上述行为公开传播。

[第 29 条 · 禁止行为 · 查看 Lean 形式化](南京市国家公祭保障条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止行为。公祭设施及抗战纪念场所禁止列举军国主义象征行为和相关公开传播。 -/
def memorialSymbolUseBan29 (protectedMemorialOrSite militaristSymbol use photographing recording publicOnlineDissemination : Bool) : Bool := protectedMemorialOrSite && militaristSymbol && (use || photographing || recording || publicOnlineDissemination)
theorem memorialSymbolUseBan29Positive : memorialSymbolUseBan29 true true false false false true = true := rfl
example : memorialSymbolUseBan29 true true false false false true = true := rfl
example : memorialSymbolUseBan29 false true false false false true = false := rfl
```

</details>

### [南京市地下文物保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289)

索引公布日 2018-12-29，施行日 2019-03-01。

> 第八条　符合本条例第七条第一款规定的河道、堤防、水库、铁路、轨道交通、道路等重要基础设施的建设项目用地，经相关文物行政主管部门同意，可以先进行考古调查，再确定可能埋藏地下文物的具体勘探范围。

[第 8 条 · 重要基础设施建设项目用地先行考古调查 · 查看 Lean 形式化](南京市地下文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要基础设施建设项目用地先行考古调查。适用第七条第一款的重大基础设施用地经有关文物行政主管部门同意，可以先调查后确定勘探范围。 -/
def surveyFirst (coveredByArticle7 importantInfrastructure authorityConsents : Bool) : Prop :=
  coveredByArticle7 = true ∧ importantInfrastructure = true ∧ authorityConsents = true

theorem surveyFirst_iff (coveredByArticle7 importantInfrastructure authorityConsents : Bool) :
    surveyFirst coveredByArticle7 importantInfrastructure authorityConsents ↔
      coveredByArticle7 = true ∧ importantInfrastructure = true ∧ authorityConsents = true := Iff.rfl

example : surveyFirst true true true := ⟨rfl, rfl, rfl⟩
example : ¬ surveyFirst true true false := by
  intro permitted
  cases permitted.2.2
```

</details>

> 第十一条　本条例第七条第一款规定之外的建设项目用地，鼓励建设单位在施工前依法向文物行政主管部门申请考古调查、勘探。
> 前款规定的建设项目用地未申请考古调查、勘探的，建设单位应当在施工前制定地下文物保护预案。

[第 11 条 · 第十一条第二款的施工前预案义务 · 查看 Lean 形式化](南京市地下文物保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条第二款的施工前预案义务。第七条第一款范围之外的项目未申请考古调查、勘探时，建设单位应当在施工前制定地下文物保护预案。 -/
def requiresProtectionPlan (coveredByArticle7 appliedForArchaeology : Bool) : Prop :=
  coveredByArticle7 = false ∧ appliedForArchaeology = false

theorem requiresProtectionPlan_iff (coveredByArticle7 appliedForArchaeology : Bool) :
    requiresProtectionPlan coveredByArticle7 appliedForArchaeology ↔
      coveredByArticle7 = false ∧ appliedForArchaeology = false := Iff.rfl

example : requiresProtectionPlan false false := ⟨rfl, rfl⟩
example : ¬ requiresProtectionPlan false true := by
  intro required
  cases required.2
```

</details>

### [南京市地名管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a)

索引公布日 2012-01-30。

> 第十七条　城镇路、街、巷名，具有重大纪念意义的地名，以及列入非物质文化遗产地名保护名录的地名不得有偿冠名。
> 地名有偿冠名适用于广场、桥梁、闸坝和隧道等。

[第 17 条 · 有偿冠名禁止范围 · 查看 Lean 形式化](南京市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有偿冠名禁止范围。城镇路街巷、重大纪念意义地名和列入非物质文化遗产地名保护名录的地名，任一情形即禁止有偿冠名。 -/
def paidNamingProhibited (urbanStreetName commemorative protectedIntangibleName : Bool) : Bool :=
  urbanStreetName || commemorative || protectedIntangibleName

theorem paidNamingProhibitedOfListedGround (s c p : Bool)
    (h : s = true ∨ c = true ∨ p = true) :
    paidNamingProhibited s c p = true := by
  rcases h with h | h | h <;> simp [paidNamingProhibited, h]

example : paidNamingProhibited false false true = true := by decide
example : paidNamingProhibited false false false = false := by decide
```

</details>

> 第三十七条　建设部门在城市建设改造中，需要对历史地名保护名录中涉及的地理实体拆除或者迁移的，应当会同地名主管部门制订地名保护方案。

[第 37 条 · 建设改造中的历史地名保护 · 查看 Lean 形式化](南京市地名管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设改造中的历史地名保护。城市建设改造中需要拆除或迁移保护名录所涉地理实体时，建设部门应会同地名主管部门制订保护方案。 -/
def jointProtectionPlanRequired
    (urbanRedevelopment listedEntity demolitionRequired relocationRequired : Bool) : Bool :=
  urbanRedevelopment && listedEntity && (demolitionRequired || relocationRequired)

theorem jointProtectionPlanRequiredForRelocation (demolitionRequired : Bool) :
    jointProtectionPlanRequired true true demolitionRequired true = true := by
  simp [jointProtectionPlanRequired]

example : jointProtectionPlanRequired true true true false = true := by decide
example : jointProtectionPlanRequired true false true true = false := by decide
```

</details>

### [南京市城乡居民最低生活保障条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77)

索引公布日 2010-12-09。

> 第十四条　最低生活保障金数额应当按照其家庭人均收入低于当地最低生活保障标准之间的差额确定。对高龄老人、残疾人、大重病患者等有特殊困难的最低生活保障对象，应当适当上浮其保障标准或者给予特殊照顾。

[第 14 条 · 低保基础金额 · 查看 Lean 形式化](南京市城乡居民最低生活保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低保基础金额。以标准减去家庭人均收入确定基础金额。 -/
def baseAllowance (standard income : Nat) : Nat :=
  standard - income

theorem income_add_base_allowance {standard income : Nat} (h : income ≤ standard) :
    income + baseAllowance standard income = standard := by
  unfold baseAllowance
  omega

example : baseAllowance 800 600 = 200 := by decide
example : baseAllowance 800 600 ≠ 201 := by decide
```

</details>

> 第十五条　享受最低生活保障待遇的家庭，家庭成员中有在法定就业年龄段内有劳动能力但尚未就业的人员，应当参加劳动和社会保障部门举办的就业培训，接受推荐就业或者自谋就业；参加所在社区组织的公益性劳动。

[第 15 条 · 低保家庭成员的就业义务 · 查看 Lean 形式化](南京市城乡居民最低生活保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低保家庭成员的就业义务。家庭享受低保且成员处于法定就业年龄、有劳动能力、尚未就业时，适用本条的义务。 -/
def employmentDutiesApply (householdCovered workingAge able unemployed : Bool) : Prop :=
  householdCovered = true ∧ workingAge = true ∧ able = true ∧ unemployed = true

theorem employed_member_excluded {covered age able : Bool} :
    ¬ employmentDutiesApply covered age able false := by
  simp [employmentDutiesApply]

example : employmentDutiesApply true true true true := by
  unfold employmentDutiesApply
  decide
example : ¬ employmentDutiesApply true true true false := by
  unfold employmentDutiesApply
  decide
```

</details>

### [南京市城市数字治理若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475)

索引公布日 2025-02-05，施行日 2025-05-01。

> 第二十二条　市数据主管部门应当会同有关部门推动建设全市统一的“我的南京”系列门户。除法律、法规另有规定外，公共管理和服务机构应当按照规定整合各类政务应用，依托统建类门户进行同源管理、同源发布。

[第 22 条 · 第二句所规定的政务应用整合和门户管理发布 · 查看 Lean 形式化](南京市城市数字治理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句所规定的政务应用整合和门户管理发布。公共管理和服务机构适用按规定整合政务应用并依托统建类门户同源管理、同源发布的义务，但法律、法规另有规定时除外。 -/
def portalIntegrationRequired (publicInstitution otherLegalRule : Bool) : Bool :=
  publicInstitution && !otherLegalRule

theorem portalExceptionDisplacesIntegration (publicInstitution : Bool) :
    portalIntegrationRequired publicInstitution true = false := by
  cases publicInstitution <;> decide

example : portalIntegrationRequired true false = true := by decide
example : portalIntegrationRequired false false = false := by decide
```

</details>

> 第二十六条　市、区人民政府和江北新区管理机构应当创新监管理念和方法，实施包容审慎监管，对探索城市数字治理工作中出现失误或者偏差的有关部门及其工作人员，符合规定条件且勤勉尽责、未牟取私利的，依法予以免责或者减轻责任。

[第 26 条 · 探索城市数字治理中出现失误或偏差的免责或减责条件 · 查看 Lean 形式化](南京市城市数字治理若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探索城市数字治理中出现失误或偏差的免责或减责条件。有关部门或工作人员在探索城市数字治理工作中出现失误或偏差，且符合规定条件、勤勉尽责、未牟取私利时，依法免责或者减轻责任。 -/
def qualifiesForRelief (explorationError requiredConditions diligent privateGain : Bool) : Bool :=
  explorationError && requiredConditions && diligent && !privateGain

theorem privateGainPrecludesRelief :
    qualifiesForRelief true true true true = false := by decide

example : qualifiesForRelief true true true false = true := by decide
example : qualifiesForRelief true true false false = false := by decide
```

</details>

### [南京市城市治理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9)

索引公布日 2012-12-10。

> 第七十二条　城市管理相关部门依法实施行政执法，当事人应当予以配合。城市管理相关部门应当根据违法行为的不同性质和危害后果，采取与达到行政目的相适应的行政执法方式，优先采用教育、劝诫、疏导等手段。当事人违法情节轻微，经教育后自觉履行法定义务，并且未造成危害后果的，可以不采取行政强制措施、不实施行政处罚。

[第 72 条 · 轻微违法的行政执法 · 查看 Lean 形式化](南京市城市治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违法的行政执法。违法情节轻微、经教育后自觉履行法定义务且未造成危害后果时，可以不采取行政强制措施、不实施行政处罚。 -/
def mayOmitCoercionAndPenalty (minor voluntarilyCompliedAfterEducation harm : Bool) : Bool :=
  minor && voluntarilyCompliedAfterEducation && !harm

theorem harm_blocks_discretion (minor complied : Bool) :
    mayOmitCoercionAndPenalty minor complied true = false := by
  cases minor <;> cases complied <;> decide

example : mayOmitCoercionAndPenalty true true false = true := by decide
example : mayOmitCoercionAndPenalty true false false = false := by decide
```

</details>

> 第八十三条　城市管理相关部门及其工作人员的执法行为存在过错，致使公共利益或者公民、法人、其他组织的合法权益受到严重损害，造成恶劣社会影响的，城市管理相关部门及其工作人员应当通过报纸、电视、广播、网络等媒体公开道歉。

[第 83 条 · 执法过错引起的公开道歉 · 查看 Lean 形式化](南京市城市治理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法过错引起的公开道歉。执法过错致使公共利益或者有关主体的合法权益受到严重损害，并造成恶劣社会影响时，应通过媒体公开道歉。 -/
def mustApologizeThroughMedia
    (enforcementFault seriousPublicHarmCaused seriousRightsHarmCaused adverseSocialImpact : Bool) : Bool :=
  enforcementFault && (seriousPublicHarmCaused || seriousRightsHarmCaused) && adverseSocialImpact

theorem public_interest_harm_suffices (rightsHarm : Bool) :
    mustApologizeThroughMedia true true rightsHarm true = true := by
  cases rightsHarm <;> decide

example : mustApologizeThroughMedia true false true true = true := by decide
example : mustApologizeThroughMedia true true true false = false := by decide
```

</details>

### [南京市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e)

索引公布日 2018-08-13，施行日 2018-09-01。

> 第十六条　建设工程项目附属绿化工程应当与主体工程统一安排施工，在不迟于主体工程建成后的第一个绿化季节完成。建设工程项目附属绿化工程建设费用纳入建设工程项目总投资。
> 居住区建设工程项目分期建设的，其附属绿化工程的建设时序，根据规划条件，作为国有土地使用权出让合同或者划拨土地条件的内容应当予以明确。居住区建设工程项目附属绿化用地的面积和位置应当在房屋买卖合同中予以明示。

[第 16 条 · 建设工程项目附属绿化工程的施工安排与完工期限 · 查看 Lean 形式化](南京市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程项目附属绿化工程的施工安排与完工期限。附属绿化工程与主体工程统一安排施工，最迟在主体工程建成后的第一个绿化季节完成。 -/
def ancillaryGreeningSchedule (coordinated : Bool)
    (completionSeason firstGreeningSeason : Nat) : Prop :=
  coordinated = true ∧ completionSeason ≤ firstGreeningSeason

theorem ancillaryGreeningAtFirstSeason (season : Nat) :
    ancillaryGreeningSchedule true season season :=
  ⟨rfl, Nat.le_refl _⟩

example : ancillaryGreeningSchedule true 3 4 := by
  unfold ancillaryGreeningSchedule
  decide

example : ¬ ancillaryGreeningSchedule true 5 4 := by
  unfold ancillaryGreeningSchedule
  decide

example : ¬ ancillaryGreeningSchedule false 4 4 := by
  unfold ancillaryGreeningSchedule
  decide
```

</details>

> 第三十八条　除抢险救灾外，大修剪、移植或者砍伐城市树木，大修剪、移植古树名木以及临时占用城市绿地的，施工单位应当在现场显著位置设立公示牌进行公示。公示期自施工之日起至完工之日止。公示牌应当注明批准机关、批准项目、批准期限、施工单位、施工负责人及监督电话等。

[第 38 条 · 第38条所列施工的现场公示义务 · 查看 Lean 形式化](南京市城市绿化条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第38条所列施工的现场公示义务。对列举的树木处理及临时占用绿地施工设置现场公示牌，抢险救灾除外。 -/
inductive GreeningWork
  | urbanTreeMajorPruning | urbanTreeTransplant | urbanTreeFelling
  | heritageTreeMajorPruning | heritageTreeTransplant | temporaryGreenSpaceUse | other

def greeningWorkRequiresNotice (work : GreeningWork) (emergency : Bool) : Bool :=
  match work with
  | .other => false
  | _ => !emergency

theorem emergencyWorkExemptFromNotice (work : GreeningWork) :
    greeningWorkRequiresNotice work true = false := by
  cases work <;> rfl

example : greeningWorkRequiresNotice .temporaryGreenSpaceUse false = true := rfl

example : greeningWorkRequiresNotice .urbanTreeTransplant true = false := rfl

example : greeningWorkRequiresNotice .other false = false := rfl
```

</details>

### [南京市城市道路设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456)

索引公布日 2017-07-27，施行日 2017-10-01。

> 第八条　下列建设工程因施工需要临时占用城市道路设施的，建设单位和个人应当持建设工程规划许可证，向城市道路设施行政主管部门申请办理临时占用城市道路设施手续：
> （一）新建、改建、扩建的市政工程；
> （二）新建、改建、扩建的沿街房屋建筑；
> （三）超出挖掘批准范围的挖掘工程。

[第 8 条 · 施工临时占用手续 · 查看 Lean 形式化](南京市城市道路设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工临时占用手续。三类建设工程因施工需要临时占用城市道路设施时，建设单位和个人应持建设工程规划许可证申请办理手续。 -/
inductive RoadWorks where
  | municipalNewAlteredOrExpanded
  | roadsideBuildingNewAlteredOrExpanded
  | excavationBeyondApprovedScope
  | other

def temporaryOccupancyPlanningPermitRequired (work : RoadWorks)
    (constructionNeedsTemporaryOccupancy : Bool) : Bool :=
  constructionNeedsTemporaryOccupancy &&
    match work with
    | .municipalNewAlteredOrExpanded | .roadsideBuildingNewAlteredOrExpanded
    | .excavationBeyondApprovedScope => true
    | .other => false

theorem works_occupancy_permit (work : RoadWorks) (needsOccupancy : Bool) :
    temporaryOccupancyPlanningPermitRequired work needsOccupancy = true ↔
      needsOccupancy = true ∧ (work = .municipalNewAlteredOrExpanded ∨
        work = .roadsideBuildingNewAlteredOrExpanded ∨ work = .excavationBeyondApprovedScope) := by
  cases work <;> cases needsOccupancy <;> simp [temporaryOccupancyPlanningPermitRequired]

example : temporaryOccupancyPlanningPermitRequired .excavationBeyondApprovedScope true = true := rfl
example : temporaryOccupancyPlanningPermitRequired .roadsideBuildingNewAlteredOrExpanded false = false := rfl
example : temporaryOccupancyPlanningPermitRequired .other true = false := rfl
```

</details>

> 第二十五条　住宅小区建设、房地产开发需征用城市道路设施的，建设单位应当补足同等面积道路，无法补足道路面积的，应当向城市道路设施行政主管部门缴纳补偿费用。

[第 25 条 · 道路面积补足和费用补偿 · 查看 Lean 形式化](南京市城市道路设施管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路面积补足和费用补偿。住宅小区建设或房地产开发需征用城市道路设施时，建设单位应补足同等道路面积，无法补足时应缴纳补偿费用。 -/
inductive RoadAreaObligation where
  | replaceEquivalentArea
  | payCompensation
  deriving DecidableEq

def roadAreaObligation (residentialConstruction realEstateDevelopment
    needsRoadFacilities canReplaceEquivalentArea : Bool) : Option RoadAreaObligation :=
  if (residentialConstruction || realEstateDevelopment) && needsRoadFacilities then
    if canReplaceEquivalentArea then some .replaceEquivalentArea else some .payCompensation
  else none

theorem road_area_compensation (residential development requisition replacement : Bool) :
    roadAreaObligation residential development requisition replacement = some .payCompensation ↔
      (residential = true ∨ development = true) ∧ requisition = true ∧ replacement = false := by
  cases residential <;> cases development <;> cases requisition <;> cases replacement <;>
    simp [roadAreaObligation]

example : roadAreaObligation false true true false = some .payCompensation := rfl
example : roadAreaObligation true false true true = some .replaceEquivalentArea := rfl
example : roadAreaObligation true false false false = none := rfl
```

</details>

> 第三十条　违反本条例第十六条第一款、第二十三条第二款规定的，责令停工，并处以挖掘修复费一至三倍的罚款，但最高不超过二万元。

[第 30 条 · 全文 · 查看 Lean 形式化](南京市城市道路设施管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。责令停工并处挖掘修复费一至三倍罚款，最高两万元。 -/
def roadRepairPenaltyRange30 (violates16_1 violates23_2 : Bool) (repairFee : Nat) : Option (Nat × Nat) :=
  if violates16_1 || violates23_2 then some (min 20000 repairFee, min 20000 (3 * repairFee))
  else none
theorem roadRepairPenalty30 : roadRepairPenaltyRange30 true false 9000 = some (9000, 20000) := by decide
example : roadRepairPenaltyRange30 false true 1000 = some (1000, 3000) := by decide
example : roadRepairPenaltyRange30 false false 1000 = none := by decide
```

</details>

### [南京市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十六条　新建、改建、扩建排放重点大气污染物的建设项目，建设单位应当在报批生态环境影响报告书、生态环境影响报告表前，按照规定向生态环境主管部门申请取得重点大气污染物排放总量指标。生态环境主管部门按照减量替代、总量控制的原则核定重点大气污染物排放总量指标。
> 通过减量替代获得重点大气污染物排放总量指标的建设项目，在替代的排放量未削减完成前，不得投入运行。

[第 16 条 · 第二款 · 查看 Lean 形式化](南京市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。通过减量替代获得排放总量指标且替代排放量尚未削减完成时，不得投入运行 -/
def runningBar (obtainedThroughReplacement reductionCompleted : Bool) : Bool :=
  obtainedThroughReplacement && !reductionCompleted

theorem reductionCompletionLiftsRunningBar :
    runningBar true true = false := rfl

example : runningBar true false = true := rfl
example : runningBar false false = false := rfl
```

</details>

> 第五十八条　违反本条例第五十四条、第五十六条规定，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。

[第 58 条 · 按日连续处罚的复查触发条件 · 查看 Lean 形式化](南京市大气污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按日连续处罚的复查触发条件。违反第五十四条或第五十六条并已受罚款及责令改正，复查发现继续违法、拒不改正、拒绝复查或阻挠复查之一时，可以按日连续处罚 -/
def dailyPenaltyOption
    (coveredViolation fined orderedToCorrect continuesViolation refusesCorrection
      refusesInspection obstructsInspection : Bool) : Bool :=
  coveredViolation && fined && orderedToCorrect &&
    (continuesViolation || refusesCorrection || refusesInspection || obstructsInspection)

theorem obstructionTriggersDailyPenaltyOption (continues refuses rejects : Bool) :
    dailyPenaltyOption true true true continues refuses rejects true = true := by
  cases continues <;> cases refuses <;> cases rejects <;> rfl

example : dailyPenaltyOption true true true false false true false = true := rfl
example : dailyPenaltyOption true true false true false false true = false := rfl
```

</details>

### [南京市夫子庙秦淮风光带风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a)

索引公布日 2020-12-11，施行日 2021-01-01。

> 第二十三条　风景名胜区内用于游览观光经营服务的车辆、船舶，应当根据风景名胜区总体规划实行总量控制，车辆、船舶应当具有风景名胜区特色，使用清洁能源，并保持运行安全和整洁美观。

[第 23 条 · 风景名胜区游览观光经营车辆和船舶 · 查看 Lean 形式化](南京市夫子庙秦淮风光带风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区游览观光经营车辆和船舶。按总体规划实行总量控制，并满足景区特色、清洁能源、运行安全和整洁美观要求 -/
def article23Compliant (withinPlanQuota localCharacter cleanEnergy safeOperation tidyAppearance : Bool) : Bool :=
  withinPlanQuota && localCharacter && cleanEnergy && safeOperation && tidyAppearance

theorem article23_uncleanEnergyFails (quota character safe tidy : Bool) :
    article23Compliant quota character false safe tidy = false := by
  cases quota <;> cases character <;> rfl

example : article23Compliant true true true true true = true := by decide
example : article23Compliant false true true true true = false := by decide
```

</details>

> 第二十五条　利用风景名胜区自然资源、历史文化资源、公共资源开展水上游览、景区接驳、主题演出、智慧零售等交通和服务项目的，由风景名胜区管理机构依照相关法律、法规和规划，采用招标等公平竞争方式确定经营者。风景名胜区管理机构应当与经营者签订合同，依法确定各自权利义务。

[第 25 条 · 使用景区资源开展的交通和服务项目 · 查看 Lean 形式化](南京市夫子庙秦淮风光带风景名胜区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用景区资源开展的交通和服务项目。景区管理机构依法依规划通过公平竞争确定经营者，并签合同依法确定双方权利义务 -/
def article25Compliant (followsLawAndPlan fairSelection signedContract lawfulRightsAndDuties : Bool) : Bool :=
  followsLawAndPlan && fairSelection && signedContract && lawfulRightsAndDuties

theorem article25_contractRequired (law planTerms : Bool) :
    article25Compliant law true false planTerms = false := by
  cases law <;> rfl

example : article25Compliant true true true true = true := by decide
example : article25Compliant true false true true = false := by decide
```

</details>

### [南京市奖励和保护见义勇为人员条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f)

索引公布日 2016-10-21。

> 第十七条　市、区人民政府应当根据见义勇为人员的表现和贡献，给予下列单项或者多项奖励，同时发给一定数额的奖金：
> （一）嘉奖；
> （二）记功；
> （三）授予荣誉称号；
> （四）其他奖励。

[第 17 条 · 市、区人民政府给予见义勇为人员的奖励组合 · 查看 Lean 形式化](南京市奖励和保护见义勇为人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区人民政府给予见义勇为人员的奖励组合。按表现和贡献给予所列奖励中的一项或多项，并同时发给奖金。 -/
def validRewardPackage (commendation merit honoraryTitle otherReward bonus : Bool) : Bool :=
  (commendation || merit || honoraryTitle || otherReward) && bonus

theorem bonusAloneInsufficient (bonus : Bool) :
    validRewardPackage false false false false bonus = false := by
  cases bonus <;> rfl

example : validRewardPackage true false false false true = true := by decide
example : validRewardPackage true false true false false = false := by decide
```

</details>

> 第三十二条　获得荣誉称号的见义勇为人员，享受免费游览公园、公共景区的优待。
> 获得市级以上荣誉称号的见义勇为人员，享受免费乘坐公交、地铁、轮渡等公共交通的优待。
> 获得市级以上荣誉称号的非本市户籍见义勇为人员自愿申请在本市落户的，由公安机关按照落户的有关规定办理。

[第 32 条 · 见义勇为荣誉称号获得者的免费优待和落户办理 · 查看 Lean 形式化](南京市奖励和保护见义勇为人员条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 见义勇为荣誉称号获得者的免费优待和落户办理。获得荣誉称号可免费游览公园和公共景区。市级以上称号另可免费乘公共交通。市级以上称号获得者为非本市户籍且自愿申请时，按有关规定办理落户。 -/
inductive BraveryTitle where
  | none
  | belowCity
  | cityOrHigher

def freeScenicVisits (title : BraveryTitle) : Bool :=
  match title with
  | .none => false
  | _ => true

def freePublicTransit (title : BraveryTitle) : Bool :=
  match title with
  | .cityOrHigher => true
  | _ => false

def settlementProcessing (title : BraveryTitle) (nonlocalHukou voluntaryApplication : Bool) :
    Bool :=
  freePublicTransit title && nonlocalHukou && voluntaryApplication

theorem noSettlementProcessingWithoutCityTitle (nonlocalHukou voluntaryApplication : Bool) :
    settlementProcessing .belowCity nonlocalHukou voluntaryApplication = false := by
  rfl

example : settlementProcessing .cityOrHigher true true = true := by decide
example : settlementProcessing .cityOrHigher false true = false := by decide
example : freeScenicVisits .belowCity = true ∧ freePublicTransit .belowCity = false := by decide
```

</details>

### [南京市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1)

索引公布日 2024-12-12，施行日 2025-01-01。

> 第七条　本市建立法规政策男女平等评估机制，开展法规政策男女平等评估工作。
> 有关机关制定或者修改地方性法规、规章和其他规范性文件，应当听取同级妇女联合会意见，按照规定开展男女平等评估。

[第 7 条 · 地方性法规、规章和其他规范性文件的制定或修改 · 查看 Lean 形式化](南京市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规、规章和其他规范性文件的制定或修改。有关机关办理所列文件的制定或修改时，须听取同级妇女联合会意见，并按规定开展男女平等评估。 -/
inductive PolicyInstrument where
  | localRegulation | governmentRule | otherNormativeDocument | other
  deriving DecidableEq

def equalityProcedureTriggered (instrument : PolicyInstrument)
    (draftingOrAmending : Bool) : Bool :=
  draftingOrAmending && decide (instrument ≠ .other)

def equalityProcedureSatisfied (instrument : PolicyInstrument)
    (draftingOrAmending consultedPeerFederation conductedRequiredAssessment : Bool) : Bool :=
  !(equalityProcedureTriggered instrument draftingOrAmending) ||
    (consultedPeerFederation && conductedRequiredAssessment)

theorem ruleDraftNeedsAssessmentEvenAfterConsultation (assessment : Bool) :
    equalityProcedureSatisfied .governmentRule true true assessment = assessment := by
  cases assessment <;> decide

example : equalityProcedureSatisfied .localRegulation true true true = true := by decide
example : equalityProcedureSatisfied .otherNormativeDocument true true false = false := by decide
```

</details>

> 第十条　本市各级人民代表大会代表候选人中，妇女所占比例应当高于省规定标准。市、区人民代表大会常务委员会组成人员以及镇人民代表大会主席团组成人员中，应当有适当数量的女性。
> 在提名推荐、协商确定政协委员建议名单时，保障有一定比例的女性。

[第 10 条 · 本市各级人民代表大会代表候选人中的妇女比例 · 查看 Lean 形式化](南京市妇女权益保障条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市各级人民代表大会代表候选人中的妇女比例。候选人中的妇女比例须严格高于省规定标准。以有效候选人数及有效分数表示省定标准，并以交叉相乘作精确比较。 -/
def candidateWomenShareAboveStandard
    (women total standardNumerator standardDenominator : Nat) : Bool :=
  decide (0 < total ∧ women ≤ total ∧ 0 < standardDenominator ∧
    standardNumerator ≤ standardDenominator ∧ total * standardNumerator < women * standardDenominator)

theorem matchingProvincialBenchmarkFails (women total numerator denominator : Nat)
    (sameShare : total * numerator = women * denominator) :
    candidateWomenShareAboveStandard women total numerator denominator = false := by
  simp [candidateWomenShareAboveStandard, sameShare]

example : candidateWomenShareAboveStandard 31 100 3 10 = true := by decide
example : candidateWomenShareAboveStandard 30 100 3 10 = false := by decide
```

</details>

### [南京市安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4)

索引公布日 2023-06-19，施行日 2023-09-01。

> 第五条　生产经营单位的工会依法组织本单位从业人员参加安全生产工作的民主管理和民主监督，参与生产安全事故调查，提出保障安全生产的意见和建议，督促本单位纠正违法行为、消除事故隐患，维护从业人员的合法权益。生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当听取工会的意见。
> 未组建工会的生产经营单位，应当有从业人员代表参加本单位安全生产工作的民主管理和民主监督，维护从业人员的合法权益。

[第 5 条 · 工会意见与职工代表参与 · 查看 Lean 形式化](南京市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会意见与职工代表参与。在已组建工会的单位中，制定或修改相关规章制度或作出相关决定时应听取工会意见。未组建工会的单位应有从业人员代表参加民主管理和民主监督。 -/
def workerParticipationCompliant (hasUnion makesRules amendsRules makesDecision
    heardUnion representativeInManagement representativeInSupervision : Bool) : Bool :=
  if hasUnion then
    !(makesRules || amendsRules || makesDecision) || heardUnion
  else
    representativeInManagement && representativeInSupervision

theorem workerParticipation_requiresBothWithoutUnion
    (makesRules amendsRules makesDecision heardUnion inManagement inSupervision : Bool)
    (compliant : workerParticipationCompliant false makesRules amendsRules makesDecision
      heardUnion inManagement inSupervision = true) :
    inManagement = true ∧ inSupervision = true := by
  simpa [workerParticipationCompliant] using compliant

example : workerParticipationCompliant true false true false true false false = true := by decide
example : workerParticipationCompliant true false true false false false false = false := by decide
example : workerParticipationCompliant false false false false false true false = false := by decide
```

</details>

> 第七条　市、区人民政府和江北新区管理机构应当组建安全生产委员会。安全生产委员会在本级人民政府领导下负责本行政区域内安全生产工作的统筹协调、监督检查、巡查考核。安全生产委员会办公室设在应急管理行政主管部门，承担本级安全生产委员会的日常工作。
> 新兴行业、领域的安全生产监督管理职责不明确的，由市安全生产委员会按照业务相近原则，提出职责分工建议，经市人民政府批准后执行。

[第 7 条 · 新兴行业、领域职责不明确时的分工建议 · 查看 Lean 形式化](南京市安全生产条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新兴行业、领域职责不明确时的分工建议。职责不明确时，市安全生产委员会按业务相近原则提出职责分工建议，经市人民政府批准后执行。 -/
def assignmentProposalExecutable (emergingField unclearDuty
    proposedByCityCommittee similarBusiness cityApproved : Bool) : Bool :=
  emergingField && unclearDuty && proposedByCityCommittee && similarBusiness && cityApproved

theorem assignmentProposal_requiresCityApproval (emergingField unclearDuty
    proposedByCityCommittee similarBusiness : Bool) :
    assignmentProposalExecutable emergingField unclearDuty
      proposedByCityCommittee similarBusiness false = false := by
  simp [assignmentProposalExecutable]

example : assignmentProposalExecutable true true true true true = true := by decide
example : assignmentProposalExecutable true true true true false = false := by decide
example : assignmentProposalExecutable true false true true true = false := by decide
```

</details>

> 第四十七条　负有安全生产监督管理职责的部门运用相关信息系统进行安全风险信息采集和安全风险监测预警的，不替代生产经营单位承担安全风险辨识管控的主体责任，不作为追究安全生产执法责任的依据。

[第 47 条 · 全文 · 查看 Lean 形式化](南京市安全生产条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。部门信息监测不替代生产经营单位主体责任，不作为追究执法责任依据。 -/
def riskMonitoringNoSubstitution47 (supervisoryDepartment informationSystemMonitoring operatorRiskResponsibilityRetained basisForEnforcementAccountability : Bool) : Bool := supervisoryDepartment && informationSystemMonitoring && (operatorRiskResponsibilityRetained && !basisForEnforcementAccountability)
theorem riskMonitoringNoSubstitution47Positive : riskMonitoringNoSubstitution47 true true true false = true := rfl
example : riskMonitoringNoSubstitution47 true true true false = true := rfl
example : riskMonitoringNoSubstitution47 true true true true = false := rfl
```

</details>

> 第四十八条　本市利用“互联网+”安全生产信息服务平台，提供安全生产和应急处置知识、安全生产专家服务和技术服务、安全生产技术产品、应急救援物资装备等信息。

[第 48 条 · 信息公开范围 · 查看 Lean 形式化](南京市安全生产条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息公开范围。依托安全生产平台发布知识、专家及技术服务、产品和救援物资等信息。 -/
def safetyInformationPlatform48 (cityOnlinePlatform safetyKnowledge expertOrTechnicalService productInformation emergencySuppliesInformation : Bool) : Bool := cityOnlinePlatform && (safetyKnowledge || expertOrTechnicalService || productInformation || emergencySuppliesInformation)
theorem safetyInformationPlatform48Positive : safetyInformationPlatform48 true false false false true = true := rfl
example : safetyInformationPlatform48 true false false false true = true := rfl
example : safetyInformationPlatform48 false false false false true = false := rfl
```

</details>

### [南京市家政服务条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb)

索引公布日 2026-04-10，施行日 2026-07-01。

> 第十四条　家政服务人员的人格尊严受法律保护。
> 家政服务人员有休息和取得报酬的权利。家政服务人员的休息时间、休息补偿方式、报酬数额可以依法协商确定，并在家政服务合同、劳动合同或者服务协议中明确。
> 家政服务人员有权拒绝提供违反法律、法规，违背公序良俗或者可能危及人身安全、财产安全的家政服务。

[第 14 条 · 拒绝提供家政服务的权利 · 查看 Lean 形式化](南京市家政服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒绝提供家政服务的权利。违反法律法规、违背公序良俗或者可能危及人身或财产安全，任一情形都足以赋予家政服务人员拒绝权 -/
def mayRefuseDomesticService
    (unlawful contraryToPublicOrder personalRisk propertyRisk : Bool) : Prop :=
  unlawful = true ∨ contraryToPublicOrder = true ∨
    personalRisk = true ∨ propertyRisk = true

theorem property_risk_permits_refusal (unlawful morals personalRisk : Bool) :
    mayRefuseDomesticService unlawful morals personalRisk true :=
  Or.inr (Or.inr (Or.inr rfl))

example : mayRefuseDomesticService false true false false := by
  unfold mayRefuseDomesticService
  decide

example : ¬ mayRefuseDomesticService false false false false := by
  unfold mayRefuseDomesticService
  decide
```

</details>

> 第三十五条　家政服务机构在社区设置服务网点，其租赁场地不受用房性质限制，水电等费用按照居民价格计费。依托政府投资建设的社区综合服务设施或者场地设立家政服务网点，符合条件的，相关主体有权决定减免租赁费用。
> 在新建小区和老旧小区改造过程中，可以采取公建民营、委托运营等形式，通过给予运营补贴、减免房租等方式降低家政服务机构进入社区的成本。

[第 35 条 · 政府投资设施中服务网点的租赁减免 · 查看 Lean 形式化](南京市家政服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资设施中服务网点的租赁减免。网点依托政府投资建设的社区综合服务设施或者场地设立且符合条件时，相关主体有权决定减免租赁费用 -/
def mayDecideRentRelief
    (domesticServiceOutlet governmentFundedCommunitySite meetsConditions : Bool) : Prop :=
  domesticServiceOutlet = true ∧ governmentFundedCommunitySite = true ∧
    meetsConditions = true

theorem rent_relief_requires_government_site (outlet eligible : Bool) :
    ¬ mayDecideRentRelief outlet false eligible := by
  intro h
  cases h.2.1

example : mayDecideRentRelief true true true := by
  unfold mayDecideRentRelief
  decide

example : ¬ mayDecideRentRelief true true false := by
  unfold mayDecideRentRelief
  decide
```

</details>

> 第三十八条　本条例自2026年7月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [南京市律师社会责任与执业保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365)

索引公布日 2024-10-11，施行日 2024-12-01。

> 第二十八条　司法行政部门、律师协会应当出台政策措施推动中小型律师事务所的发展。
> 本市出台关于中小微企业的扶持政策，可以规定符合条件的中小型律师事务所参照适用。

[第 28 条 · 第二款 · 查看 Lean 形式化](南京市律师社会责任与执业保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。本市中小微企业扶持政策可规定符合条件的中小型律师事务所参照适用。模型将政策是否明定参照适用与事务所是否符合条件分别作为输入。 -/
def canApplySupportPolicyByReference (policyProvides firmEligible : Bool) : Bool :=
  policyProvides && firmEligible

theorem eligibilityRequiredForSupportPolicy (policyProvides : Bool) :
    canApplySupportPolicyByReference policyProvides false = false := by
  simp [canApplySupportPolicyByReference]

example : canApplySupportPolicyByReference true true = true := by decide
example : canApplySupportPolicyByReference false true = false := by decide
```

</details>

> 第四十三条　律师在执业过程中受到侮辱、诽谤，或者人身、财产安全受到不法侵害的，司法行政部门、律师协会应当协调有关部门和单位依法维护、保障律师的合法权益。

[第 43 条 · 全条 · 查看 Lean 形式化](南京市律师社会责任与执业保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。律师在执业过程中受到侮辱、诽谤或人身、财产安全受到不法侵害，触发司法行政部门、律师协会依法协调维护和保障其合法权益的义务。 -/
def coordinationRequired
    (duringPractice insult defamation unlawfulPersonalHarm unlawfulPropertyHarm : Bool) :
    Bool :=
  duringPractice && (insult || defamation || unlawfulPersonalHarm || unlawfulPropertyHarm)

theorem unlawfulPropertyHarmTriggersCoordination
    (insult defamation unlawfulPersonalHarm : Bool) :
    coordinationRequired true insult defamation unlawfulPersonalHarm true = true := by
  simp [coordinationRequired]

example : coordinationRequired true false true false false = true := by decide
example : coordinationRequired true false false false false = false := by decide
example : coordinationRequired false true true true true = false := by decide
```

</details>

### [南京市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15)

索引公布日 2005-06-06。

> 第七条　本条例所称的志愿者是指为社会和他人提供志愿服务的个人。
> 未成年人经监护人同意，在成年人的指导下可以参加与其年龄、身心状况相适宜的志愿服务活动。

[第 7 条 · 第二款未成年人参加志愿服务 · 查看 Lean 形式化](南京市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款未成年人参加志愿服务。未成年人须经监护人同意，在成年人指导下参加与其年龄、身心状况均相适宜的活动。 -/
def minorCanParticipate (guardianConsent adultGuidance ageAppropriate conditionAppropriate : Bool) : Bool :=
  guardianConsent && adultGuidance && ageAppropriate && conditionAppropriate

theorem adult_guidance_is_required (consent ageAppropriate conditionAppropriate : Bool) :
    minorCanParticipate consent false ageAppropriate conditionAppropriate = false := by
  cases consent <;> rfl

example : minorCanParticipate true true true true = true := by decide
example : minorCanParticipate true true true false = false := by decide
```

</details>

> 第十八条　志愿者、志愿者组织与志愿服务对象之间是自愿、平等和相互尊重的服务与被服务关系。

[第 18 条 · 全文 · 查看 Lean 形式化](南京市志愿服务条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。志愿服务关系应当自愿、平等、相互尊重。 -/
def volunteerRelation18 (volunteerOrOrganization recipient voluntary equal mutualRespect : Bool) : Bool := volunteerOrOrganization && recipient && voluntary && equal && mutualRespect
theorem volunteerRelation18Positive : volunteerRelation18 true true true true true = true := rfl
example : volunteerRelation18 true true true true true = true := rfl
example : volunteerRelation18 true true false true true = false := rfl
```

</details>

> 第二十九条　志愿服务对象在接受志愿服务过程中，因故意或者重大过失对志愿者、志愿者组织造成损害的，应当依法承担责任。

[第 29 条 · 志愿服务对象对志愿者或志愿者组织的损害责任 · 查看 Lean 形式化](南京市志愿服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务对象对志愿者或志愿者组织的损害责任。在接受志愿服务过程中，服务对象因故意或重大过失对志愿者或志愿者组织造成损害的，应依法承担责任。 -/
def serviceRecipientLiable (duringService intentionalHarm grossNegligenceCausedHarm harmedVolunteer harmedOrganization : Bool) : Bool :=
  duringService && (intentionalHarm || grossNegligenceCausedHarm) && (harmedVolunteer || harmedOrganization)

theorem gross_negligence_harming_organization_triggers_liability (intentionalHarm : Bool) :
    serviceRecipientLiable true intentionalHarm true false true = true := by
  cases intentionalHarm <;> rfl

example : serviceRecipientLiable true true false true false = true := by decide
example : serviceRecipientLiable true false false true false = false := by decide
```

</details>

### [南京市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f)

索引公布日 2017-07-31，施行日 2018-01-01。

> 第九条　本市建立房屋使用安全投诉举报奖励制度。
> 房屋安全行政主管部门应当公布投诉、举报受理方式，对实名投诉、举报实行限时回复。依法查处违法违规行为，并对实名投诉、举报人个人信息予以保密。对于投诉、举报属实的，按照规定给予奖励。具体办法由市人民政府另行制定，并向社会公布。

[第 9 条 · 投诉举报回复、保密与奖励 · 查看 Lean 形式化](南京市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报回复、保密与奖励。实名引发限时回复和个人信息保密；属实则按规定给予奖励。 -/
structure Article9Handling where
  timedReply : Bool
  confidentialPersonalInfo : Bool
  rewardUnderRules : Bool
  deriving DecidableEq

def article9Handling (named substantiated : Bool) : Article9Handling :=
  ⟨named, named, substantiated⟩

theorem article9_namedUnsubstantiatedReport :
    article9Handling true false = ⟨true, true, false⟩ := rfl

example : article9Handling true true = ⟨true, true, true⟩ := by decide
example : article9Handling false false = ⟨false, false, false⟩ := by decide
```

</details>

> 第四十条　建设单位在办理房屋所有权首次登记手续时，应当向不动产登记行政主管部门出具房屋白蚁预防的证明文件。建设单位未提供证明文件的，不动产登记行政主管部门应当书面告知房屋安全行政主管部门，但不得将证明材料作为不动产登记的申请要件。

[第 40 条 · 房屋所有权首次登记的白蚁预防证明 · 查看 Lean 形式化](南京市房屋使用安全管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋所有权首次登记的白蚁预防证明。办理首次登记时建设单位应出具证明。未提供则登记主管部门应书面告知房屋安全行政主管部门，证明材料不得成为申请要件。 -/
structure Article40ProofHandling where
  developerMustProduce : Bool
  registryMustNotifyInWriting : Bool
  proofIsApplicationRequirement : Bool
  deriving DecidableEq

def article40ProofHandling (firstRegistration proofProvided : Bool) : Article40ProofHandling :=
  ⟨firstRegistration, firstRegistration && !proofProvided, false⟩

theorem article40_missingProofRequiresNotice :
    article40ProofHandling true false = ⟨true, true, false⟩ := rfl

example : article40ProofHandling true true = ⟨true, false, false⟩ := by decide
example : article40ProofHandling false false = ⟨false, false, false⟩ := by decide
```

</details>

### [南京市技术市场促进条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c)

索引公布日 2008-07-29。

> 第十二条　鼓励设立各类技术交易服务机构，鼓励自然人、法人和其他组织从事技术交易咨询、技术评估、技术经纪、技术信息等服务活动。
> 设立技术交易服务机构应当有与服务的领域和业务范围相适应的专业人员。

[第 12 条 · 技术交易服务机构的设立 · 查看 Lean 形式化](南京市技术市场促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术交易服务机构的设立。应有专业人员，且其配置应与服务领域和业务范围相适应。 -/
def serviceInstitutionStaffingMet
    (hasProfessionals fitsServiceField fitsBusinessScope : Bool) : Bool :=
  hasProfessionals && fitsServiceField && fitsBusinessScope

theorem fieldFitAloneDoesNotMeetStaffingRequirement :
    serviceInstitutionStaffingMet true true false = false := by
  decide

example : serviceInstitutionStaffingMet true true true = true := by decide
example : serviceInstitutionStaffingMet true false true = false := by decide
```

</details>

> 第二十条　技术合同成立后，技术开发合同的研究开发人、技术转让合同的让与人、技术咨询或者技术服务合同的受托人，以及技术培训合同的培训人、技术中介合同的中介人，可以向市技术市场管理机构或者其委托的技术合同登记机构提出认定登记申请。

[第 20 条 · 向市技术市场管理机构或其委托的技术合同登记机构提出认定登记申请 · 查看 Lean 形式化](南京市技术市场促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向市技术市场管理机构或其委托的技术合同登记机构提出认定登记申请。技术合同成立后，申请人须为与合同类别对应的法定角色，向两类机构之一申请。 -/
inductive ContractKind where
  | development | transfer | consultation | service | training | intermediation

inductive ApplicantRole where
  | researcher | transferor | entrustedParty | trainer | intermediary | other

inductive RegistrationOffice where
  | municipalAuthority | entrustedRegistrar | other

def eligibleContractApplicant : ContractKind → ApplicantRole → Bool
  | .development, .researcher => true
  | .transfer, .transferor => true
  | .consultation, .entrustedParty => true
  | .service, .entrustedParty => true
  | .training, .trainer => true
  | .intermediation, .intermediary => true
  | _, _ => false

def registrationOfficeCovered : RegistrationOffice → Bool
  | .municipalAuthority | .entrustedRegistrar => true
  | .other => false

def mayApplyForContractRegistration (established : Bool) (kind : ContractKind)
    (role : ApplicantRole) (office : RegistrationOffice) : Bool :=
  established && eligibleContractApplicant kind role && registrationOfficeCovered office

theorem establishedTransferContractAllowsTransferorAtEitherOffice :
    mayApplyForContractRegistration true .transfer .transferor .municipalAuthority = true ∧
    mayApplyForContractRegistration true .transfer .transferor .entrustedRegistrar = true ∧
    mayApplyForContractRegistration true .transfer .other .municipalAuthority = false := by
  decide

example : mayApplyForContractRegistration true .service .entrustedParty .entrustedRegistrar = true := by
  decide
example : mayApplyForContractRegistration false .service .entrustedParty .entrustedRegistrar = false := by
  decide
example : mayApplyForContractRegistration true .service .entrustedParty .other = false := by
  decide
```

</details>

### [南京市授予荣誉市民称号条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24)

索引公布日 2019-05-31，施行日 2019-06-05。

> 第三条　授予荣誉市民称号，应当注重实效、尊重当事人意愿。

[第 3 条 · 荣誉市民称号的授予原则 · 查看 Lean 形式化](南京市授予荣誉市民称号条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 荣誉市民称号的授予原则。授予荣誉市民称号应同时注重实效、尊重当事人意愿。 -/
def awardPrinciplesMet (focusesOnPracticalResults respectsWishes : Bool) : Bool :=
  focusesOnPracticalResults && respectsWishes

theorem practicalResultsAloneInsufficient :
    awardPrinciplesMet true false = false := by decide

example : awardPrinciplesMet true true = true := by decide
example : awardPrinciplesMet false true = false := by decide
```

</details>

> 第九条　对决定授予荣誉市民称号的，市人民政府应当举行授予荣誉市民仪式，邀请荣誉市民本人参加，颁发荣誉市民证书和证章。荣誉市民证书由市人民政府市长签署。

[第 9 条 · 作出授予决定后的仪式与证书 · 查看 Lean 形式化](南京市授予荣誉市民称号条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 作出授予决定后的仪式与证书。作出授予决定后，市政府应举行仪式、邀请本人参加并颁发证书和证章，证书由市长签署。 -/
def awardFormalitiesMet
    (awardDecided ceremonyHeld recipientInvited certificateIssued badgeIssued mayorSigned : Bool) :
    Bool :=
  !awardDecided ||
    (ceremonyHeld && recipientInvited && certificateIssued && badgeIssued && mayorSigned)

theorem mayorSignatureRequiredAfterDecision :
    awardFormalitiesMet true true true true true false = false := by decide

example : awardFormalitiesMet true true true true true true = true := by decide
example : awardFormalitiesMet true true false true true true = false := by decide
example : awardFormalitiesMet false false false false false false = true := by decide
```

</details>

### [南京市排水条例](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e)

索引公布日 2017-12-14，施行日 2018-03-01。

> 第十九条　新建、改建、扩建道路、广场、绿地以及规划用地面积二万平方米以上的新建项目工程应当根据工程性质、建设内容和客观条件，因地制宜设置雨水收集利用设施，增强绿地、砂石地面、可渗透路面对雨水的吸纳、缓释能力，削减雨水径流，提高城市内涝防治能力。

[第 19 条 · 建设工程雨水收集利用设施 · 查看 Lean 形式化](南京市排水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程雨水收集利用设施。新建、改建、扩建道路、广场、绿地，以及规划用地面积至少二万平方米的新建工程，应当因地制宜设置雨水收集利用设施。 -/
inductive Article19Work where
  | newBuild
  | renovation
  | expansion
  deriving DecidableEq

def article19RequiresCollection (roadSquareOrGreenSpace : Bool) (work : Article19Work)
    (plannedAreaSqM : Nat) : Bool :=
  roadSquareOrGreenSpace || (decide (work = .newBuild) && decide (20000 ≤ plannedAreaSqM))

theorem article19_renovating_listed_sites (plannedAreaSqM : Nat) :
    article19RequiresCollection true .renovation plannedAreaSqM = true := by
  rfl

example : article19RequiresCollection false .newBuild 20000 = true := by decide
example : article19RequiresCollection false .newBuild 19999 = false := by decide
example : article19RequiresCollection false .expansion 20000 = false := by decide
```

</details>

> 第二十五条　餐饮、汽车清洗、建设工程施工等产生油脂或者泥砂的排水户，应当配建油水分离装置、沉淀池等预处理设施，并保持设施正常运行。

[第 25 条 · 产生油脂或泥砂的排水户 · 查看 Lean 形式化](南京市排水条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产生油脂或泥砂的排水户。产生油脂或者泥砂的排水户应当配建预处理设施并保持设施正常运行。 -/
def article25RequiresPretreatment (isDischarger producesGrease producesSediment : Bool) : Bool :=
  isDischarger && (producesGrease || producesSediment)

def article25FulfillsRequirement (isDischarger producesGrease producesSediment
    facilitiesInstalled facilitiesOperating : Bool) : Bool :=
  !(article25RequiresPretreatment isDischarger producesGrease producesSediment) ||
    (facilitiesInstalled && facilitiesOperating)

theorem article25_sediment_alone_triggers (installed operating : Bool) :
    article25FulfillsRequirement true false true installed operating = (installed && operating) := by
  rfl

example : article25FulfillsRequirement true false true true true = true := by decide
example : article25FulfillsRequirement true true false true false = false := by decide
example : article25RequiresPretreatment true false false = false := by decide
```

</details>

### [南京市政府投资建设项目审计监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe)

索引公布日 2014-12-12。

> 第九条　投资来源为市本级政府资金或者市本级政府资金占主导地位的政府投资建设项目，由市审计机关管辖；投资来源为区级政府资金或者区级政府资金占主导地位的政府投资建设项目，由区审计机关管辖。
> 审计管辖范围不明确或者存在争议的，由市审计机关确定。
> 市审计机关可以将其审计管辖范围内的审计事项，授权区审计机关进行审计，也可以对区审计机关审计管辖范围内的重大审计事项进行直接审计。

[第 9 条 · 全条 · 查看 Lean 形式化](南京市政府投资建设项目审计监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。按市级或区级政府资金的来源和主导地位确定管辖，另核验市级授权和重大事项直接审计。 -/
inductive AuditJurisdiction where
  | city | district | cityDetermines
  deriving DecidableEq

def auditJurisdiction (cityFundedOrDominant districtFundedOrDominant disputed : Bool) :
    AuditJurisdiction :=
  if disputed || cityFundedOrDominant == districtFundedOrDominant then .cityDetermines
  else if cityFundedOrDominant then .city else .district

def mayDelegateToDistrict (jurisdiction : AuditJurisdiction) : Bool :=
  decide (jurisdiction = .city)

def mayDirectlyAuditDistrictMatter (jurisdiction : AuditJurisdiction) (major : Bool) : Bool :=
  decide (jurisdiction = .district) && major

theorem dispute_resolution_and_audit_powers (citySource districtSource major : Bool) :
    auditJurisdiction citySource districtSource true = .cityDetermines ∧
    mayDelegateToDistrict .city = true ∧
    mayDirectlyAuditDistrictMatter .district major = major := by
  simp [auditJurisdiction, mayDelegateToDistrict, mayDirectlyAuditDistrictMatter]

example : auditJurisdiction false true false = .district := by decide
example : mayDirectlyAuditDistrictMatter .district false = false := by decide
```

</details>

> 第二十七条　本市国有及国有资本占控股地位或者主导地位的企业投资的建设项目，使用本条例第二条第二款所列资金占项目总投资比例在百分之五十以下且未拥有实际控制权的建设项目，以及由政府回购或者收回所有权等项目的审计监督，参照本条例执行。

[第 27 条 · 全条 · 查看 Lean 形式化](南京市政府投资建设项目审计监督条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。参照适用的项目包括本市国有企业或国有资本控股、主导企业投资的建设项目，使用所列资金比例在百分之五十以下且无实际控制权的建设项目，以及政府回购或收回所有权等项目。 -/
def appliesByReference (localStateEnterpriseProject : Bool)
    (listedFunds totalInvestment : Nat) (actualControl governmentRecoveryCase : Bool) : Bool :=
  localStateEnterpriseProject ||
    (decide (0 < listedFunds) && decide (listedFunds * 2 ≤ totalInvestment) &&
      !actualControl) ||
    governmentRecoveryCase

theorem qualifying_funds_require_no_actual_control (listedFunds totalInvestment : Nat)
    (actualControl : Bool) :
    appliesByReference false listedFunds totalInvestment actualControl false = true ↔
      (0 < listedFunds ∧ listedFunds * 2 ≤ totalInvestment) ∧ actualControl = false := by
  cases actualControl <;> simp [appliesByReference]

example : appliesByReference false 50 100 false false = true := by decide
example : appliesByReference false 25 100 true false = false := by decide
example : appliesByReference false 51 100 false false = false := by decide
```

</details>

### [南京市教育督导条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22)

索引公布日 2019-06-11，施行日 2019-07-01。

> 第十九条　实施教育督导可以采取全面、系统的综合督导，单项或者局部的专项督导，以及对教育督导责任区内学校实施的经常性督导等形式。
> 教育督导机构实施综合督导或者专项督导，可以根据工作需要联合有关行政主管部门共同开展，也可以邀请相关专业人员参加。

[第 19 条 · 第二款联合有关行政主管部门开展教育督导 · 查看 Lean 形式化](南京市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款联合有关行政主管部门开展教育督导。教育督导机构实施综合或专项督导时，可以根据工作需要联合有关行政主管部门开展。 -/
inductive SupervisionForm where
  | comprehensive
  | special
  | routine

def jointSupervisionUnderArticle19 (form : SupervisionForm) (workNeed : Bool) : Bool :=
  match form with
  | .comprehensive | .special => workNeed
  | .routine => false

theorem comprehensiveAndSpecialSupervisionMayBeJoint :
    jointSupervisionUnderArticle19 .comprehensive true = true ∧
      jointSupervisionUnderArticle19 .special true = true := by decide

example : jointSupervisionUnderArticle19 .special true = true := by decide
example : jointSupervisionUnderArticle19 .comprehensive false = false := by decide
example : jointSupervisionUnderArticle19 .routine true = false := by decide
```

</details>

> 第二十四条　督学进行教育督导时应当出示督学证。
> 实施教育督导，应当听取学生及其家长、教师、社会公众、相关单位、社会组织等方面代表的意见。

[第 24 条 · 实施教育督导时的出示证件和听取意见要求 · 查看 Lean 形式化](南京市教育督导条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施教育督导时的出示证件和听取意见要求。督学进行督导时应出示督学证。实施督导还应听取学生及其家长、教师、社会公众、相关单位和社会组织等方面代表的意见。 -/
def satisfiesListedSupervisionSteps
    (credential students parents teachers publicRepresentatives units organizations : Bool) : Bool :=
  credential && students && parents && teachers && publicRepresentatives && units && organizations

theorem consultationDoesNotReplaceCredentials (credential : Bool) :
    satisfiesListedSupervisionSteps credential true true true true true true = credential := by
  cases credential <;> decide

example : satisfiesListedSupervisionSteps true true true true true true true = true := by decide
example : satisfiesListedSupervisionSteps false true true true true true true = false := by decide
example : satisfiesListedSupervisionSteps true true true true true true false = false := by decide
```

</details>

### [南京市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c)

索引公布日 2020-08-07，施行日 2020-08-20。

> 第二十五条　本市建立不文明行为重点治理清单制度，对常见的、突出的不文明行为实施重点治理。
> 市精神文明建设指导委员会工作机构应当制定并适时调整不文明行为重点治理清单，公开征求社会意见，经市人民政府批准后向社会公布。

[第 25 条 · 第二十五条第二款 · 查看 Lean 形式化](南京市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条第二款。建立或调整重点治理清单时，工作机构须公开征求社会意见，经市人民政府批准后向社会公布 -/
def listPublicationCompliant
    (publicConsultation cityApprovalBeforePublication publiclyPublished : Prop) : Prop :=
  publicConsultation ∧ cityApprovalBeforePublication ∧ publiclyPublished

theorem consultationAndPriorApprovalRequired
    (publicConsultation cityApprovalBeforePublication publiclyPublished : Prop)
    (missing : ¬ publicConsultation ∨ ¬ cityApprovalBeforePublication) :
    ¬ listPublicationCompliant publicConsultation cityApprovalBeforePublication publiclyPublished :=
  fun compliant => missing.elim (fun noConsultation => noConsultation compliant.1)
    (fun noApproval => noApproval compliant.2.1)

example : listPublicationCompliant True True True := by
  unfold listPublicationCompliant
  decide

example : ¬ listPublicationCompliant True False True := by
  unfold listPublicationCompliant
  decide
```

</details>

> 第四十八条　违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为促进工作有关的社会服务的，有关行政主管部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，有关行政主管部门应当从轻、减轻或者免予处罚。

[第 48 条 · 第四十八条 · 查看 Lean 形式化](南京市文明行为促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十八条。应予罚款的行为人自愿参加有关社会服务时，主管部门可按规定安排；参加并完成相应服务后应从轻、减轻或者免予处罚 -/
def serviceArrangementPermitted (fineDue volunteers relatedService : Prop) : Prop :=
  fineDue ∧ volunteers ∧ relatedService

def penaltyReliefRequired (fineDue volunteers relatedService participated completed : Prop) : Prop :=
  serviceArrangementPermitted fineDue volunteers relatedService ∧ participated ∧ completed

theorem participationWithoutCompletionInsufficient
    (fineDue volunteers relatedService participated completed : Prop)
    (incomplete : ¬ completed) :
    ¬ penaltyReliefRequired fineDue volunteers relatedService participated completed :=
  fun required => incomplete required.2.2

example : penaltyReliefRequired True True True True True := by
  unfold penaltyReliefRequired serviceArrangementPermitted
  decide

example : serviceArrangementPermitted True True True ∧
    ¬ penaltyReliefRequired True True True True False := by
  unfold penaltyReliefRequired serviceArrangementPermitted
  decide
```

</details>

### [南京市旅游市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6)

索引公布日 2004-07-06。

> 第十五条　旅游经营者依法自主经营，有权拒绝违反法律、法规规定的收费和摊派，有权拒绝旅游者违反法律、法规和社会公德以及超出旅游合同约定内容的要求。

[第 15 条 · 全文 · 查看 Lean 形式化](南京市旅游市场管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。旅游经营者可拒绝违法收费摊派及违法、违背公德或超合同要求。 -/
def tourOperationRefusal15 (tourOperator unlawfulFee unlawfulApportionment unlawfulDemand publicMoralsViolation exceedsContract : Bool) : Bool := tourOperator && (unlawfulFee || unlawfulApportionment || unlawfulDemand || publicMoralsViolation || exceedsContract)
theorem tourOperationRefusal15Positive : tourOperationRefusal15 true false false false false true = true := rfl
example : tourOperationRefusal15 true false false false false true = true := rfl
example : tourOperationRefusal15 false false false false false true = false := rfl
```

</details>

> 第二十一条　旅游景区、景点应当设置符合国家标准且规范合理的公共信息图形标志。
> 禁止在景区、景点内圈地占点，妨碍旅游者观景、摄影。

[第 21 条 · 旅游景区、景点的公共信息图形标志 · 查看 Lean 形式化](南京市旅游市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游景区、景点的公共信息图形标志。公共信息图形标志须符合国家标准，并且规范合理。 -/
def publicSignsComply (meetsNationalStandards isProper isReasonable : Bool) : Bool :=
  meetsNationalStandards && isProper && isReasonable

theorem standardFailurePreventsSignCompliance (isProper isReasonable : Bool) :
    publicSignsComply false isProper isReasonable = false := by
  cases isProper <;> cases isReasonable <;> decide

example : publicSignsComply true true true = true := by decide
example : publicSignsComply true true false = false := by decide
```

</details>

> 第二十七条　旅游者合法权益受到侵害时，可以选择下列方式解决：
> （一）与旅游经营者协商解决；
> （二）向旅游管理等有关部门或者消费者协会投诉；
> （三）依据仲裁协议申请仲裁机构仲裁；
> （四）依法向人民法院提起诉讼。

[第 27 条 · 旅游者合法权益受到侵害后的解决方式 · 查看 Lean 形式化](南京市旅游市场管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游者合法权益受到侵害后的解决方式。本条列出协商、投诉、依据仲裁协议申请仲裁和依法起诉。模型将仲裁协议及起诉是否合法作为独立输入。 -/
inductive ResolutionRoute where
  | negotiation | complaint | arbitration | lawsuit

def resolutionAvailable (rightsViolated hasArbitrationAgreement lawfulSuit : Bool)
    (route : ResolutionRoute) : Bool :=
  rightsViolated && (match route with
    | .negotiation | .complaint => true
    | .arbitration => hasArbitrationAgreement
    | .lawsuit => lawfulSuit)

theorem arbitrationRequiresAgreement (rightsViolated lawfulSuit : Bool) :
    resolutionAvailable rightsViolated false lawfulSuit .arbitration = false := by
  cases rightsViolated <;> rfl

example : resolutionAvailable true true false .arbitration = true := by decide
example : resolutionAvailable true false true .arbitration = false := by decide
example : resolutionAvailable true false true .lawsuit = true := by decide
```

</details>

### [南京市旅游条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38)

索引公布日 2017-12-14，施行日 2018-03-01。

> 第十三条　市、区旅游行政主管部门应当会同有关部门，根据全域旅游发展规划和旅游专项规划，制定旅游形象宣传计划，建立旅游宣传网络，加强对城市形象和旅游产品的宣传推广。

[第 13 条 · 市、区旅游形象宣传工作 · 查看 Lean 形式化](南京市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区旅游形象宣传工作。市、区旅游行政主管部门会同有关部门，以全域旅游发展规划和旅游专项规划为依据制定宣传计划，建立宣传网络，并加强城市形象与旅游产品宣传。 -/
def tourismPromotionMeetsRequirements
    (otherDepartments wholeAreaPlan specialTourismPlan publicityPlan
      publicityNetwork promotesCity promotesProducts : Bool) : Bool :=
  otherDepartments && wholeAreaPlan && specialTourismPlan && publicityPlan &&
    publicityNetwork && promotesCity && promotesProducts

theorem promotionWithoutSpecialPlanFails
    (otherDepartments publicityPlan publicityNetwork promotesCity promotesProducts : Bool) :
    tourismPromotionMeetsRequirements otherDepartments true false publicityPlan
      publicityNetwork promotesCity promotesProducts = false := by
  simp [tourismPromotionMeetsRequirements]

example : tourismPromotionMeetsRequirements true true true true true true true = true := by decide
example : tourismPromotionMeetsRequirements true true true true true true false = false := by decide
example : tourismPromotionMeetsRequirements false true true true true true true = false := by decide
```

</details>

> 第四十六条　加强乡村旅游区域公共厕所、垃圾收集和集中处置等环境卫生基础设施建设、改造和管理。推行生活、餐厨垃圾分类处理。
> 乡村旅游区域的生活和餐饮污水应当经处理后达标排放，逐步推进所有污水纳入村级生活污水处理设施集中处理。

[第 46 条 · 乡村旅游区域的生活污水与餐饮污水排放 · 查看 Lean 形式化](南京市旅游条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村旅游区域的生活污水与餐饮污水排放。生活和餐饮污水均应经处理后达标排放。这里只建模达标排放要求。 -/
def ruralTourismDischargeAllowed
    (domesticOrCatering treated meetsDischargeStandard : Bool) : Bool :=
  !domesticOrCatering || (treated && meetsDischargeStandard)

theorem treatedButNoncompliantDischargeFails :
    ruralTourismDischargeAllowed true true false = false := by decide

example : ruralTourismDischargeAllowed true true true = true := by decide
example : ruralTourismDischargeAllowed true false true = false := by decide
```

</details>

### [南京市未成年人保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0)

索引公布日 2015-12-16。

> 第十三条　街道办事处（镇人民政府）负责本辖区的未成年人保护和日常服务工作。
> 街道办事处（镇人民政府）明确专职未成年人事务社会工作者，协助区未成年人保护委员会办公室开展工作。

[第 13 条 · 全文 · 查看 Lean 形式化](南京市未成年人保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。街道或镇承担辖区未成年人保护服务，确定专职社工并协助区机构。 -/
def streetMinorServices13 (streetOffice townshipGovernment ownJurisdiction dailyProtection dedicatedSocialWorker districtOfficeAssistance : Bool) : Bool := (streetOffice || townshipGovernment) && ownJurisdiction && dailyProtection && dedicatedSocialWorker && districtOfficeAssistance
theorem streetMinorServices13Positive : streetMinorServices13 false true true true true true = true := rfl
example : streetMinorServices13 false true true true true true = true := rfl
example : streetMinorServices13 false true false true true true = false := rfl
```

</details>

> 第三十八条　未成年人起诉其法定监护人且没有与该争议事项无利害关系的其他监护人的，具有民事行为能力的亲属、共青团、妇联、关工委、未成年人住所地的社区居（村）民委员会、未成年人父母所在单位、学校等可以帮助未成年人向司法行政主管部门申请法律援助。在上述单位和个人都没有提出申请的情况下，民政行政主管部门应当履行政府救助责任代为申请。
> 符合法律援助条件的，司法行政主管部门应当指定律师代理未成年人提起诉讼，保障未成年人行使诉讼权利。

[第 38 条 · 民政部门代为申请法律援助 · 查看 Lean 形式化](南京市未成年人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民政部门代为申请法律援助。未成年人起诉法定监护人、没有无利害关系的其他监护人且条文所列单位和个人均未申请时，民政行政主管部门应代为申请。 -/
def civilAffairsMustApply (suingLegalGuardian hasDisinterestedGuardian listedPartyApplied : Bool) : Bool :=
  suingLegalGuardian && !hasDisinterestedGuardian && !listedPartyApplied

theorem priorApplicationPreventsFallbackDuty (suing hasOther : Bool) :
    civilAffairsMustApply suing hasOther true = false := by
  cases suing <;> cases hasOther <;> decide

example : civilAffairsMustApply true false false = true := by decide
example : civilAffairsMustApply true true false = false := by decide
```

</details>

> 第三十九条　人民法院在审理涉及未成年人的离婚、收养、抚养、监护等民事案件中，可以委托人民调解员或者社会工作者进行家庭走访、社会调查，提交社会观护评估意见。
> 委托社会观护调查的，人民法院在法庭调查阶段应当宣读社会观护调查报告，征询当事人、代理人意见。

[第 39 条 · 已委托社会观护调查的法庭调查阶段 · 查看 Lean 形式化](南京市未成年人保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已委托社会观护调查的法庭调查阶段。人民法院委托社会观护调查后，应在法庭调查阶段宣读报告并征询当事人和代理人意见。 -/
def observationReportDutiesMet
    (investigationCommissioned reportRead partiesConsulted representativesConsulted : Bool) : Bool :=
  !investigationCommissioned || (reportRead && partiesConsulted && representativesConsulted)

theorem missingRepresentativeConsultationFails :
    observationReportDutiesMet true true true false = false := by decide

example : observationReportDutiesMet true true true true = true := by decide
example : observationReportDutiesMet true false true true = false := by decide
```

</details>

### [南京市档案条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4)

索引公布日 2005-12-18。

> 第三条　本条例所称档案，是指法人、其他组织和个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的，对国家和社会有保存价值的各种文字、图表、声像、电子文件等不同形式的历史记录。

[第 3 条 · 全文 · 查看 Lean 形式化](南京市档案条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。档案为所列主体活动直接形成且对国家和社会有保存价值的历史记录。 -/
def qualifiesAsArchive3 (coveredCreator directlyFormed historicalRecord preservationValue : Bool) : Bool := coveredCreator && directlyFormed && historicalRecord && preservationValue
theorem qualifiesAsArchive3Positive : qualifiesAsArchive3 true true true true = true := rfl
example : qualifiesAsArchive3 true true true true = true := rfl
example : qualifiesAsArchive3 true false true true = false := rfl
```

</details>

> 第七条　法人和其他组织的档案机构或者档案工作人员，负责本单位文件、资料的归档工作，统一保管本单位的档案，确保档案的准确、完整和安全，依法向有关档案馆移交档案，并对所属机构的档案工作进行指导。

[第 7 条 · 全文 · 查看 Lean 形式化](南京市档案条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。单位档案机构或工作人员负责归档、统一保管、保障准确完整安全、依法移交和指导所属机构。 -/
def archiveDutiesPerformed7 (responsibleArchiveBody files centrallyKeeps accurate complete safe transfersLawfully guidesBranches : Bool) : Bool := responsibleArchiveBody && files && centrallyKeeps && accurate && complete && safe && transfersLawfully && guidesBranches
theorem archiveDutiesPerformed7Positive : archiveDutiesPerformed7 true true true true true true true true = true := rfl
example : archiveDutiesPerformed7 true true true true true true true true = true := rfl
example : archiveDutiesPerformed7 true true true true false true true true = false := rfl
```

</details>

> 第十六条　具有一定影响的本市籍或者在本市工作过的下列人员，可以由地方国家档案馆建立人物档案：
> （一）国际组织授予荣誉称号的；
> （二）获得国家级荣誉称号的；
> （三）在专业领域做出突出贡献的；
> （四）其他社会各界著名人物。

[第 16 条 · 地方国家档案馆建立人物档案 · 查看 Lean 形式化](南京市档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方国家档案馆建立人物档案。具有一定影响且为本市籍或者在本市工作过，并符合列举情形之一，可以建立人物档案 -/
def eligibleForPersonArchive (influential localOrigin workedLocally
    internationalHonor nationalHonor notableContribution otherwiseDistinguished : Bool) : Bool :=
  influential && (localOrigin || workedLocally) &&
    (internationalHonor || nationalHonor || notableContribution || otherwiseDistinguished)

theorem personArchiveRequiresLocalConnection (a b c d e : Bool) :
    eligibleForPersonArchive a false false b c d e = false := by
  simp [eligibleForPersonArchive]

example : eligibleForPersonArchive true false true false true false false = true := by decide
example : eligibleForPersonArchive true true false false false false false = false := by decide
```

</details>

> 第十七条　市人民政府及其部门获得省级以上，县（区）人民政府及其部门获得市级以上荣誉称号的证书、奖牌、奖杯、奖状、锦旗，市、县（区）人民政府对外交往中双方互赠的重要纪念品，有关部门应当拍照归档，将目录及时报送同级综合档案馆。
> 经档案行政管理部门认定具有永久保存价值的上述实物，应当在五年内移交同级综合档案馆。

[第 17 条 · 列举实物向同级综合档案馆移交 · 查看 Lean 形式化](南京市档案条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举实物向同级综合档案馆移交。属于本条列举实物且经档案行政管理部门认定具有永久保存价值的，应在五年内移交 -/
def fiveYearTransferRequired (listedObject permanentValueRecognized : Bool) : Bool :=
  listedObject && permanentValueRecognized

def satisfiesTransferDeadline (elapsedYears : Nat) : Bool :=
  decide (elapsedYears ≤ 5)

theorem transferDutyRequiresPermanentValueFinding (listedObject : Bool) :
    fiveYearTransferRequired listedObject false = false := by
  simp [fiveYearTransferRequired]

example : fiveYearTransferRequired true true && satisfiesTransferDeadline 5 = true := by decide
example : fiveYearTransferRequired true true && satisfiesTransferDeadline 6 = false := by decide
```

</details>

### [南京市森林消防条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358)

索引公布日 2006-01-26。

> 第六条　各级森林消防指挥部应当组织有关部门制定森林消防突发事件应急组织工作预案和先期应急处置方案，报同级政府批准后实施。

[第 6 条 · 预案和方案的批准程序 · 查看 Lean 形式化](南京市森林消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预案和方案的批准程序。应急组织工作预案和先期应急处置方案须经同级政府批准后实施。 -/
def plansMayBeImplemented (organizationPlan initialResponsePlan approvedByPeerGovernment : Bool) :
    Prop :=
  organizationPlan = true ∧ initialResponsePlan = true ∧ approvedByPeerGovernment = true

theorem approvalRequiredForImplementation (organizationPlan initialResponsePlan : Bool) :
    ¬ plansMayBeImplemented organizationPlan initialResponsePlan false := by
  intro h
  cases h.2.2

example : plansMayBeImplemented true true true := by
  unfold plansMayBeImplemented
  decide

example : ¬ plansMayBeImplemented true true false := by
  unfold plansMayBeImplemented
  decide
```

</details>

> 第九条　国有林场、省级以上森林公园、风景名胜区，以及市人民政府划定的生态区位重要、火灾多发的有林地和距该林地边缘一公里以内的区域，为市级防范森林火灾的重点林区。
> 县（区）人民政府应当按照当地森林资源分布情况划分本区域防范森林火灾的重点林区。
> 市、县（区）人民政府应当在重点林区设置标志牌，明确重点林区的范围和森林消防责任人。

[第 9 条 · 市级重点林区的划定 · 查看 Lean 形式化](南京市森林消防条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级重点林区的划定。国有林场、省级以上森林公园、风景名胜区以及市政府划定的生态区位重要且火灾多发的有林地及其边缘一公里以内区域属于市级重点林区。 -/
def municipalPriorityForest (stateForest provincialOrHigherForestPark scenicArea
    qualifyingDesignatedForestLand : Bool) (distanceMetres : Nat) : Prop :=
  stateForest = true ∨ provincialOrHigherForestPark = true ∨ scenicArea = true ∨
    (qualifyingDesignatedForestLand = true ∧ distanceMetres ≤ 1000)

theorem designatedForestBufferIncludesBoundary (distanceMetres : Nat) :
    municipalPriorityForest false false false true distanceMetres ↔ distanceMetres ≤ 1000 := by
  simp [municipalPriorityForest]

example : municipalPriorityForest false false false true 1000 := by
  unfold municipalPriorityForest
  decide

example : ¬ municipalPriorityForest false false false true 1001 := by
  unfold municipalPriorityForest
  decide

example : municipalPriorityForest true false false false 1001 := by
  unfold municipalPriorityForest
  decide
```

</details>

### [南京市残疾人保障条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8)

索引公布日 2022-12-02，施行日 2023-01-01。

> 第二十五条　国家机关、事业单位和国有企业应当带头安排残疾人就业，在招录工作人员时应当单列一定数量适合残疾人的岗位，按照公开、公平的原则和程序招录符合条件的残疾人。
> 用人单位应当按照不低于本单位在职职工总数百分之一点五的比例安排残疾人就业。用人单位将残疾人录用为在编人员或者依法与残疾人签订一年以上（含一年）劳动合同，且实际支付的工资不低于本市最低工资标准，并足额缴纳社会保险的，方可计入用人单位安排的残疾人就业人数。

[第 25 条 · 用人单位的残疾人就业比例和计入条件 · 查看 Lean 形式化](南京市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位的残疾人就业比例和计入条件。安排比例不低于百分之一点五。被录用为在编人员或依法签订至少一年劳动合同，且实际工资达标并足额缴纳社保，方可计入。 -/
def employmentRatioMet (qualifyingWorkers totalWorkers : Nat) : Bool :=
  decide (15 * totalWorkers ≤ 1000 * qualifyingWorkers)

def countsTowardEmployment
    (onStaff lawfulContract : Bool) (contractMonths paidWage minimumWage : Nat)
    (socialInsurancePaidInFull : Bool) : Bool :=
  (onStaff || (lawfulContract && decide (12 ≤ contractMonths))) &&
    decide (minimumWage ≤ paidWage) && socialInsurancePaidInFull

theorem threeQualifyingWorkersMeetRatioForTwoHundred :
    employmentRatioMet 3 200 = true ∧ employmentRatioMet 2 200 = false := by decide

example : countsTowardEmployment false true 12 2500 2500 true = true := by decide
example : countsTowardEmployment true false 0 2500 2500 false = false := by decide
example : countsTowardEmployment false true 11 2500 2500 true = false := by decide
```

</details>

> 第二十八条　市、区人民政府和江北新区管理机构应当对残疾人之家等机构的辅助性就业项目，给予场地、资金等扶持。
> 市、区人民政府和江北新区管理机构及其有关行政主管部门应当确定适合残疾人生产、经营的产品、项目，优先安排残疾人集中就业单位、辅助性就业机构生产或者经营，并根据残疾人集中就业单位、辅助性就业机构的生产特点确定某些产品由其专产。在同等条件下，政府采购应当优先购买残疾人集中就业单位和辅助性就业机构的产品或者服务。

[第 28 条 · 同等条件下的政府采购 · 查看 Lean 形式化](南京市残疾人保障条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件下的政府采购。同等条件下优先采购残疾人集中就业单位和辅助性就业机构的产品或服务。 -/
def priorityInGovernmentProcurement
    (equalTerms concentratedEmploymentUnit supportedEmploymentOrganization : Bool) : Bool :=
  equalTerms && (concentratedEmploymentUnit || supportedEmploymentOrganization)

theorem equalTermsTriggerPriorityForSupportedEmployment :
    priorityInGovernmentProcurement true false true = true := by decide

example : priorityInGovernmentProcurement true true false = true := by decide
example : priorityInGovernmentProcurement false true true = false := by decide
example : priorityInGovernmentProcurement true false false = false := by decide
```

</details>

### [南京市民用建筑节能条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7)

索引公布日 2019-10-10，施行日 2019-11-01。

> 第二十八条　房地产开发企业销售商品房，应当在销售现场公示所售商品房使用的节能材料、采取的节能措施、能源消耗指标，以及保护要求、保温工程保修期等信息，并在商品房买卖合同、质量保证书和使用说明书中载明。

[第 28 条 · 商品房销售节能信息披露地点和文书 · 查看 Lean 形式化](南京市民用建筑节能条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品房销售节能信息披露地点和文书。房地产开发企业销售商品房时，应现场公示节能信息，并在买卖合同、质量保证书、使用说明书中载明。 -/
def energyDisclosureComplete (atSalesSite inContract inWarranty inManual : Bool) : Prop :=
  atSalesSite = true ∧ inContract = true ∧ inWarranty = true ∧ inManual = true

theorem disclosure_includes_user_manual {site contract warranty manual}
    (h : energyDisclosureComplete site contract warranty manual) : manual = true :=
  h.2.2.2

example : energyDisclosureComplete true true true true := by
  unfold energyDisclosureComplete
  decide
example : ¬ energyDisclosureComplete true true true false := by
  unfold energyDisclosureComplete
  decide
```

</details>

> 第三十七条　国家机关办公建筑和大型公共建筑的所有权人或者使用权人应当建立健全民用建筑用能系统管理制度和操作规程，定期检测、维护建筑用能系统，加强建筑用能管理。

[第 37 条 · 全文 · 查看 Lean 形式化](南京市民用建筑节能条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。机关办公及大型公共建筑的所有权人或使用权人须建立制度、检测和维护。 -/
def buildingEnergyDuty37 (governmentOffice majorPublicBuilding owner useRightsHolder energyRules regularChecks regularMaintenance : Bool) : Bool := (governmentOffice || majorPublicBuilding) && (owner || useRightsHolder) && energyRules && regularChecks && regularMaintenance
theorem buildingEnergyDuty37Positive : buildingEnergyDuty37 false true false true true true true = true := rfl
example : buildingEnergyDuty37 false true false true true true true = true := rfl
example : buildingEnergyDuty37 false true false true true false true = false := rfl
```

</details>

> 第五十条　本条例所称的大型公共建筑，是指单体建筑面积二万平方米以上的商业、旅游、教育、卫生、文化、体育、通信和交通运输等建筑。

[第 50 条 · 大型公共建筑的单体建筑面积 · 查看 Lean 形式化](南京市民用建筑节能条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型公共建筑的单体建筑面积。商业、旅游、教育、卫生、文化、体育、通信、交通运输等类别建筑按单体面积二万平方米以上划分。 -/
def largePublicBuilding (qualifyingCategory : Bool) (individualAreaSqM : Nat) : Prop :=
  qualifyingCategory = true ∧ 20000 ≤ individualAreaSqM

theorem large_public_building_at_threshold :
    largePublicBuilding true 20000 := by
  unfold largePublicBuilding
  decide

example : largePublicBuilding true 20001 := by
  unfold largePublicBuilding
  decide
example : ¬ largePublicBuilding true 19999 := by
  unfold largePublicBuilding
  decide
example : ¬ largePublicBuilding false 20001 := by
  unfold largePublicBuilding
  decide
```

</details>

### [南京市水库保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134)

索引公布日 2025-02-11，施行日 2025-03-01。

> 第十二条　市、区人民政府和江北新区管理机构应当组织有关部门按照下列规定划定水库大坝的保护范围，并向社会公布：
> （一）中型水库大坝管理范围线以外五十米内的地带；
> （二）小型水库大坝管理范围线以外四十米内的地带。

[第 12 条 · 中型和小型水库大坝管理范围线外的保护距离 · 查看 Lean 形式化](南京市水库保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中型和小型水库大坝管理范围线外的保护距离。以范围线外的正距离计算，中型大坝保护距离为五十米以内，小型为四十米以内。以整厘米表示示例距离。 -/
inductive DamSize where
  | medium | small

def protectionDistanceCm : DamSize → Nat
  | .medium => 5000
  | .small => 4000

def withinDamProtection (size : DamSize) (distanceCm : Nat) : Bool :=
  decide (0 < distanceCm) && decide (distanceCm ≤ protectionDistanceCm size)

theorem fiftyMetersWithinMediumProtectionOnly :
    withinDamProtection .medium 5000 = true ∧ withinDamProtection .small 5000 = false := by
  decide

example : withinDamProtection .small 4000 = true := by decide
example : withinDamProtection .medium 5001 = false := by decide
```

</details>

> 第十九条　水库在死水位以上汛期限制水位以下运行时，水库管理单位应当优先保证居民生活用水，兼顾农业和工业生产用水、生态环境用水。
> 水库水位低于死水位时，除居民生活用水外，不得向库外调水。

[第 19 条 · 水库水位严格低于死水位时的库外调水限制 · 查看 Lean 形式化](南京市水库保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水库水位严格低于死水位时的库外调水限制。水位低于死水位且调水用途为非居民生活用水时，适用本条库外调水禁令。 -/
def outwardTransferProhibited (waterLevel deadWaterLevel : Int) (domesticUse : Bool) : Bool :=
  decide (waterLevel < deadWaterLevel) && !domesticUse

theorem domesticUseExceptedBelowDeadWaterLevel (waterLevel deadWaterLevel : Int) :
    outwardTransferProhibited waterLevel deadWaterLevel true = false := by
  simp [outwardTransferProhibited]

example : outwardTransferProhibited 9 10 false = true := by decide
example : outwardTransferProhibited 10 10 false = false := by decide
```

</details>

### [南京市水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十三条　建设项目按照规定应当征求公众意见的，建设单位应当采取调查、咨询、论证、听证等方式公开征求公众意见，按照规定单独编制公众参与开展情况文件，存档备查。

[第 13 条 · 建设项目公众意见征求和文件留存 · 查看 Lean 形式化](南京市水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目公众意见征求和文件留存。依规定应当征求公众意见的建设项目，建设单位应公开征求意见，按规定单独编制公众参与开展情况文件并存档备查。 -/
def participationProcedureMet (required publicConsultation separateRecord archived : Bool) : Bool :=
  !required || (publicConsultation && separateRecord && archived)

theorem separate_record_required (publicConsultation archived : Bool) :
    participationProcedureMet true publicConsultation false archived = false := by
  cases publicConsultation <;> rfl

example : participationProcedureMet true true true true = true := by decide
example : participationProcedureMet true true true false = false := by decide
```

</details>

> 第十四条　新设、改设、扩大入河排污口，应当按国家和省有关规定，报生态环境主管部门同意。新设、改设、扩大可能影响防洪、供水、堤防安全、河势稳定的入河排污口的，审批时应当征求水务主管部门或者有关流域管理机构的意见。
> 入河排污口的责任主体应当加强源头治理、排污通道巡查维护和入河排污口整治、规范化建设、维护管理等。无单位认领的排污口应当予以封堵。

[第 14 条 · 入河排污口审批时征求意见的触发条件 · 查看 Lean 形式化](南京市水环境保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入河排污口审批时征求意见的触发条件。新设、改设或者扩大入河排污口，可能影响防洪、供水、堤防安全或河势稳定时，审批应当征求水务主管部门或者有关流域管理机构的意见。 -/
def outletConsultationRequired
    (newOutlet modified expanded floodControl waterSupply leveeSafety riverStability : Bool) : Bool :=
  (newOutlet || modified || expanded) && (floodControl || waterSupply || leveeSafety || riverStability)

theorem expansion_affecting_supply_requires_consultation
    (newOutlet modified floodControl leveeSafety riverStability : Bool) :
    outletConsultationRequired newOutlet modified true floodControl true leveeSafety riverStability = true := by
  cases newOutlet <;> cases modified <;> cases floodControl <;> rfl

example : outletConsultationRequired false true false false false true false = true := by decide
example : outletConsultationRequired true false false false false false false = false := by decide
```

</details>

### [南京市汤山旅游资源保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7)

索引公布日 2018-08-13，施行日 2018-09-01。

> 第二十一条　对报废、闲置或者施工未成的深井，责任单位应当按照规定采取封填措施，防止地下水污染。

[第 21 条 · 深井封填义务 · 查看 Lean 形式化](南京市汤山旅游资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 深井封填义务。责任单位应按照规定封填报废、闲置或者施工未成的深井。 -/
def mustSealWell (deepWell scrapped idle unfinished : Bool) : Bool :=
  deepWell && (scrapped || idle || unfinished)

theorem deep_well_sealing_trigger (scrapped idle unfinished : Bool) :
    mustSealWell true scrapped idle unfinished = true ↔
      scrapped = true ∨ idle = true ∨ unfinished = true := by
  cases scrapped <;> cases idle <;> cases unfinished <;> decide

example : mustSealWell true false true false = true := rfl
example : mustSealWell true false false false = false := rfl
```

</details>

> 第二十四条　汤山景点景区主要包括：黄龙山、青龙山等山林，安基湖、龙尚湖等湖泊（水库），雷公洞、朱砂洞等江南典型溶洞，地质断层构造遗迹，南朝陵墓石刻，阳山碑材，南京人化石地点，藏龙寺，民国时期的军事设施、名人故居等。

[第 24 条 · 全文 · 查看 Lean 形式化](南京市汤山旅游资源保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。汤山列举保护对象包括山林湖泊、溶洞、地质遗迹、石刻、化石地点等。 -/
def tangshanNamedHeritage24 (tangshan namedLandscape karstCave geologicalRemains historicalCarvings fossilSite otherEnumeratedSite : Bool) : Bool := tangshan && (namedLandscape || karstCave || geologicalRemains || historicalCarvings || fossilSite || otherEnumeratedSite)
theorem tangshanNamedHeritage24Positive : tangshanNamedHeritage24 true false false false false true false = true := rfl
example : tangshanNamedHeritage24 true false false false false true false = true := rfl
example : tangshanNamedHeritage24 false false false false false true false = false := rfl
```

</details>

> 第三十四条　保护范围内举办大型游乐、演出或者拍摄影视剧、广告等活动涉及汤山旅游资源的，有关行政主管部门在审批时，应当征求管理机构意见。
> 举办单位应当采取措施保护景观和环境。举办单位搭建的临时设施，应当在管理机构规定的期限内拆除，并恢复原状。

[第 34 条 · 有关行政主管部门在审批时征求意见 · 查看 Lean 形式化](南京市汤山旅游资源保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关行政主管部门在审批时征求意见。在保护范围内举办条文所列类型的活动且涉及汤山旅游资源时，有关行政主管部门在审批时应征求管理机构意见。 -/
def mustConsultDuringApproval (withinProtectedArea coveredActivity involvesTourismResources : Bool) : Bool :=
  withinProtectedArea && coveredActivity && involvesTourismResources

theorem resource_connection_required_for_consultation (involvesTourismResources : Bool) :
    mustConsultDuringApproval true true involvesTourismResources = involvesTourismResources := by
  cases involvesTourismResources <;> rfl

example : mustConsultDuringApproval true true true = true := rfl
example : mustConsultDuringApproval false true true = false := rfl
```

</details>

### [南京市流动人口服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f)

索引公布日 2021-12-13，施行日 2022-01-01。

> 第十一条　属于下列情形的流动人口，可以不申报居住登记，由有关单位和个人按照以下规定进行身份信息登记和报送：
> （一）在旅馆、招待所、网约房、民宿和其他提供住宿服务的经营场所内住宿的，由经营者办理住宿登记；
> （二）在医疗机构住院就医的，由医疗机构办理住院登记；
> （三）在小学、中学、中高等职业学校或者普通高校就读的，由学校办理入学登记。
> 探亲、旅游等临时性在本市行政区域内停留的个人，可以不申报居住登记。

[第 11 条 · 居住登记申报例外 · 查看 Lean 形式化](南京市流动人口服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住登记申报例外。住宿经营场所住宿、医疗机构住院、指定学校就读或在本市临时停留均可免申报居住登记。 -/
def residenceReportingExempt (commercialLodging admitted qualifyingSchool temporaryStay : Bool) : Bool :=
  commercialLodging || admitted || qualifyingSchool || temporaryStay

theorem temporaryStaySufficesForRegistrationExemption
    (commercialLodging admitted qualifyingSchool : Bool) :
    residenceReportingExempt commercialLodging admitted qualifyingSchool true = true := by
  simp [residenceReportingExempt]

example : residenceReportingExempt false false false true = true := rfl
example : residenceReportingExempt false false false false = false := rfl
```

</details>

> 第十二条　拟在本市行政区域内居住六个月以上的流动人口，在申报居住登记的同时可以申领居住证。
> 流动人口申领居住证，应当按照规定向居住地公安派出所或者受公安机关委托的单位提交真实合法的身份证件、居住地住址、就业、就读等材料。

[第 12 条 · 申报居住登记时同时申领居住证 · 查看 Lean 形式化](南京市流动人口服务管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申报居住登记时同时申领居住证。适用对象为流动人口，在本市拟居住至少六个月并同时申报居住登记时可以申领居住证。 -/
def concurrentPermitApplication
    (migrant inCity registering : Bool) (plannedMonths : Nat) : Prop :=
  migrant = true ∧ inCity = true ∧ 6 ≤ plannedMonths ∧ registering = true

theorem noConcurrentRegistrationBlocksConcurrentApplication
    (migrant inCity : Bool) (plannedMonths : Nat) :
    ¬ concurrentPermitApplication migrant inCity false plannedMonths := by
  simp [concurrentPermitApplication]

example : concurrentPermitApplication true true true 6 := by
  unfold concurrentPermitApplication
  decide

example : ¬ concurrentPermitApplication true true true 5 := by
  unfold concurrentPermitApplication
  decide
```

</details>

### [南京市消防条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc)

索引公布日 2025-02-08，施行日 2025-05-01。

> 第十四条　市、区人民政府和江北新区管理机构有关部门按照各自职责，督促本行业、本系统有关单位落实消防安全主体责任并实行行业消防安全标准化管理，开展针对性消防安全检查。对消防安全管理职责不明确的领域和事项，市、区人民政府和江北新区管理机构及时明确管理部门或者协调落实管理责任。

[第 14 条 · 第二句 · 查看 Lean 形式化](南京市消防条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。消防职责不明时市区政府或江北新区管理机构须明确管理部门或协调落实。 -/
def clarifyFireDuty14 (cityGovernment districtGovernment jiangbeiAdministration unclearDuty departmentDesignated coordination : Bool) : Bool := (cityGovernment || districtGovernment || jiangbeiAdministration) && unclearDuty && (departmentDesignated || coordination)
theorem clarifyFireDuty14Positive : clarifyFireDuty14 false false true true false true = true := rfl
example : clarifyFireDuty14 false false true true false true = true := rfl
example : clarifyFireDuty14 false false true false false true = false := rfl
```

</details>

> 第三十七条　建设单位组织建设工程竣工验收时，应当按照规定对建设工程是否符合消防要求进行查验，在申请办理消防验收、备案时应当提交包含消防查验情况的竣工验收报告。
> 在申请办理消防验收、备案时依法尚未组织工程竣工验收的专业建设工程，以及依法不需要办理施工许可的房屋建筑和市政基础设施工程，在申请消防验收、备案时应当提交消防查验情况报告。

[第 37 条 · 申请消防验收或备案所附报告 · 查看 Lean 形式化](南京市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请消防验收或备案所附报告。通常提交包含消防查验情况的竣工验收报告。依法尚未验收的专业建设工程，或者依法无需施工许可的房屋建筑和市政基础设施工程提交消防查验情况报告。 -/
inductive FireFilingReport where
  | completionWithInspection
  | inspectionOnly
  deriving DecidableEq

def requiredFilingReport (professional lawfullyPending permitExemptBuildingOrInfrastructure : Bool) :
    FireFilingReport :=
  if (professional && lawfullyPending) || permitExemptBuildingOrInfrastructure then
    .inspectionOnly
  else
    .completionWithInspection

theorem professionalPendingUsesInspectionReport (permitExempt : Bool) :
    requiredFilingReport true true permitExempt = .inspectionOnly := by
  rfl

example : requiredFilingReport false false true = .inspectionOnly := by decide
example : requiredFilingReport true false false ≠ .inspectionOnly := by decide
```

</details>

> 第七十五条　本条例所称商业综合体是指集购物、住宿、餐饮、娱乐、展览、交通枢纽等两种或者两种以上功能于一体的单体建筑和通过地下连片车库、地下连片商业空间、下沉式广场、连廊等方式连接的多栋商业建筑组合体。
> 大型商业综合体是指已建成并投入使用且建筑面积不小于五万平方米的商业综合体。其他商业综合体可以参照大型商业综合体的规定执行。

[第 75 条 · 大型商业综合体认定 · 查看 Lean 形式化](南京市消防条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型商业综合体认定。具备至少两类功能并采用条文所列建筑组合形式的商业综合体，须已建成、已投入使用且建筑面积至少五万平方米，才属于大型商业综合体。 -/
def isLargeCommercialComplex (functions area : Nat)
    (qualifyingBuildingForm completed inUse : Bool) : Bool :=
  decide (2 ≤ functions) && qualifyingBuildingForm && completed && inUse &&
    decide (50000 ≤ area)

theorem belowAreaNotLargeComplex (functions area : Nat) (form completed inUse : Bool)
    (h : area < 50000) : isLargeCommercialComplex functions area form completed inUse = false := by
  simp [isLargeCommercialComplex, Nat.not_le.mpr h]

example : isLargeCommercialComplex 2 50000 true true true = true := by decide
example : isLargeCommercialComplex 2 50000 true true false = false := by decide
example : isLargeCommercialComplex 1 70000 true true true = false := by decide
```

</details>

### [南京市渔业资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1)

索引公布日 2021-08-11，施行日 2021-09-01。

> 第七条　渔业资源保护、增殖、监督管理以及水生动植物防疫、病虫害控制等经费应当纳入同级财政预算。

[第 7 条 · 全文 · 查看 Lean 形式化](南京市渔业资源保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。渔业保护、增殖、监管和水生动植物防疫及病虫害控制经费纳入同级预算。 -/
def fisheryBudget7 (sameLevelBudget protection enhancement oversight animalPlantHealth : Bool) : Bool := sameLevelBudget && (protection || enhancement || oversight || animalPlantHealth)
theorem fisheryBudget7Positive : fisheryBudget7 true false false true false = true := rfl
example : fisheryBudget7 true false false true false = true := rfl
example : fisheryBudget7 false false false true false = false := rfl
```

</details>

> 第二十四条　市、区人民政府和江北新区管理机构应当按照国土空间规划、防洪规划、水功能区划和湖泊保护规划的总体要求，结合不同养殖区域的生态环境状况和自然承载能力编制养殖规划，合理划定禁养区、限养区、养殖区，科学确定养殖规模和养殖密度。
> 养殖规划的调整应当由渔业行政主管部门提出，报原批准机关批准。

[第 24 条 · 第二款养殖规划调整程序 · 查看 Lean 形式化](南京市渔业资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款养殖规划调整程序。调整由渔业行政主管部门提出，报原批准机关批准。 -/
def aquacultureAdjustmentCompliant
    (fisheryAuthorityProposed originalAuthorityApproved : Bool) : Bool :=
  fisheryAuthorityProposed && originalAuthorityApproved

theorem approvalAloneInsufficient :
    aquacultureAdjustmentCompliant false true = false := rfl

example : aquacultureAdjustmentCompliant true true = true := rfl
example : aquacultureAdjustmentCompliant true false = false := rfl
```

</details>

> 第二十五条　用于渔业并兼有灌溉功能的水体，由渔业行政主管部门会同水行政等部门确定渔业生产所需最低水位线。
> 因干旱等情形，为保障生活饮用水、农业灌溉的需要，取水可以不受最低水位线的限制。有关单位和个人应当及时告知养殖生产者采取补救措施，给养殖生产者造成损失的，予以适当补偿，未履行告知义务，造成损失的，应当根据损失情况予以赔偿，但合同另有约定的除外。

[第 25 条 · 第二款最低水位线豁免条件 · 查看 Lean 形式化](南京市渔业资源保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款最低水位线豁免条件。用于渔业并兼有灌溉功能的水体，因干旱等情形，为保障生活饮用水或农业灌溉需求取水的，可以不受最低水位线限制。 -/
def minimumLevelExceptionApplies
    (fisheryAndIrrigationWater droughtOrComparable domesticDrinkingWater
      agriculturalIrrigation : Bool) : Bool :=
  fisheryAndIrrigationWater && droughtOrComparable &&
    (domesticDrinkingWater || agriculturalIrrigation)

theorem irrigationNeedAloneInsufficient (domesticDrinkingWater : Bool) :
    minimumLevelExceptionApplies true false domesticDrinkingWater true = false := rfl

example : minimumLevelExceptionApplies true true true false = true := rfl
example : minimumLevelExceptionApplies true true false false = false := rfl
```

</details>

### [南京市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6)

索引公布日 2025-12-11，施行日 2026-02-02。

> 第二条　本市行政区域内湿地规划、保护、利用、修复以及相关管理等活动，适用本条例。
> 江河、湖泊等的湿地保护、利用、修复以及相关管理活动，还应当适用有关法律法规的规定。
> 本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。

[第 2 条 · 湿地的定义 · 查看 Lean 形式化](南京市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地的定义。自然或人工的常年或季节性积水地带、水域具有显著生态功能时属于湿地，水田和用于养殖的人工水域、滩涂除外。 -/
def qualifiesAsWetland (significant perennial seasonal paddy artificial
    aquaculture waterOrTidalFlat : Bool) : Bool :=
  significant && (perennial || seasonal) && !paddy && !(artificial && aquaculture && waterOrTidalFlat)

theorem naturalAreaNotArtificialAquaculture (significant perennial seasonal paddy aquaculture waterOrTidalFlat : Bool) :
    qualifiesAsWetland significant perennial seasonal paddy false aquaculture waterOrTidalFlat =
      (significant && (perennial || seasonal) && !paddy) := by
  simp [qualifiesAsWetland]

example : qualifiesAsWetland true false true false true false true = true := by decide
example : qualifiesAsWetland true false true false true true true = false := by decide
example : qualifiesAsWetland true true false true false false false = false := by decide
```

</details>

> 第十九条　重要湿地的占用按照国家和省有关规定执行。
> 严格控制占用名录中的一般湿地，重大项目、防灾减灾项目、重要水利水务以及保护设施项目、湿地保护项目、无法避让且符合国土空间规划的线性基础设施等除外。
> 建设项目选址、选线应当避让湿地，确实无法避让的，应当尽量减少占用湿地，并采取必要措施减轻对湿地生态功能的不利影响。

[第 19 条 · 一般湿地占用严格控制的线性基础设施例外 · 查看 Lean 形式化](南京市湿地保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般湿地占用严格控制的线性基础设施例外。列入名录的一般湿地占用受到严格控制。线性基础设施只有在无法避让且符合国土空间规划时才适用所列该项例外，另设其他例外参数。 -/
def generalWetlandOccupationControlled (listedGeneral otherException linear unavoidable spatiallyCompliant : Bool) : Bool :=
  listedGeneral && !(otherException || (linear && unavoidable && spatiallyCompliant))

theorem avoidableLinearProjectControlled (spatiallyCompliant : Bool) :
    generalWetlandOccupationControlled true false true false spatiallyCompliant = true := by
  simp [generalWetlandOccupationControlled]

example : generalWetlandOccupationControlled true false true true false = true := by decide
example : generalWetlandOccupationControlled true false true true true = false := by decide
```

</details>

### [南京市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098)

索引公布日 2024-01-23，施行日 2024-05-01。

> 第二十八条　房屋所有权人为房屋燃气使用安全责任人。房屋所有权人与使用人、管理人不一致的，使用人、管理人应当依法承担房屋燃气使用安全责任。
> 房屋燃气使用安全责任人出租房屋应当保证交付房屋的燃气设施设备符合安全管理规定，并承担燃气设施设备的维护、维修和更新改造责任，承租人应当承担日常燃气使用安全责任，房屋租赁合同另有约定的除外。

[第 28 条 · 出租房屋的燃气责任分配 · 查看 Lean 形式化](南京市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租房屋的燃气责任分配。出租人应保证交付时燃气设施设备合规，并按默认分工承担设施设备维护、维修和更新改造责任，承租人承担日常使用安全责任，合同另有约定的除外。 -/
def tenantDefaultDailyResponsibility (rented separatelyAgreed : Bool) : Bool :=
  rented && !separatelyAgreed

theorem defaultTenantDutyUnlessAgreedOtherwise (separatelyAgreed : Bool) :
    tenantDefaultDailyResponsibility true separatelyAgreed = !separatelyAgreed := by
  rfl

example : tenantDefaultDailyResponsibility true false = true := by decide
example : tenantDefaultDailyResponsibility true true = false := by decide
```

</details>

> 第二十九条　在燃气设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的，应当与燃气经营者共同制定燃气设施保护方案，采取相应的安全保护措施。

[第 29 条 · 燃气设施保护范围内可能影响设施安全的作业 · 查看 Lean 形式化](南京市燃气管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气设施保护范围内可能影响设施安全的作业。作业在保护范围内且可能影响设施安全的，有关单位应与燃气经营者共同制定保护方案并采取相应安全保护措施。 -/
def protectionRequirementsMet
    (inProtectionArea mayAffectSafety jointPlan protectiveMeasures : Bool) : Bool :=
  !(inProtectionArea && mayAffectSafety) || (jointPlan && protectiveMeasures)

theorem coveredWorkRequiresBothProtections (jointPlan protectiveMeasures : Bool) :
    protectionRequirementsMet true true jointPlan protectiveMeasures =
      (jointPlan && protectiveMeasures) := by
  rfl

example : protectionRequirementsMet true true true true = true := by decide
example : protectionRequirementsMet true true true false = false := by decide
```

</details>

### [南京市献血条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7)

索引公布日 2022-08-08，施行日 2022-08-08。

> 第二条　本市行政区域内献血、采血、供血、医疗临床用血及其监督管理活动，适用本条例。

[第 2 条 · 在本市行政区域内的献血、采血、供血、临床用血及其监督管理适用本条例。 · 查看 Lean 形式化](南京市献血条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在本市行政区域内的献血、采血、供血、临床用血及其监督管理适用本条例。。在本市行政区域内的献血、采血、供血、临床用血及其监督管理适用本条例。 -/
def ordinanceApplies (inCity donation collection supply clinicalUse supervision : Bool) : Bool := inCity && (donation || collection || supply || clinicalUse || supervision)
theorem ordinanceApplies_criteria (inCity donation collection supply clinicalUse supervision : Bool) : ordinanceApplies inCity donation collection supply clinicalUse supervision = (inCity && (donation || collection || supply || clinicalUse || supervision)) := rfl
example : ordinanceApplies true false false false false true = true := by decide
example : ordinanceApplies false true false false false false = false := by decide
```

</details>

> 第四条　医疗临床用血除按照国家规定标准收取血液采集、储存、分离、检验等费用（以下称临床用血费用）以外，不得收取其他任何费用。

[第 4 条 · 临床用血收费 · 查看 Lean 形式化](南京市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床用血收费。仅允许按国家规定标准收取规定项目费用，禁止其他费用。 -/
def bloodFeeComplies (listedFee chargedAtNationalStandard otherFee : Bool) : Bool :=
  (!listedFee || chargedAtNationalStandard) && !otherFee

theorem additionalFeeDisallowed (listedFee chargedAtNationalStandard : Bool) :
    bloodFeeComplies listedFee chargedAtNationalStandard true = false := by
  simp [bloodFeeComplies]

example : bloodFeeComplies true true false = true := by decide
example : bloodFeeComplies true false false = false := by decide
example : bloodFeeComplies false false false = true := by decide
```

</details>

> 第十七条　禁止未经批准的任何单位和个人从事采集、提供医疗临床用血活动。

[第 17 条 · 禁止未经批准的单位或个人从事采集或提供医疗临床用血。 · 查看 Lean 形式化](南京市献血条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止未经批准的单位或个人从事采集或提供医疗临床用血。。禁止未经批准的单位或个人从事采集或提供医疗临床用血。 -/
def unapprovedActivity (approved collection provision : Bool) : Bool := !approved && (collection || provision)
theorem unapprovedActivity_criteria (approved collection provision : Bool) : unapprovedActivity approved collection provision = (!approved && (collection || provision)) := rfl
example : unapprovedActivity false false true = true := by decide
example : unapprovedActivity true true false = false := by decide
```

</details>

> 第十八条　血站应当建立采供血信息公示制度，定期向社会公布下列信息：
> （一）采血量、供血量和血液库存量；
> （二）临床用血费用免交数额；
> （三）采血点服务时间、地址和联系方式；
> （四）举报投诉受理方式及其程序。

[第 18 条 · 血站定期公示 · 查看 Lean 形式化](南京市献血条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血站定期公示。定期公示须包含采血量、供血量及库存量，费用免交数额，服务时间、地址及联系方式，以及举报投诉受理方式及程序。 -/
def bloodStationDisclosureComplete
    (periodic collectionVolume supplyVolume inventory waivedAmount serviceTime
      address contact complaintMethod complaintProcedure : Bool) : Bool :=
  periodic && collectionVolume && supplyVolume && inventory && waivedAmount &&
    serviceTime && address && contact && complaintMethod && complaintProcedure

theorem missingComplaintProcedure :
    bloodStationDisclosureComplete true true true true true true true true true false =
      false := by decide

example : bloodStationDisclosureComplete true true true true true true true true true true =
    true := by decide
example : bloodStationDisclosureComplete false true true true true true true true true true =
    false := by decide
```

</details>

> 第二十条　血站应当按照国家《献血者健康检查要求》和本条例第十三条规定对献血者进行检查和血液检测。检查不符合条件的，血站不得采血，并应当向献血者说明情况。采血后检测血液不合格的，血站应当向献血者告知血液检测情况，并建议其到医疗机构作进一步检查。

[第 20 条 · 献血者检查不符合条件时说明情况。献血后检测不合格时告知检测情况并建议进一步检查。 · 查看 Lean 形式化](南京市献血条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血者检查不符合条件时说明情况。献血后检测不合格时告知检测情况并建议进一步检查。。献血者检查不符合条件时说明情况。献血后检测不合格时告知检测情况并建议进一步检查。 -/
def notificationRequired (ineligibleCheck postDonationFailure : Bool) : Bool :=
  ineligibleCheck || postDonationFailure
theorem notificationDuties (ineligibleCheck : Bool) :
    notificationRequired ineligibleCheck true = true := by
  simp [notificationRequired]
example : notificationRequired true false = true := by decide
example : notificationRequired false false = false := by decide
```

</details>

> 第二十七条　库存血液不足或者临床急需用血时，经市卫生健康行政主管部门批准，血站可以组织献血预备人员自愿献血。需要从外地调剂医疗临床用血的，按照国家和省有关规定执行。

[第 27 条 · 需要从外地调剂临床用血时，依照国家和省有关规定执行。 · 查看 Lean 形式化](南京市献血条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 需要从外地调剂临床用血时，依照国家和省有关规定执行。。需要从外地调剂临床用血时，依照国家和省有关规定执行。 -/
inductive SupplyRules where
  | nationalAndProvincial
  | unspecifiedHere
  deriving DecidableEq
def requiredSupplyRules (needsExternalSupply : Bool) : SupplyRules :=
  if needsExternalSupply then .nationalAndProvincial else .unspecifiedHere
theorem externalSupplyRules :
    requiredSupplyRules true = .nationalAndProvincial := rfl
example : requiredSupplyRules true = .nationalAndProvincial := by decide
example : requiredSupplyRules false ≠ .nationalAndProvincial := by decide
```

</details>

> 第二十八条　鼓励医疗机构按照国家规定推行自体输血等新型医疗技术，采用血液保护和患者血液管理等方法提高科学用血水平。
> 患者自体输血产生的费用纳入基本医疗保险支付范围。

[第 28 条 · 患者自体输血产生的费用纳入基本医疗保险支付范围。 · 查看 Lean 形式化](南京市献血条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 患者自体输血产生的费用纳入基本医疗保险支付范围。。患者自体输血产生的费用纳入基本医疗保险支付范围。 -/
def insuranceCoverage (patientExpense autologousTransfusion : Bool) : Bool := patientExpense && autologousTransfusion
theorem insuranceCoverage_criteria (patientExpense autologousTransfusion : Bool) : insuranceCoverage patientExpense autologousTransfusion = (patientExpense && autologousTransfusion) := rfl
example : insuranceCoverage true true = true := by decide
example : insuranceCoverage true false = false := by decide
```

</details>

> 第二十九条　《中华人民共和国献血法》和《江苏省献血条例》对在本市献血的献血者或者成功捐献造血干细胞的捐献者及其亲属已有优待规定的，从其规定。

[第 29 条 · 已有优待规定适用于本市献血者或成功捐献造血干细胞者及其亲属的，从其规定。 · 查看 Lean 形式化](南京市献血条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有优待规定适用于本市献血者或成功捐献造血干细胞者及其亲属的，从其规定。。已有优待规定适用于本市献血者或成功捐献造血干细胞者及其亲属的，从其规定。 -/
def existingPreference (priorRule localDonation successfulDonation : Bool) : Bool := priorRule && (localDonation || successfulDonation)
theorem existingPreference_criteria (priorRule localDonation successfulDonation : Bool) : existingPreference priorRule localDonation successfulDonation = (priorRule && (localDonation || successfulDonation)) := rfl
example : existingPreference true false true = true := by decide
example : existingPreference false true false = false := by decide
```

</details>

> 第三十一条　献血者及其亲属的临床用血费用由医疗机构通过献血工作信息平台直接核销。医疗机构暂不具备直接核销条件的，由血站核销。

[第 31 条 · 具备条件的医疗机构直接核销献血者及其亲属的临床用血费用。 · 查看 Lean 形式化](南京市献血条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具备条件的医疗机构直接核销献血者及其亲属的临床用血费用。。具备条件的医疗机构直接核销献血者及其亲属的临床用血费用。 -/
def institutionSettlement (eligiblePerson clinicalExpense directAvailable : Bool) : Bool := eligiblePerson && clinicalExpense && directAvailable
theorem institutionSettlement_criteria (eligiblePerson clinicalExpense directAvailable : Bool) : institutionSettlement eligiblePerson clinicalExpense directAvailable = (eligiblePerson && clinicalExpense && directAvailable) := rfl
example : institutionSettlement true true true = true := by decide
example : institutionSettlement true true false = false := by decide

def bloodStationSettles (eligiblePerson clinicalExpense directAvailable : Bool) : Bool :=
  eligiblePerson && clinicalExpense && !directAvailable
theorem bloodStationSettlesWhenDirectUnavailable (eligiblePerson clinicalExpense : Bool) :
    bloodStationSettles eligiblePerson clinicalExpense false = (eligiblePerson && clinicalExpense) := by
  simp [bloodStationSettles]
example : bloodStationSettles true true false = true := by decide
example : bloodStationSettles true true true = false := by decide
```

</details>

> 第三十八条　外国公民，华侨，香港、澳门特别行政区居民和台湾地区居民，凭有效身份证件在本市献血，本人及其配偶、父母、子女、兄弟姐妹和配偶父母在本市医疗机构临床用血的，参照本条例享受优待。

[第 38 条 · 列举身份者凭有效证件在本市献血，本人及列举亲属在本市临床用血时参照优待。 · 查看 Lean 形式化](南京市献血条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举身份者凭有效证件在本市献血，本人及列举亲属在本市临床用血时参照优待。。列举身份者凭有效证件在本市献血，本人及列举亲属在本市临床用血时参照优待。 -/
def analogousPreference (listedIdentity validDocument localDonation listedBeneficiary localClinicalUse : Bool) : Bool := listedIdentity && validDocument && localDonation && listedBeneficiary && localClinicalUse
theorem analogousPreference_criteria (listedIdentity validDocument localDonation listedBeneficiary localClinicalUse : Bool) : analogousPreference listedIdentity validDocument localDonation listedBeneficiary localClinicalUse = (listedIdentity && validDocument && localDonation && listedBeneficiary && localClinicalUse) := rfl
example : analogousPreference true true true true true = true := by decide
example : analogousPreference true false true true true = false := by decide
```

</details>

### [南京市玄武湖景区保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac)

索引公布日 2010-06-22。

> 第二条　玄武湖景区（以下简称景区）是南京钟山风景名胜区的组成部分，其范围以玄武湖公园为主体，东面、北面至龙蟠路（包括神策门公园），西面、南面至明城墙，以及九华山公园、鸡鸣寺、北极阁公园。
> 景区外围控制地带的范围为东面至龙蟠路以东一百米，北面至沪宁铁路，西面至中央路，南面至北京东路，以及玄武湖至紫金山、鼓楼至北极阁的景观走廊。

[第 2 条 · 主范围与另列的九华山公园、鸡鸣寺、北极阁公园属于玄武湖景区。 · 查看 Lean 形式化](南京市玄武湖景区保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主范围与另列的九华山公园、鸡鸣寺、北极阁公园属于玄武湖景区。。主范围与另列的九华山公园、鸡鸣寺、北极阁公园属于玄武湖景区。 -/
def scenicArea (mainArea jiuhuashan jiming beijiGe : Bool) : Bool := mainArea || jiuhuashan || jiming || beijiGe
theorem scenicArea_criteria (mainArea jiuhuashan jiming beijiGe : Bool) : scenicArea mainArea jiuhuashan jiming beijiGe = (mainArea || jiuhuashan || jiming || beijiGe) := rfl
example : scenicArea false false true false = true := by decide
example : scenicArea false false false false = false := by decide
```

</details>

> 第二十二条　玄武湖常规水位应当保持在黄海标高十点二米、正负五厘米范围内。水位不足或者超出范围时，玄武湖管理机构应当告知城市排水行政主管部门，城市排水行政主管部门应当及时引水、排水。

[第 22 条 · 玄武湖常规水位 · 查看 Lean 形式化](南京市玄武湖景区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 玄武湖常规水位。以厘米表示黄海标高，常规水位须在1015至1025厘米之间，含端点。超出范围时启动告知及相应引水或排水。 -/
def normalWaterLevel (centimeters : Int) : Bool :=
  decide (1015 ≤ centimeters ∧ centimeters ≤ 1025)

theorem normalWaterLevelIncludesEndpoints :
    normalWaterLevel 1015 = true ∧ normalWaterLevel 1025 = true := by
  decide

example : normalWaterLevel 1020 = true := by decide
example : normalWaterLevel 1014 = false := by decide
example : normalWaterLevel 1026 = false := by decide
```

</details>

> 第三十一条　在景区开展大型游乐、体育活动，拍摄商业性影视作品等，应当在指定的时间、区域内进行。

[第 31 条 · 景区大型游乐、体育活动和商业性影视拍摄等活动 · 查看 Lean 形式化](南京市玄武湖景区保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区大型游乐、体育活动和商业性影视拍摄等活动。适用活动同时满足指定时间和指定区域要求。 -/
def meetsActivityTimingAndArea (designatedTime designatedArea : Bool) : Bool :=
  designatedTime && designatedArea

theorem designatedTimeStillRequiresDesignatedArea (area : Bool) :
    meetsActivityTimingAndArea true area = area := by
  cases area <;> decide

example : meetsActivityTimingAndArea true true = true := by decide
example : meetsActivityTimingAndArea false true = false := by decide
example : meetsActivityTimingAndArea true false = false := by decide
```

</details>

> 第三十三条　除景区的观光游览和养护车辆，抢险、消防、治安等执行公务的特种车辆以及残疾人专用非机动车辆外，其他车辆禁止进入玄武湖公园。

[第 33 条 · 观光游览、养护、执行公务的特种车辆及残疾人专用非机动车辆可进入玄武湖公园。 · 查看 Lean 形式化](南京市玄武湖景区保护条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 观光游览、养护、执行公务的特种车辆及残疾人专用非机动车辆可进入玄武湖公园。。观光游览、养护、执行公务的特种车辆及残疾人专用非机动车辆可进入玄武湖公园。 -/
def vehicleException (sightseeing maintenance specialVehicle officialDuty dedicatedAccessible nonMotorized : Bool) : Bool := sightseeing || maintenance || (specialVehicle && officialDuty) || (dedicatedAccessible && nonMotorized)
theorem vehicleException_criteria (sightseeing maintenance specialVehicle officialDuty dedicatedAccessible nonMotorized : Bool) : vehicleException sightseeing maintenance specialVehicle officialDuty dedicatedAccessible nonMotorized = (sightseeing || maintenance || (specialVehicle && officialDuty) || (dedicatedAccessible && nonMotorized)) := rfl
example : vehicleException false false false false true true = true := by decide
example : vehicleException false false true false false false = false := by decide
```

</details>

### [南京市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d)

索引公布日 2020-08-07，施行日 2020-11-01。

> 第二十条　机关、国有企业事业单位以及使用财政资金的其他组织，应当优先采购有利于环境保护和资源循环利用的办公用品，推广电子化办公，节约使用和重复利用办公用品，会议室等内部办公场所不得使用一次性杯具。
> 鼓励其他企业、社会团体实行电子化办公，节约使用和重复利用办公用品。

[第 20 条 · 内部办公场所一次性杯具 · 查看 Lean 形式化](南京市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内部办公场所一次性杯具。机关、国有企业事业单位及使用财政资金的其他组织，在会议室等内部办公场所不得使用一次性杯具。 -/
def disposableCupUseProhibited
    (governmentBody stateOwnedEnterpriseOrInstitution otherPubliclyFundedOrganization internalOffice disposableCupUse : Bool) : Bool :=
  (governmentBody || stateOwnedEnterpriseOrInstitution || otherPubliclyFundedOrganization) &&
    internalOffice && disposableCupUse

theorem publicly_funded_office_disposable_cup_use_prohibited (governmentBody stateOwned : Bool) :
    disposableCupUseProhibited governmentBody stateOwned true true true = true := by
  simp [disposableCupUseProhibited]

example : disposableCupUseProhibited false true false true true = true := by decide
example : disposableCupUseProhibited true false false false true = false := by decide
```

</details>

> 第四十条　本市实行生活垃圾处置生态补偿制度。产生生活垃圾的区需要跨区域处置生活垃圾的，应当按照谁受益、谁补偿的原则，根据跨区域处置的生活垃圾种类和数量，向接纳生活垃圾的区支付生活垃圾处置生态补偿费用。

[第 40 条 · 跨区域生活垃圾处置的生态补偿 · 查看 Lean 形式化](南京市生活垃圾管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域生活垃圾处置的生态补偿。产生生活垃圾的区需要跨区域处置时，按垃圾种类和数量向接纳区支付生态补偿费用。 -/
def compensationBasis (generatingDistrict needsCrossRegionDisposal : Bool) (wasteType quantity : Nat) :
    Option (Nat × Nat) :=
  if generatingDistrict && needsCrossRegionDisposal then some (wasteType, quantity) else none

theorem cross_region_disposal_requires_type_and_quantity_based_compensation (wasteType quantity : Nat) :
    compensationBasis true true wasteType quantity = some (wasteType, quantity) := by
  rfl

example : compensationBasis true true 2 120 = some (2, 120) := by decide
example : compensationBasis true false 2 120 = none := by decide
```

</details>

### [南京市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c)

索引公布日 2021-09-30，施行日 2021-11-01。

> 第十七条　电梯制造单位或者电梯销售单位应当对其制造安装、销售经营的电梯承担保修责任。在保修期内提供涉及电梯质量问题的修理服务，不得收取修理或者更换零部件费用，法律、法规另有规定的除外。最低保修期限为自电梯安装监督检验合格之日起五年。

[第 17 条 · 最低保修期限及保修期内免费修理 · 查看 Lean 形式化](南京市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 最低保修期限及保修期内免费修理。以安装监督检验合格为起算点，最低保修期为五年。保修期内涉及质量问题的修理不得收取修理费或零部件更换费，法律、法规另有规定除外。 -/
def minimumWarrantyYears (yearsFromPassingInspection : Nat) : Bool :=
  decide (5 ≤ yearsFromPassingInspection)

def warrantyChargeForbidden (underWarranty qualityIssue legalException : Bool) : Bool :=
  underWarranty && qualityIssue && !legalException

theorem coveredQualityRepairCannotBeCharged :
    warrantyChargeForbidden true true false = true := by decide

example : minimumWarrantyYears 5 = true := by decide
example : minimumWarrantyYears 4 = false := by decide
example : warrantyChargeForbidden true true true = false := by decide
```

</details>

> 第四十五条　市场监管行政主管部门应当制定年度电梯安全监督检查计划，对下列在用电梯实施重点安全监督检查：
> （一）公众聚集场所的电梯；
> （二）易燃易爆危险场所使用的防爆电梯；
> （三）超高层建筑的电梯；
> （四）困人故障率高且发生过安全事故的电梯；
> （五）困人故障率高且使用期限超过十五年的高层建筑电梯；
> （六）其他应当实施重点安全监督检查的电梯。

[第 45 条 · 在用电梯重点监督检查范围 · 查看 Lean 形式化](南京市电梯安全条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在用电梯重点监督检查范围。在用电梯满足任一法定情形即实施重点监督检查。其中高层建筑电梯须同时满足困人故障率高与使用超过十五年，才能单独依据第五项纳入。 -/
def priorityElevatorInspection (inUse publicVenue hazardousExplosionProof superHighRise
    highEntrapmentRate priorAccident highRise otherGround : Bool) (yearsInUse : Nat) : Bool :=
  inUse && (publicVenue || hazardousExplosionProof || superHighRise ||
    (highEntrapmentRate && priorAccident) ||
    (highEntrapmentRate && highRise && decide (15 < yearsInUse)) || otherGround)

theorem olderHighRiseWithHighEntrapmentRatePrioritized (yearsInUse : Nat)
    (older : 15 < yearsInUse) :
    priorityElevatorInspection true false false false true false true false yearsInUse = true := by
  simp [priorityElevatorInspection, older]

example : priorityElevatorInspection true false false false true false true false 16 = true := by decide
example : priorityElevatorInspection true false false false true false true false 15 = false := by decide
```

</details>

### [南京市知识产权促进和保护条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767)

索引公布日 2025-08-11，施行日 2025-10-01。

> 第二十四条　市、区人民政府和江北新区管理机构应当综合运用法律、行政、经济、技术、社会治理等多种手段，推动建立行政、司法、仲裁、调解和行业自律、公民诚信等协同配合的知识产权保护体系。
> 市、区人民政府和江北新区管理机构及其有关部门加强知识产权快速协同保护机制建设，支持知识产权保护中心、维权援助中心等根据区域产业特色，面向重点产业、重点领域开展专利预审、专利分析、知识产权保护协作、知识产权维权援助等快速协同保护工作。

[第 24 条 · 知识产权快速协同保护的支持方向 · 查看 Lean 形式化](南京市知识产权促进和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权快速协同保护的支持方向。仅刻画保护中心、维权援助中心等依区域产业特色、面向重点产业或重点领域开展快速协同保护的方向。 -/
def article24FitsSupportDirection
    (fitsRegionalIndustry priorityIndustry priorityField : Bool) : Bool :=
  fitsRegionalIndustry && (priorityIndustry || priorityField)

theorem article24_priority_field_suffices :
    article24FitsSupportDirection true false true = true := by decide

example : article24FitsSupportDirection true true false = true := by decide
example : article24FitsSupportDirection false true true = false := by decide
```

</details>

> 第三十条　负有知识产权管理职责的部门按照各自职责加强知识产权检验鉴定专业化、规范化建设，推动南京都市圈、长三角区域知识产权检验鉴定结果互认、专家资源共享。
> 知识产权检验鉴定机构以及其他为知识产权技术事实和专业问题提供协助服务的机构，应当恪守独立、客观、中立、公正的职业操守，对其出具的结论负责。

[第 30 条 · 知识产权技术事实和专业问题的协助服务机构 · 查看 Lean 形式化](南京市知识产权促进和保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权技术事实和专业问题的协助服务机构。独立、客观、中立、公正及对结论负责均为条文列明的要求。 -/
def article30MeetsInstitutionDuties
    (independent objective neutral fair accountable : Bool) : Bool :=
  independent && objective && neutral && fair && accountable

theorem article30_conclusion_accountability_required :
    article30MeetsInstitutionDuties true true true true false = false := by decide

example : article30MeetsInstitutionDuties true true true true true = true := by decide
example : article30MeetsInstitutionDuties true false true true true = false := by decide
```

</details>

> 第五十二条　对在知识产权促进和保护工作中出现失误或者偏差，但符合规定条件且勤勉尽责，未牟取私利的，依法予以免责或者减轻责任。

[第 52 条 · 全文 · 查看 Lean 形式化](南京市知识产权促进和保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。知识产权工作失误符合规定、勤勉且未牟私利时依法免责或减轻。 -/
def intellectualPropertyErrorRelief52 (ipPromotionOrProtection errorOrDeviation eligibilityConditions diligent personalGain : Bool) : Bool := ipPromotionOrProtection && errorOrDeviation && eligibilityConditions && diligent && !personalGain
theorem intellectualPropertyErrorRelief52Positive : intellectualPropertyErrorRelief52 true true true true false = true := rfl
example : intellectualPropertyErrorRelief52 true true true true false = true := rfl
example : intellectualPropertyErrorRelief52 true true true true true = false := rfl
```

</details>

### [南京市社会信用条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424)

索引公布日 2020-01-16，施行日 2020-07-01。

> 第二十六条　公共信用信息提供单位负责记录本单位履行职责过程中形成的公共信用信息，并根据公共信用信息目录清单要求，向市公共信用信息归集和服务平台进行归集。
> 公共信用信息提供单位应当及时、准确、全面地履行归集义务，不得以业务信息系统管理权限等理由拒绝归集公共信用信息，已通过国家、省行业管理信用信息系统共享的公共信用信息除外。

[第 26 条 · 公共信用信息提供单位的归集义务 · 查看 Lean 形式化](南京市社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共信用信息提供单位的归集义务。提供单位归集其履职过程中形成并在目录清单要求范围内的信息。已经通过国家或省行业管理信用信息系统共享的信息适用例外。 -/
def collectionRequired
    (provider dutyGenerated requiredByCatalog sharedNationally sharedProvincially : Bool) : Bool :=
  provider && dutyGenerated && requiredByCatalog && !(sharedNationally || sharedProvincially)

theorem provincialSharingExemptsCollection
    (provider dutyGenerated requiredByCatalog sharedNationally : Bool) :
    collectionRequired provider dutyGenerated requiredByCatalog sharedNationally true = false := by
  simp [collectionRequired]

example : collectionRequired true true true false false = true := by decide
example : collectionRequired true true true true false = false := by decide
```

</details>

> 第六十五条　信用服务机构出具的下列社会信用报告应当由应用或者购买单位及时推送到市公共信用信息归集和服务平台：
> （一）在行政审批、政府采购、政府投资工程建设招标投标、政策扶持资金分配审批中出具的社会信用报告；
> （二）在行政管理活动中要求行政管理对象提供的社会信用报告。

[第 65 条 · 应用或购买单位推送社会信用报告 · 查看 Lean 形式化](南京市社会信用条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应用或购买单位推送社会信用报告。信用服务机构在列举的四类业务中出具的报告，或行政管理中要求行政管理对象提供的报告，由应用或购买单位及时推送至市平台。 -/
def reportSubmissionRequired
    (issuedByCreditService used purchased approval procurement
      publicProjectTender policyFunding requiredOfManagedParty : Bool) : Bool :=
  issuedByCreditService && (used || purchased) &&
    (approval || procurement || publicProjectTender || policyFunding || requiredOfManagedParty)

theorem purchasedProcurementReportRequiresSubmission
    (used approval publicProjectTender policyFunding requiredOfManagedParty : Bool) :
    reportSubmissionRequired true used true approval true
      publicProjectTender policyFunding requiredOfManagedParty = true := by
  simp [reportSubmissionRequired]

example : reportSubmissionRequired true false true false true false false false = true := by decide
example : reportSubmissionRequired true true false false false false false false = false := by decide
```

</details>

### [南京市社会治理促进条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db)

索引公布日 2021-02-02，施行日 2021-03-10。

> 第四条　坚持和完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，提高社会治理社会化、法治化、智能化、专业化水平。

[第 4 条 · 体系组成 · 查看 Lean 形式化](南京市社会治理促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体系组成。社会治理体系同时具备七项制度要素。 -/
def governanceStructure4 (partyLeadership governmentResponsibility consultation socialCoordination publicParticipation legalSupport techSupport : Bool) : Bool := partyLeadership && governmentResponsibility && consultation && socialCoordination && publicParticipation && legalSupport && techSupport
theorem governanceStructure4Positive : governanceStructure4 true true true true true true true = true := rfl
example : governanceStructure4 true true true true true true true = true := rfl
example : governanceStructure4 true true true true false true true = false := rfl
```

</details>

> 第九条　加强与长三角区域和南京都市圈社会治理工作的合作交流，推动市域社会治理平台互联互通、生态环境共保联治、公共服务便利共享，对跨市域重大灾害事故和传染病疫情联防联控，促进区域社会治理一体化建设。

[第 9 条 · 区域协作事项节选 · 查看 Lean 形式化](南京市社会治理促进条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协作事项节选。在长三角区域和南京都市圈推进治理平台互联、环境共保和公共服务共享。 -/
def regionalCooperation9 (deltaRegion nanjingMetro platformInterop sharedEnvironment sharedPublicServices : Bool) : Bool := (deltaRegion || nanjingMetro) && platformInterop && sharedEnvironment && sharedPublicServices
theorem regionalCooperation9Positive : regionalCooperation9 false true true true true = true := rfl
example : regionalCooperation9 false true true true true = true := rfl
example : regionalCooperation9 false false true true true = false := rfl
```

</details>

> 第二十五条　社会治安防控工作应当坚持预防为主、打防并举、专群结合、群防群治的原则，形成城乡统筹布局、网上网下融合、人技物防结合、打防管控一体的大防控工作格局。

[第 25 条 · 原则部分 · 查看 Lean 形式化](南京市社会治理促进条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原则部分。社会治安防控须实行预防为主、打防并举、专群结合和群防群治。 -/
def publicSafetyPrinciples25 (preventionFirst enforcementAndPrevention specialistAndPublic collectivePrevention : Bool) : Bool := preventionFirst && enforcementAndPrevention && specialistAndPublic && collectivePrevention
theorem publicSafetyPrinciples25Positive : publicSafetyPrinciples25 true true true true = true := rfl
example : publicSafetyPrinciples25 true true true true = true := rfl
example : publicSafetyPrinciples25 false true true true = false := rfl
```

</details>

> 第三十条　公安机关、人民检察院、人民法院应当依据法律、行政法规和国家有关规定，依法惩处黑恶势力犯罪、严重暴力犯罪和侵财型犯罪等，有效治理通讯网络诈骗、金融诈骗、非法集资、传销、危害食品药品安全等违法犯罪活动。

[第 30 条 · 全文 · 查看 Lean 形式化](南京市社会治理促进条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。公安机关、检察机关、人民法院依据法定规范治理所列违法犯罪。 -/
def enforcementDuty30 (police procuratorate court coveredConduct lawfulBasis : Bool) : Bool := (police || procuratorate || court) && coveredConduct && lawfulBasis
theorem enforcementDuty30Positive : enforcementDuty30 false true false true true = true := rfl
example : enforcementDuty30 false true false true true = true := rfl
example : enforcementDuty30 false true false true false = false := rfl
```

</details>

> 第三十九条　构建预防和应对突发事件的公共空间和集疏运体系，开展防灾减灾、冗余设施和空间的复合利用，完善体育场馆、会展场馆、公园绿地和对外交通干线及设施等应急使用功能建设，提高应急处置能力。

[第 39 条 · 全文 · 查看 Lean 形式化](南京市社会治理促进条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。应急建设包括公共空间、集疏运体系、防灾减灾、冗余资源复用和设施应急功能。 -/
def emergencyPlanning39 (publicSpace distributionNetwork disasterReduction redundantCapacity emergencyFacilityFunctions : Bool) : Bool := publicSpace && distributionNetwork && disasterReduction && redundantCapacity && emergencyFacilityFunctions
theorem emergencyPlanning39Positive : emergencyPlanning39 true true true true true = true := rfl
example : emergencyPlanning39 true true true true true = true := rfl
example : emergencyPlanning39 true true true false true = false := rfl
```

</details>

> 第四十六条　镇人民政府（街道办事处）应当加强对规模较小、组织较为松散的社区服务类、文化体育类村（居）民活动团体的服务和管理，促进村（居）民情感共同体建设。
> 鼓励和支持社会组织在社区开展服务，支持党组织健全、公益性质明确、管理规范的社会组织参与社区公益服务，优先承接社区公共服务项目。

[第 46 条 · 第二款社会组织优先承接社区公共服务项目 · 查看 Lean 形式化](南京市社会治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款社会组织优先承接社区公共服务项目。以党组织健全、公益性质明确、管理规范为触发优先支持的三个并列条件 -/
def communityServicePrioritySupport (soundPartyOrganization clearPublicBenefit
    standardizedManagement prioritySupported : Bool) : Bool :=
  !(soundPartyOrganization && clearPublicBenefit && standardizedManagement)
    || prioritySupported

theorem prioritySupportMissingWhenCriteriaMet :
    communityServicePrioritySupport true true true false = false := by decide

example : communityServicePrioritySupport true true true true = true := by decide
example : communityServicePrioritySupport true true false false = true := by decide
```

</details>

> 第五十一条　专职网格员是社区工作者的组成部分，在村（居）民委员会的安排下，做好网格日常走访巡查、村（居）民意见收集、协助排查处置网格内民间纠纷、排查上报网格内社会治安问题和公共安全隐患等工作。
> 镇人民政府（街道办事处）应当统筹协调处理网格员收集的事件信息，按照法律规定实施相对集中行政处罚权以及相关行政强制措施。对于不属于镇人民政府（街道办事处）职责范围的事项，应当统筹协调区级有关职能部门开展专项执法或者联合执法。

[第 51 条 · 第二款职责范围外事项的协调执法 · 查看 Lean 形式化](南京市社会治理促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款职责范围外事项的协调执法。对不属于镇人民政府或街道办事处职责范围的事项，应当统筹协调区级有关职能部门开展专项执法或者联合执法 -/
def gridMatterCoordination (withinTownOrSubdistrictScope districtSpecialEnforcement
    districtJointEnforcement : Bool) : Bool :=
  withinTownOrSubdistrictScope || districtSpecialEnforcement || districtJointEnforcement

theorem outsideScopeRequiresDistrictCoordination (special joint : Bool) :
    gridMatterCoordination false special joint = true ↔
      special = true ∨ joint = true := by
  cases special <;> cases joint <;> decide

example : gridMatterCoordination false false true = true := by decide
example : gridMatterCoordination false true false = true := by decide
example : gridMatterCoordination false false false = false := by decide
```

</details>

### [南京市科学技术协会条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995)

索引公布日 1998-07-01。

> 第五条　科协贯彻国家科学技术工作基本方针，弘扬"尊重知识、尊重人才"的风尚，倡导献身、创新、求实、协作的精神，树立良好的职业道德。

[第 5 条 · 全文 · 查看 Lean 形式化](南京市科学技术协会条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。科协贯彻国家科技方针并倡导尊重知识人才、求实协作与职业道德。 -/
def scienceAssociationEthos5 (scienceAssociation nationalPolicy respectKnowledgeTalent integrityInnovationCooperation professionalEthics : Bool) : Bool := scienceAssociation && nationalPolicy && respectKnowledgeTalent && integrityInnovationCooperation && professionalEthics
theorem scienceAssociationEthos5Positive : scienceAssociationEthos5 true true true true true = true := rfl
example : scienceAssociationEthos5 true true true true true = true := rfl
example : scienceAssociationEthos5 true true true false true = false := rfl
```

</details>

> 第六条　市、区、县科协按其章程独立设立，依法取得社会团体法人资格。

[第 6 条 · 全文 · 查看 Lean 形式化](南京市科学技术协会条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市区县科协依章程独立设立并依法取得社团法人资格。 -/
def scienceAssociationStatus6 (city district county underCharter independentEstablishment lawfulQualification : Bool) : Bool := (city || district || county) && underCharter && independentEstablishment && lawfulQualification
theorem scienceAssociationStatus6Positive : scienceAssociationStatus6 false false true true true true = true := rfl
example : scienceAssociationStatus6 false false true true true true = true := rfl
example : scienceAssociationStatus6 false false true true false true = false := rfl
```

</details>

> 第九条　科协的经费主要用于本条例和科协章　程所规定的各项事业及业务活动的开展，其经费支出应当严格执行国家有关规定，并接受有关部门的审计、检查和监督。

[第 9 条 · 科协经费支出的合规及受监督要求 · 查看 Lean 形式化](南京市科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科协经费支出的合规及受监督要求。科协经费支出须执行国家有关规定，且接受有关部门审计、检查和监督。 -/
def spendingMeetsRequirements
    (followsNationalRules acceptsAudit acceptsInspection acceptsSupervision : Bool) : Bool :=
  followsNationalRules && acceptsAudit && acceptsInspection && acceptsSupervision

theorem supervisionRequiredForSpending :
    spendingMeetsRequirements true true true false = false := by decide

example : spendingMeetsRequirements true true true true = true := by decide
example : spendingMeetsRequirements false true true true = false := by decide
example : spendingMeetsRequirements true false true true = false := by decide
```

</details>

> 第十四条　在科协工作或在科学技术活动中做出突出贡献的团体和个人，应当给予表彰和奖励。

[第 14 条 · 团体和个人的表彰奖励条件 · 查看 Lean 形式化](南京市科学技术协会条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 团体和个人的表彰奖励条件。团体或个人在科协工作或科学技术活动中做出突出贡献的，应得到表彰和奖励。 -/
def commendationAndRewardRequired
    (outstandingInAssociationWork outstandingInScienceAndTechnology : Bool) : Bool :=
  outstandingInAssociationWork || outstandingInScienceAndTechnology

theorem eitherContributionQualifies :
    commendationAndRewardRequired true false = true ∧
    commendationAndRewardRequired false true = true := by decide

example : commendationAndRewardRequired true true = true := by decide
example : commendationAndRewardRequired false false = false := by decide
```

</details>

### [南京市科学技术普及条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c)

索引公布日 2009-05-20。

> 第十七条　科学研究和技术开发机构、高等院校应当将科普工作纳入工作计划，发挥科学技术工作者和教师在科普工作中的作用，组织、支持和鼓励其结合本职工作举办科普讲座，提供科普咨询，进行科普宣传。
> 科学研究和技术开发机构、高等院校的实验室、陈列室和其他具有科普功能的设施，应当创造条件向公众开放。

[第 17 条 · 科研、技术开发机构和高校的设施开放 · 查看 Lean 形式化](南京市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研、技术开发机构和高校的设施开放。规定主体的实验室、陈列室以及其他有科普功能的设施应当创造条件向公众开放。 -/
inductive OutreachFacility
  | laboratory
  | gallery
  | other

def facilityOpeningApplies (coveredInstitution : Bool) (facility : OutreachFacility)
    (hasPopularizationFunction : Bool) : Prop :=
  coveredInstitution = true ∧
    (match facility with
    | .laboratory | .gallery => True
    | .other => hasPopularizationFunction = true)

theorem other_facility_requires_popularization_function {institution functionPresent : Bool}
    (h : facilityOpeningApplies institution .other functionPresent) :
    functionPresent = true :=
  h.2

example : facilityOpeningApplies true .other true := by unfold facilityOpeningApplies; decide
example : ¬ facilityOpeningApplies true .other false := by unfold facilityOpeningApplies; decide
```

</details>

> 第三十三条　科普经费、科普基金、单位或者个人捐赠用于科普事业的财产，必须用于科普事业，任何单位和个人不得截留、挪用。

[第 33 条 · 科普经费、基金及定向捐赠财产 · 查看 Lean 形式化](南京市科学技术普及条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普经费、基金及定向捐赠财产。三类受约束资产应当用于科普事业，任何单位和个人不得截留或挪用。 -/
def outreachAssetCompliance (publicFunding outreachFund designatedDonation usedForOutreach
    withheld diverted : Bool) : Prop :=
  (publicFunding = true ∨ outreachFund = true ∨ designatedDonation = true) →
    usedForOutreach = true ∧ withheld = false ∧ diverted = false

theorem designated_donation_requires_no_withholding_or_diversion
    {funding fund use withheld diverted : Bool}
    (h : outreachAssetCompliance funding fund true use withheld diverted) :
    withheld = false ∧ diverted = false :=
  (h (Or.inr (Or.inr rfl))).2

example : outreachAssetCompliance false false true true false false := by
  unfold outreachAssetCompliance
  decide
example : ¬ outreachAssetCompliance false false true true true false := by
  unfold outreachAssetCompliance
  decide
```

</details>

### [南京市科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07)

索引公布日 2024-01-23，施行日 2024-03-01。

> 第八条　市、区人民政府和江北新区管理机构应当按照国家和省、市有关规定，确保财政用于科学技术经费的增长幅度高于财政经常性收入的增长幅度，确保财政对科技投入的力度只增不减，加大财政科技资金对基础研究的支持力度；改进财政科技投入方式，引导推动全社会科学技术研究开发经费持续稳定增长。

[第 8 条 · 市、区人民政府和江北新区管理机构的两项财政科技投入要求 · 查看 Lean 形式化](南京市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区人民政府和江北新区管理机构的两项财政科技投入要求。财政科技经费增幅应严格高于财政经常性收入增幅，财政对科技投入力度应只增不减。 -/
def fiscalScienceFundingMet (scienceGrowth recurringRevenueGrowth previousEffort currentEffort : Int) : Prop :=
  recurringRevenueGrowth < scienceGrowth ∧ previousEffort ≤ currentEffort

theorem equalGrowthFailsFundingRule (growth previousEffort currentEffort : Int) :
    ¬ fiscalScienceFundingMet growth growth previousEffort currentEffort := by
  intro h
  exact (Int.lt_irrefl growth) h.1

example : fiscalScienceFundingMet 5 4 10 10 := by
  unfold fiscalScienceFundingMet
  decide

example : ¬ fiscalScienceFundingMet 5 4 10 9 := by
  unfold fiscalScienceFundingMet
  decide
```

</details>

> 第十四条　围绕本市产业发展需要，健全需求导向和问题导向的科技计划项目形成机制，注重从企业和产业实践中提出应用研究任务，聚焦战略性新兴产业培育、高新技术产业发展和传统产业转型升级，引导龙头企业、领军型企业等开展关键核心技术攻关和产业共性技术研发。

[第 14 条 · 项目形成机制 · 查看 Lean 形式化](南京市科学技术进步条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目形成机制。科技项目应回应本市产业需求，结合问题与企业产业实践形成。 -/
def scienceProjectDemand14 (localIndustryDevelopment demandDriven problemDriven enterpriseOrIndustryPractice : Bool) : Bool := localIndustryDevelopment && demandDriven && problemDriven && enterpriseOrIndustryPractice
theorem scienceProjectDemand14Positive : scienceProjectDemand14 true true true true = true := rfl
example : scienceProjectDemand14 true true true true = true := rfl
example : scienceProjectDemand14 true true false true = false := rfl
```

</details>

> 第二十二条　支持企业通过研发合作、平台共建、成果共享等方式参与实验室、新型研究开发机构、博士后工作站等建设，并按照规定给予资金、政策扶持。

[第 22 条 · 全文 · 查看 Lean 形式化](南京市科学技术进步条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。企业以规定方式参与所列科研机构建设，可按规定获取资金政策扶持。 -/
def enterpriseResearchSupport22 (enterprise jointResearch sharedPlatform sharedResults eligibleInstitution prescribedConditions : Bool) : Bool := enterprise && (jointResearch || sharedPlatform || sharedResults) && eligibleInstitution && prescribedConditions
theorem enterpriseResearchSupport22Positive : enterpriseResearchSupport22 true false true false true true = true := rfl
example : enterpriseResearchSupport22 true false true false true true = true := rfl
example : enterpriseResearchSupport22 true false true false true false = false := rfl
```

</details>

> 第四十一条　支持在本市建设国家实验室、全国重点实验室、省实验室、省重点实验室、市重点实验室，开展战略性、前瞻性、系统性的基础研究、应用基础研究和关键核心技术攻关。

[第 41 条 · 扶持对象 · 查看 Lean 形式化](南京市科学技术进步条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扶持对象。本市支持建设法定类别实验室开展基础研究及关键技术攻关。 -/
def laboratorySupport41 (locatedInCity nationalLab nationalKeyLab provincialLab provincialKeyLab cityKeyLab : Bool) : Bool := locatedInCity && (nationalLab || nationalKeyLab || provincialLab || provincialKeyLab || cityKeyLab)
theorem laboratorySupport41Positive : laboratorySupport41 true false false false false true = true := rfl
example : laboratorySupport41 true false false false false true = true := rfl
example : laboratorySupport41 false false false false false true = false := rfl
```

</details>

> 第四十四条　利用财政性资金设立的科学技术研究开发机构、高等学校以及其他从事科研活动的事业单位，按照国家和省、市有关规定，扩大选人用人、职称评审、薪酬分配、机构设置、科研立项、设备采购、成果处置等方面的自主权；以市场委托方式取得的项目经费，在纳入本单位财务统一管理的前提下，可以按照委托方要求或者合同约定的方式使用。

[第 44 条 · 本条所列科研等单位以市场委托方式取得的项目经费 · 查看 Lean 形式化](南京市科学技术进步条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条所列科研等单位以市场委托方式取得的项目经费。项目经费须纳入本单位财务统一管理，方可依委托方要求或者合同约定的方式使用。 -/
def marketCommissionUseAllowed (unifiedManagement followsClient followsContract : Bool) : Bool :=
  unifiedManagement && (followsClient || followsContract)

theorem marketCommissionFundsRequireUnifiedManagement (client contract : Bool) :
    marketCommissionUseAllowed false client contract = false := by
  rfl

example : marketCommissionUseAllowed true false true = true := by decide
example : marketCommissionUseAllowed false true false = false := by decide
example : marketCommissionUseAllowed true false false = false := by decide
```

</details>

### [南京市管线管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83)

索引公布日 2018-08-13，施行日 2018-09-01。

> 第十一条　地下管线自道路红线向道路中心线方向，路东、路北敷设的管线为电力、再生水、供水（输水）、排水（雨水、污水）；路西、路南敷设的管线为通信、公共安全、热力、供水（配水）、燃气、排水（雨水、污水）。

[第 11 条 · 全文 · 查看 Lean 形式化](南京市管线管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。从道路红线向中心线依次敷设。东、北侧为电力、再生水、输水、排水；西、南侧为通信、公共安全、热力、配水、燃气、排水。 -/
inductive PipeGroup11 where
  | eastNorth | westSouth

inductive UndergroundPipe11 where
  | electricity | reclaimedWater | waterTransmission | drainage
  | communications | publicSafety | heating | waterDistribution | gas
  deriving DecidableEq

def pipesBySide11 : PipeGroup11 → List UndergroundPipe11
  | .eastNorth => [.electricity, .reclaimedWater, .waterTransmission, .drainage]
  | .westSouth => [.communications, .publicSafety, .heating, .waterDistribution, .gas, .drainage]

theorem waterTransmissionEastNorth11 : UndergroundPipe11.waterTransmission ∈ pipesBySide11 .eastNorth := by decide
example : UndergroundPipe11.drainage ∈ pipesBySide11 .westSouth := by decide
example : UndergroundPipe11.drainage ∈ pipesBySide11 .eastNorth := by decide
example : UndergroundPipe11.waterDistribution ∉ pipesBySide11 .eastNorth := by decide
```

</details>

> 第二十九条　新建城乡基础设施应当同步敷设管线。城乡建设行政主管部门应当统筹做好管线敷设工作，及时通知相关管线产权、管理单位，按照规划和管线敷设要求预留管线支管和接口。
> 不能同步敷设的，由管线行业主管部门报经城乡建设行政主管部门同意后，可以暂缓敷设，但应当按照规划要求预留管位。

[第 29 条 · 新建城乡基础设施不能同步敷设管线时 · 查看 Lean 形式化](南京市管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建城乡基础设施不能同步敷设管线时。暂缓敷设须经管线行业主管部门报城乡建设行政主管部门同意，并按规划预留管位。 -/
def deferredLayingPasses (reportedAndApproved positionReservedAsPlanned : Bool) : Bool :=
  reportedAndApproved && positionReservedAsPlanned

theorem deferredLaying_requires_reserved_position
    (reportedAndApproved positionReservedAsPlanned : Bool)
    (passed : deferredLayingPasses reportedAndApproved positionReservedAsPlanned = true) :
    positionReservedAsPlanned = true := by
  cases reportedAndApproved <;> cases positionReservedAsPlanned <;>
    simp [deferredLayingPasses] at passed ⊢

example : deferredLayingPasses true true = true := rfl
example : deferredLayingPasses true false = false := rfl
```

</details>

> 第四十四条　管廊本体及其附属设施的维护和运营管理由管廊管理单位负责，纳入管廊的管线维护以及日常管理由管线产权、管理单位负责；双方另有约定的除外。
> 管廊实行有偿使用制度，管线产权、管理单位应当支付管廊入廊费和日常维护管理费。具体办法由市人民政府制定。

[第 44 条 · 双方未另作约定时的管廊设施及入廊管线管理分工 · 查看 Lean 形式化](南京市管线管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 双方未另作约定时的管廊设施及入廊管线管理分工。管廊管理单位负责管廊本体及附属设施，管线产权、管理单位负责入廊管线。 -/
inductive MaintenanceParty where
  | corridorManager
  | pipelineOwnerOrManager
  deriving DecidableEq

def defaultResponsibilitiesPass (corridorFacilities enclosedPipeline : MaintenanceParty) : Bool :=
  decide (corridorFacilities = .corridorManager) &&
    decide (enclosedPipeline = .pipelineOwnerOrManager)

theorem defaultResponsibilities_require_both_assignments
    (corridorFacilities enclosedPipeline : MaintenanceParty) :
    defaultResponsibilitiesPass corridorFacilities enclosedPipeline = true ↔
      corridorFacilities = .corridorManager ∧ enclosedPipeline = .pipelineOwnerOrManager := by
  cases corridorFacilities <;> cases enclosedPipeline <;> decide

example : defaultResponsibilitiesPass .corridorManager .pipelineOwnerOrManager = true := rfl
example : defaultResponsibilitiesPass .corridorManager .corridorManager = false := rfl
```

</details>

### [南京市红色文化资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590)

索引公布日 2021-06-10，施行日 2021-07-01。

> 第十三条　根据资源调查、收集、整理情况，区、江北新区文化和旅游行政主管部门会同党史部门提出红色文化资源认定建议名单，经区人民政府、江北新区管理机构同意后报送市红色文化资源保护利用联席会议。
> 市红色文化资源保护利用联席会议应当组织专家委员会进行资源认定和级别评审，提出红色文化资源名单，由市人民政府核定后公布。
> 有关单位和个人可以向文化和旅游行政主管部门、党史部门提出红色文化资源认定申请，认定程序参照前款规定执行。

[第 13 条 · 红色文化资源认定名单的公布流程 · 查看 Lean 形式化](南京市红色文化资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化资源认定名单的公布流程。市联席会议组织专家委员会进行认定及级别评审并提出名单，名单由市人民政府核定后公布。 -/
def resourceListReadyToPublish
    (recognitionAndGrading listProposed municipalApproval : Bool) : Bool :=
  recognitionAndGrading && listProposed && municipalApproval

theorem municipalApprovalCompletesPublicationPrerequisites :
    resourceListReadyToPublish true true true = true := by decide

example : resourceListReadyToPublish true true false = false := by decide
example : resourceListReadyToPublish false true true = false := by decide
```

</details>

> 第四十二条　违反本条例规定，在红色文化资源保护范围内从事有损不可移动红色文化资源环境和氛围以及违反公序良俗活动的，保护责任人应当及时劝阻；不听劝阻的，由文化和旅游行政主管部门给予批评教育，责令改正；拒不改正的，给予警告或者通报批评；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。

[第 42 条 · 保护范围内已认定违规活动的劝阻和整改 · 查看 Lean 形式化](南京市红色文化资源保护利用条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内已认定违规活动的劝阻和整改。已认定属本条所列违规活动的，应及时劝阻。不听劝阻的，给予批评教育并责令改正。拒不改正的，给予警告或者通报批评。 -/
inductive ProtectionResponse where
  | noResponseUnderThisRule
  | deterPromptly
  | educateAndOrderCorrection
  | warnOrPubliclyCriticize
  deriving DecidableEq

def protectionResponse (coveredViolation ignoredDiscouragement refusedCorrection : Bool) :
    ProtectionResponse :=
  if coveredViolation then
    if ignoredDiscouragement then
      if refusedCorrection then .warnOrPubliclyCriticize else .educateAndOrderCorrection
    else .deterPromptly
  else .noResponseUnderThisRule

theorem ignoredDiscouragementRequiresCorrection :
    protectionResponse true true false = .educateAndOrderCorrection := by decide

example : protectionResponse true true true = .warnOrPubliclyCriticize := by decide
example : protectionResponse true false false = .deterPromptly := by decide
example : protectionResponse false false false = .noResponseUnderThisRule := by decide
```

</details>

### [南京市老山景区保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b)

索引公布日 2012-10-22，施行日 2013-05-01。

> 第十七条　景区内的河床、溪流、沼泽、湖泊等，除按照景区规划的要求进行整治、利用外，应当保持原貌，不得截流、改向、填堵或者进行其他改变。

[第 17 条 · 景区水体与相关地貌原貌保护 · 查看 Lean 形式化](南京市老山景区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区水体与相关地貌原貌保护。原貌应当保持，按景区规划要求进行整治、利用的情形除外。 -/
def scenicWaterPreservationCheck
    (changesOriginalCondition planCompliantRestorationOrUse : Bool) : Bool :=
  !changesOriginalCondition || planCompliantRestorationOrUse

theorem changeRequiresScenicPlanException (planCompliant : Bool) :
    scenicWaterPreservationCheck true planCompliant = planCompliant := by
  simp [scenicWaterPreservationCheck]

example : scenicWaterPreservationCheck true true = true := by decide
example : scenicWaterPreservationCheck true false = false := by decide
example : scenicWaterPreservationCheck false false = true := by decide
```

</details>

> 第三十二条　景区内观光游览的交通工具以生态承载能力为限，实行总量控制。
> 观光游览等经营服务的交通工具应当使用电力、天然气等清洁能源，按照规定配备安全、卫生设施，按照指定线路和站点行驶或者停靠。

[第 32 条 · 观光游览交通工具总量与经营服务车辆要求 · 查看 Lean 形式化](南京市老山景区保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 观光游览交通工具总量与经营服务车辆要求。观光游览交通工具总量以生态承载能力为限，所涉经营服务车辆应满足清洁能源、规定设施和指定线路站点要求。 -/
def scenicTourVehicleCheck (vehicleCount capacityLimit : Nat)
    (cleanEnergy requiredSafetyAndSanitation designatedRouteAndStops : Bool) : Bool :=
  decide (vehicleCount ≤ capacityLimit) &&
    cleanEnergy && requiredSafetyAndSanitation && designatedRouteAndStops

theorem capacityExceededDespiteVehicleCompliance (vehicleCount capacityLimit : Nat)
    (h : ¬ vehicleCount ≤ capacityLimit) :
    scenicTourVehicleCheck vehicleCount capacityLimit true true true = false := by
  simp [scenicTourVehicleCheck, h]

example : scenicTourVehicleCheck 12 12 true true true = true := by decide
example : scenicTourVehicleCheck 13 12 true true true = false := by decide
example : scenicTourVehicleCheck 10 12 true false true = false := by decide
```

</details>

### [南京市航道管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866)

索引公布日 2013-08-06。

> 第二条　本市行政区域内除长江以外内河航道的规划、建设、养护、管理以及其他与通航有关的活动，适用本条例。

[第 2 条 · 全文 · 查看 Lean 形式化](南京市航道管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市长江以外内河航道的通航相关活动在适用范围内。 -/
def waterwayScope2 (inCity inland yangtze navigationActivity : Bool) : Bool := inCity && inland && !yangtze && navigationActivity
theorem waterwayScope2Positive : waterwayScope2 true true false true = true := rfl
example : waterwayScope2 true true false true = true := rfl
example : waterwayScope2 true true true true = false := rfl
```

</details>

> 第九条　调整航道等级、改变航道通航功能的，市交通运输行政主管部门应当进行论证，按照规定程序报经批准。其中降低航道等级或者取消航道功能的，应当召开听证会，充分听取各方意见。

[第 9 条 · 航道等级或通航功能变动的程序 · 查看 Lean 形式化](南京市航道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 航道等级或通航功能变动的程序。调级或变更通航功能须论证和报批。降级或取消功能时还须举行听证。 -/
def channelReviewRequired (gradeAdjusted functionChanged : Bool) : Bool :=
  gradeAdjusted || functionChanged

def channelHearingRequired (downgraded cancelled : Bool) : Bool :=
  downgraded || cancelled

theorem hearing_on_downgrade_or_cancellation (downgraded cancelled : Bool)
    (h : downgraded = true ∨ cancelled = true) :
    channelHearingRequired downgraded cancelled = true := by
  rcases h with hd | hc
  · simp [channelHearingRequired, hd]
  · simp [channelHearingRequired, hc]

example : channelHearingRequired false true = true := by decide
example : channelReviewRequired true false = true ∧
    channelHearingRequired false false = false := by decide
```

</details>

> 第二十四条　码头、港区水域外边线与航道中心线最小距离应当为该航道等级标准船宽的五倍，相应的作业、停泊水域应当设置在航道设计宽度水域以外；相邻的码头之间应当留有保证航道畅通和航行安全的距离。

[第 24 条 · 码头、港区水域外边线及作业、停泊水域 · 查看 Lean 形式化](南京市航道管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 码头、港区水域外边线及作业、停泊水域。外边线至航道中心线距离至少为标准船宽的五倍，作业、停泊水域均须在设计宽度水域外。 -/
def waterfrontLayoutCompliant (standardWidth distance : Nat)
    (operationsOutside berthingOutside : Bool) : Prop :=
  5 * standardWidth ≤ distance ∧ operationsOutside = true ∧ berthingOutside = true

theorem short_distance_fails (standardWidth distance : Nat)
    (h : distance < 5 * standardWidth) :
    ¬ waterfrontLayoutCompliant standardWidth distance true true := by
  intro compliant
  exact (Nat.not_lt_of_ge compliant.1) h

example : waterfrontLayoutCompliant 8 40 true true := by
  unfold waterfrontLayoutCompliant
  decide

example : ¬ waterfrontLayoutCompliant 8 39 true true := by
  unfold waterfrontLayoutCompliant
  decide

example : ¬ waterfrontLayoutCompliant 8 45 true false := by
  unfold waterfrontLayoutCompliant
  decide
```

</details>

### [南京市轨道交通条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202504/t20250407_1191870.shtml)

2025年2月26日市人大常委会修订，3月27日省人大常委会批准，7月1日起施行。

> 第四十一条　列车因故延误或者需要调整首末班车时间，应当通过车站、列车广播系统或者媒体等有效手段及时告知乘客和公众。
> 轨道交通运行过程中发生故障影响运行的，轨道交通经营单位应当组织力量及时排除故障，恢复运行。暂时无法恢复运行的，轨道交通经营单位应当组织乘客疏散和换乘，并及时向市交通运输行政主管部门报告。轨道交通因故障不能正常运行十五分钟以上的，乘客可以要求轨道交通经营单位出具延误证明。

[第 41 条 · 第二款末句 · 查看 Lean 形式化](南京市轨道交通条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第四十一条第二款末句所列的要求出具延误证明条件。 -/
def certificate (faultStop : Prop) (seconds : Nat) : Prop :=
  faultStop ∧ 15 * 60 ≤ seconds

theorem certificateBoundary (seconds : Nat) :
    (¬ certificate True seconds ∧ certificate True (seconds + 1)) ↔ seconds = 899 := by
  simp only [certificate, true_and]
  omega

example : certificate True 900 := ⟨trivial, by decide⟩
```

</details>

> 第四十三条　轨道交通经营单位应当合理设置自动售票设施、具备人工售票功能的客服中心。
> 乘客应当持有效车票或者有效证件乘车，不得无票、持无效车票或者无效证件、冒用他人乘车证件或者持伪造证件乘车，并接受轨道交通经营单位的票务稽查。持单程票的乘客在出站时应当将车票交还。乘客越站乘车的，应当补交超过部分的票款。
> 轨道交通因故障不能正常运行的，轨道交通经营单位应当按照原票价退还票款。

[第 43 条 · 第三款 · 查看 Lean 形式化](南京市轨道交通条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第四十三条第三款所列的按原票价退款义务。 -/
def refund (faultStop : Prop) : Prop := faultStop

theorem refundWithoutCertificate (faultStop : Prop) (seconds : Nat) :
    (refund faultStop ∧ ¬ certificate faultStop seconds) ↔ faultStop ∧ seconds < 900 := by
  by_cases h : faultStop <;> simp [refund, certificate, h]

example : refund True ∧ ¬ certificate True 899 := by simp [refund, certificate]
```

</details>

> 第六十三条　违反本条例第四十三条第二款规定，乘客无票、持无效车票或者无效证件乘车的，轨道交通经营单位可以按照乘客实际乘车站点补收票款，乘客无法证实起始站点的，可以按照线网最高票价补收票款；乘客冒用他人乘车证件乘坐列车的，轨道交通经营单位可以加收线网最高票价二倍以上十倍以下票款；乘客持伪造证件乘坐列车的，轨道交通经营单位应当向公安机关报告，并可以加收线网最高票价五倍以上十倍以下票款。
> 乘客有冒用他人证件、使用伪造证件乘车和其他逃票行为三次以上的，逃票信息可以依法计入个人信用记录。

[第 63 条 · 第一款后段 · 查看 Lean 形式化](南京市轨道交通条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六十三条第一款。只比较自愿选择行使加收权时的加收幅度，金额单位为分。
不含一般补收票款与伪造证件分支中另有的报告义务。 -/
def borrowed (fare extra : Nat) : Prop := 2 * fare ≤ extra ∧ extra ≤ 10 * fare
def forged (fare extra : Nat) : Prop := 5 * fare ≤ extra ∧ extra ≤ 10 * fare

theorem commonSurcharge (fare extra : Nat) :
    (borrowed fare extra ∧ forged fare extra) ↔ 5 * fare ≤ extra ∧ extra ≤ 10 * fare := by
  unfold borrowed forged
  omega

example : borrowed 800 1600 ∧ ¬ forged 800 1600 := by simp [borrowed, forged]
```

</details>

### [南京市道路交通安全条例](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc)

索引公布日 2019-01-22，施行日 2019-05-01。

> 第三十三条　设置横跨城市道路的物体，下沿距地面不得小于六米；在沿街建筑物上向人行道延伸的物体，下沿距地面不得小于二点五米，外侧边缘距车行道不得小于零点五米。

[第 33 条 · 跨路和向人行道延伸物体的空间净距 · 查看 Lean 形式化](南京市道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨路和向人行道延伸物体的空间净距。横跨城市道路的物体至少有六米下沿净高。沿街建筑物上向人行道延伸的物体至少有二点五米下沿净高，且外侧边缘与车行道至少相距零点五米。模型以厘米为单位。 -/
inductive ClearanceCase where
  | acrossCityRoad
  | fromBuildingOverSidewalk

def meetsClearance (kind : ClearanceCase) (height setback : Nat) : Prop :=
  match kind with
  | .acrossCityRoad => 600 ≤ height
  | .fromBuildingOverSidewalk => 250 ≤ height ∧ 50 ≤ setback

theorem sidewalkProjectionFailsWithShortSetback (height setback : Nat)
    (shortSetback : setback < 50) :
    ¬ meetsClearance .fromBuildingOverSidewalk height setback := by
  intro complies
  exact Nat.not_le_of_gt shortSetback complies.2

example : meetsClearance .acrossCityRoad 600 0 := by unfold meetsClearance; decide
example : meetsClearance .fromBuildingOverSidewalk 250 50 := by unfold meetsClearance; decide
example : ¬ meetsClearance .fromBuildingOverSidewalk 250 49 := by unfold meetsClearance; decide
```

</details>

> 第四十二条　设有公交专用车道的，公共汽车应当在公交专用车道内行驶。转弯或者遇到障碍的，可以临时借用其他车道行驶，但转弯或者超越障碍后应当及时驶回公交专用车道。
> 在公交专用时段内，禁止公共汽车、校车以外的其他车辆进入公交专用车道行驶，但下列情形除外：
> （一）警车、消防车、救护车、工程救险车因执行紧急任务的；
> （二）未设置单独右转弯车道，机动车借用公交专用车道右转弯的；
> （三）交通警察现场指挥其他车辆借用公交专用车道的。

[第 42 条 · 第42条第二款的公交专用时段车道禁入规则 · 查看 Lean 形式化](南京市道路交通安全条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第42条第二款的公交专用时段车道禁入规则。专用时段，公交车和校车以外的车辆禁入。例外为适格车辆执行紧急任务、无单独右转车道时机动车借道右转，以及交警现场指挥借道。 -/
def prohibitedBusLaneEntry (reservedTime busOrSchoolBus eligibleEmergencyVehicle
    onEmergencyDuty motorVehicle turningRight separateRightTurnLane policeOnSiteDirection : Bool) : Bool :=
  reservedTime && !busOrSchoolBus &&
    !(eligibleEmergencyVehicle && onEmergencyDuty) &&
    !(motorVehicle && turningRight && !separateRightTurnLane) && !policeOnSiteDirection

theorem separateTurnLanePrecludesTurnException (eligibleEmergencyVehicle onEmergencyDuty : Bool)
    (noEmergencyException : (eligibleEmergencyVehicle && onEmergencyDuty) = false) :
    prohibitedBusLaneEntry true false eligibleEmergencyVehicle onEmergencyDuty true true true false = true := by
  simp [prohibitedBusLaneEntry, noEmergencyException]

example : prohibitedBusLaneEntry true false false false true true true false = true := by decide
example : prohibitedBusLaneEntry true false false false true true false false = false := by decide
example : prohibitedBusLaneEntry true false true true true false true false = false := by decide
```

</details>

### [南京市遗体和器官捐献条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587)

索引公布日 2015-10-13。

> 第九条　捐献完成后，市红十字会应当为捐献人制作荣誉证书。
> 市红十字会应当为捐献人统一设立纪念场所，定期组织开展悼念活动。
> 市、区人民政府应当对在遗体和器官捐献工作中做出显著成绩的单位、个人予以表彰。

[第 9 条 · 捐献完成后的荣誉证书及显著成绩表彰 · 查看 Lean 形式化](南京市遗体和器官捐献条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献完成后的荣誉证书及显著成绩表彰。捐献完成触发市红十字会制作证书；单位或个人在捐献工作中取得显著成绩触发市、区政府表彰。 -/
def recognitionDuties (donationCompleted significantContribution : Bool) : Bool × Bool :=
  (donationCompleted, significantContribution)

theorem recognitionDutiesWithCompletedDonation (significantContribution : Bool) :
    recognitionDuties true significantContribution = (true, significantContribution) := by rfl

example : recognitionDuties true true = (true, true) := by decide
example : recognitionDuties false true = (false, true) := by decide
example : recognitionDuties true false = (true, false) := by decide
```

</details>

> 第二十四条　办理器官捐献登记后，捐献人可以要求变更登记内容或者撤销登记，市红十字会应当及时办理，不得以任何理由拒绝或者拖延。

[第 24 条 · 器官捐献登记内容变更和撤销 · 查看 Lean 形式化](南京市遗体和器官捐献条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 器官捐献登记内容变更和撤销。完成登记后，捐献人要求变更登记内容或撤销登记的，市红十字会应及时办理。 -/
def timelyProcessingRequired
    (registered donorRequestedChange donorRequestedWithdrawal : Bool) : Bool :=
  registered && (donorRequestedChange || donorRequestedWithdrawal)

theorem timelyProcessingRequiredForRegisteredWithdrawal (changeRequested : Bool) :
    timelyProcessingRequired true changeRequested true = true := by
  simp [timelyProcessingRequired]

example : timelyProcessingRequired true true false = true := by decide
example : timelyProcessingRequired false false true = false := by decide
example : timelyProcessingRequired true false false = false := by decide
```

</details>

> 第三十七条　捐献登记证书（卡）、捐献证明和荣誉证书，由市红十字会统一印制。

[第 37 条 · 全文 · 查看 Lean 形式化](南京市遗体和器官捐献条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。捐献登记证卡、证明和荣誉证书由市红十字会统一印制。 -/
def donationDocumentPrinter37 (municipalRedCross registrationCard donationProof honorCertificate unifiedPrinting : Bool) : Bool := municipalRedCross && (registrationCard || donationProof || honorCertificate) && unifiedPrinting
theorem donationDocumentPrinter37Positive : donationDocumentPrinter37 true false false true true = true := rfl
example : donationDocumentPrinter37 true false false true true = true := rfl
example : donationDocumentPrinter37 false false false true true = false := rfl
```

</details>

### [南京市邮政条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95)

索引公布日 2021-08-11，施行日 2021-09-01。

> 第二十五条　经营快递业务的企业使用智能快件箱等自助服务设备提供投递服务的，应当事先征得收件人同意，并以适当方式告知收件人提取方式，查询、咨询和投诉渠道等相关信息，并按照收寄时向寄件人承诺的服务时限完成投递。快件投递至智能快件箱等自助服务设备，视为一次投递。

[第 25 条 · 使用智能快件箱投递 · 查看 Lean 形式化](南京市邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用智能快件箱投递。设备投递须具备事先同意、适当告知和承诺时限内完成三个条件。 -/
def deviceDeliveryComplies (priorConsent informed onTime : Bool) : Bool :=
  priorConsent && informed && onTime

theorem device_delivery_requires_prior_consent {consent informed onTime : Bool}
    (h : deviceDeliveryComplies consent informed onTime = true) :
    consent = true ∧ informed = true ∧ onTime = true := by
  cases consent <;> cases informed <;> cases onTime <;>
    simp_all [deviceDeliveryComplies]

example : deviceDeliveryComplies true true true = true := by decide
example : deviceDeliveryComplies false true true = false := by decide
```

</details>

> 第二十六条　因收件人或者代收人原因，经两次免费投递后尚未投交的快件，收件人仍需投递的，经营快递业务的企业可以收取额外费用，但应当事先告知收件人收费标准。

[第 26 条 · 再次投递的额外费用 · 查看 Lean 形式化](南京市邮政条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再次投递的额外费用。因收件人或代收人原因，两次免费投递后仍未投交，收件人仍需投递，并已事先告知收费标准时，可以收费。 -/
def extraFeeAllowed (attempts : Nat)
    (recipientCause undelivered requestedAgain feeNotified : Bool) : Prop :=
  2 ≤ attempts ∧ recipientCause = true ∧ undelivered = true ∧
    requestedAgain = true ∧ feeNotified = true

theorem fewer_than_two_attempts_preclude_fee {attempts : Nat}
    {cause undelivered requested notified : Bool} (h : attempts < 2) :
    ¬ extraFeeAllowed attempts cause undelivered requested notified := by
  intro allowed
  exact (Nat.not_le_of_lt h) allowed.1

example : extraFeeAllowed 2 true true true true := by
  unfold extraFeeAllowed
  decide
example : ¬ extraFeeAllowed 1 true true true true := by
  unfold extraFeeAllowed
  decide
```

</details>

### [南京市长江岸线保护条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226)

索引公布日 2022-10-11，施行日 2023-01-01。

> 第十九条　河势基本稳定、岸线利用条件较好，开发利用对防洪安全、河势稳定、供水安全以及生态环境等影响较小的岸线，划为长江岸线开发利用区。
> 开发利用区规划利用应当考虑城市发展、土地利用、港口建设、防洪、环境保护之间的相互影响，按照节约集约、高效利用的原则，进行相应管控。

[第 19 条 · 第一款规定的长江岸线开发利用区划定条件 · 查看 Lean 形式化](南京市长江岸线保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款规定的长江岸线开发利用区划定条件。河势基本稳定、岸线利用条件较好，且开发利用对防洪安全、河势稳定、供水安全和生态环境等影响较小的岸线，划入开发利用区。 -/
def qualifiesForDevelopmentZone
    (stableRiverRegime favorableShoreline limitedDevelopmentImpact : Bool) : Bool :=
  stableRiverRegime && favorableShoreline && limitedDevelopmentImpact

theorem significantImpactPrecludesDesignation :
    qualifiesForDevelopmentZone true true false = false := by decide

example : qualifiesForDevelopmentZone true true true = true := by decide
example : qualifiesForDevelopmentZone false true true = false := by decide
```

</details>

> 第二十条　严格控制长江岸线开发建设。禁止在长江干支流岸线一公里范围内新建、扩建化工园区和化工项目。
> 禁止在长江干流岸线三公里范围内新建、改建、扩建尾矿库，但是以提升安全、生态环境保护水平为目的的改建除外。

[第 20 条 · 第二款规定的尾矿库建设限制 · 查看 Lean 形式化](南京市长江岸线保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规定的尾矿库建设限制。长江干流岸线三公里范围内禁止新建、改建、扩建尾矿库，提升安全、生态环境保护水平为目的的改建除外。距离按米计。 -/
inductive TailingsWork where
  | newBuild | reconstruction | expansion

def tailingsWorkProhibited
    (mainStem : Bool) (distanceMeters : Nat) (work : TailingsWork)
    (protectivePurpose : Bool) : Bool :=
  mainStem && decide (distanceMeters ≤ 3000) &&
    (match work with
    | .reconstruction => !protectivePurpose
    | .newBuild | .expansion => true)

theorem purposeExceptionAppliesOnlyToReconstruction :
    tailingsWorkProhibited true 3000 .reconstruction true = false ∧
    tailingsWorkProhibited true 3000 .newBuild true = true := by decide

example : tailingsWorkProhibited true 2999 .reconstruction false = true := by decide
example : tailingsWorkProhibited true 3001 .expansion false = false := by decide
```

</details>

> 第五十条　加强长江岸线智慧监管系统建设，建立跨行业、跨地区的岸线资源信息整合与共享机制，运用大数据、物联网、岸坡土体位移定点监测与遥感遥测等先进技术，实现岸线保护的实时监测监控、科学精准研判和远程调度管理。

[第 50 条 · 行政协作 · 查看 Lean 形式化](南京市长江岸线保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政协作。长江岸线监管建立跨行业跨地区资源数据整合共享。 -/
def yangtzeShorelineDataGovernance50 (shorelineRegulatorySystem crossIndustry crossDistrict integratesAndSharesData : Bool) : Bool := shorelineRegulatorySystem && crossIndustry && crossDistrict && integratesAndSharesData
theorem yangtzeShorelineDataGovernance50Positive : yangtzeShorelineDataGovernance50 true true true true = true := rfl
example : yangtzeShorelineDataGovernance50 true true true true = true := rfl
example : yangtzeShorelineDataGovernance50 true true true false = false := rfl
```

</details>

### [南京市长江桥梁隧道条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec)

索引公布日 2023-10-10，施行日 2023-10-10。

> 第十七条　长江桥梁隧道的命名、更名应当按照规定的程序申报、办理，根据地理名称、历史文化等要素确定。
> 新建长江桥梁隧道的命名，应当在申领建设工程规划许可证前，由有关单位向市交通运输行政主管部门提出申请；市交通运输行政主管部门批准前应当征求市地名行政主管部门意见，批准后报市地名行政主管部门备案。

[第 17 条 · 新建长江桥梁隧道命名程序 · 查看 Lean 形式化](南京市长江桥梁隧道条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建长江桥梁隧道命名程序。有关单位在申领建设工程规划许可证前向市交通运输行政主管部门申请命名，该部门在批准前征求市地名行政主管部门意见，并在批准后向该部门备案。 -/
def namingSequence
    (nameApplication permitApplication consultation approval filing : Nat) : Bool :=
  decide (nameApplication < permitApplication) &&
  decide (consultation < approval) && decide (approval < filing)

theorem same_time_filing_fails (nameApplication permitApplication consultation approval : Nat) :
    namingSequence nameApplication permitApplication consultation approval approval = false := by
  simp [namingSequence]

example : namingSequence 1 5 2 3 4 = true := by decide
example : namingSequence 5 1 2 3 4 = false := by decide
```

</details>

> 第五十条　交通运输、公安、水务等行政主管部门应当建立长江桥梁隧道管理投诉举报制度，公开举报电话、通信地址或者电子邮件信箱，属于本部门职责范围内的举报事项，应当依法及时处理；不属于本部门职责范围的，应当及时移送有权部门处理。

[第 50 条 · 长江桥梁隧道举报的处理与移送 · 查看 Lean 形式化](南京市长江桥梁隧道条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长江桥梁隧道举报的处理与移送。交通运输、公安、水务等行政主管部门收到举报后，对本部门职责范围内的事项依法及时处理，对范围外事项及时移送有权部门。 -/
inductive ReportAction where
  | handlePromptly
  | referPromptlyToCompetentDepartment
  deriving DecidableEq

def reportAction : Bool → ReportAction
  | true => .handlePromptly
  | false => .referPromptlyToCompetentDepartment

theorem outside_responsibility_requires_referral :
    reportAction false = .referPromptlyToCompetentDepartment := rfl

example : reportAction true = .handlePromptly := by decide
example : reportAction false ≠ .handlePromptly := by decide
```

</details>

### [南京市防洪堤保护管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465)

索引公布日 2018-08-13，施行日 2018-09-01。

> 第六条　本市防洪堤的分级管理职责划分如下：
> （一）长江（南京段）、马汊河、秦淮新河及秦淮河（东山大桥以下河段）的防洪堤由市水行政主管部门管理。
> （二）滁河、朱家山河、岳子河、水阳江、石臼湖、固城湖、溧水河、句容河、秦淮河（东山大桥以上河段）和中型水库的防洪堤由市水行政主管部门负责监督管理，其日常维护管理由市水行政主管部门委托所在区域的区水行政主管部门实施。
> （三）其他河道和小型水库的防洪堤由所在区域的区水行政主管部门管理。

[第 6 条 · 防洪堤分级管理中的市级监督和区级受托日常维护 · 查看 Lean 形式化](南京市防洪堤保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防洪堤分级管理中的市级监督和区级受托日常维护。第二项列举的河段、湖泊和中型水库实行市级监督管理，其日常维护由市级委托所在区实施。 -/
inductive DelegatedEmbankmentWater
  | chuRiver | zhujiashanRiver | yueziRiver | shuiyangRiver
  | shijiuLake | guchengLake | lishuiRiver | jurongRiver
  | qinhuaiAboveDongshanBridge | mediumReservoir

inductive EmbankmentWaterGroup
  | cityManaged
  | listedForDelegation (water : DelegatedEmbankmentWater)
  | districtManaged

inductive EmbankmentAdministration
  | cityManagement
  | citySupervisionAndDistrictDelegatedMaintenance
  | districtManagement
  deriving DecidableEq

def embankmentAdministration : EmbankmentWaterGroup → EmbankmentAdministration
  | .cityManaged => .cityManagement
  | .listedForDelegation _ => .citySupervisionAndDistrictDelegatedMaintenance
  | .districtManaged => .districtManagement

theorem listedEmbankmentsHaveDelegatedMaintenance (water : DelegatedEmbankmentWater) :
    embankmentAdministration (.listedForDelegation water) =
      .citySupervisionAndDistrictDelegatedMaintenance := rfl

example : embankmentAdministration (.listedForDelegation .mediumReservoir) =
    .citySupervisionAndDistrictDelegatedMaintenance := rfl

example : embankmentAdministration .districtManaged ≠
    .citySupervisionAndDistrictDelegatedMaintenance := by decide
```

</details>

> 第十二条　防洪堤管理范围内土地的确权发证工作由土地行政主管部门依法进行。
> 防洪堤管理范围内属于国家所有的土地，由水利工程管理机构依法进行使用和管理。其中，已经市、区人民政府批准，由其他单位或者个人使用的，可继续由原单位或者个人使用。属于集体所有的土地，其所有权和使用权不变。凡以上所有从事生产经营的单位和个人，必须服从水利工程管理机构的安全监督，不得进行损害防洪堤的任何活动。

[第 12 条 · 防洪堤管理范围内国有土地既有使用的延续例外 · 查看 Lean 形式化](南京市防洪堤保护管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防洪堤管理范围内国有土地既有使用的延续例外。在管理范围内，国有土地一般由水利工程管理机构依法使用和管理，曾经市或区人民政府批准由其他单位或者个人使用的，可由原使用者继续使用。 -/
def existingStateLandUseMayContinueWithinEmbankmentArea
    (approvedByCity approvedByDistrict : Bool) : Bool :=
  approvedByCity || approvedByDistrict

theorem eitherGovernmentApprovalSuffices (city district : Bool)
    (approval : city = true ∨ district = true) :
    existingStateLandUseMayContinueWithinEmbankmentArea city district = true := by
  rcases approval with cityApproval | districtApproval
  · simp [existingStateLandUseMayContinueWithinEmbankmentArea, cityApproval]
  · simp [existingStateLandUseMayContinueWithinEmbankmentArea, districtApproval]

example : existingStateLandUseMayContinueWithinEmbankmentArea false true = true := rfl

example : existingStateLandUseMayContinueWithinEmbankmentArea false false = false := rfl
```

</details>

> 第十五条　在防洪堤保护范围内，不得从事爆破、打井、钻探、开采、取土、挖筑鱼塘等危及防洪堤安全的活动。

[第 15 条 · 区域和行政禁令 · 查看 Lean 形式化](南京市防洪堤保护管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域和行政禁令。防洪堤保护范围内禁止法定危及堤坝安全活动。 -/
def leveeProtectionBan15 (inLeveeProtectionArea hazardousToLevee listedActivity : Bool) : Bool := inLeveeProtectionArea && hazardousToLevee && listedActivity
theorem leveeProtectionBan15Positive : leveeProtectionBan15 true true true = true := rfl
example : leveeProtectionBan15 true true true = true := rfl
example : leveeProtectionBan15 false true true = false := rfl
```

</details>

### [南京市院前医疗急救条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd)

索引公布日 2022-08-08，施行日 2022-08-08。

> 第二十五条　市急救中心的调度呼叫电话录音、派车记录和救护车出车、运行的音频视频监控资料应当至少保存三年。院前医疗急救病历按照国家、省相关规定管理。

[第 25 条 · 市急救中心记录保存 · 查看 Lean 形式化](南京市院前医疗急救条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市急救中心记录保存。调度呼叫电话录音、派车记录及救护车出车和运行的音视频监控资料应当至少保存三年。 -/
inductive DispatchRecord where
  | callRecording
  | dispatchRecord
  | ambulanceTripAudioVideo

def dispatchRecordRetentionSufficient (_record : DispatchRecord) (years : Nat) : Prop :=
  3 ≤ years

theorem dispatch_records_minimum_retention (record : DispatchRecord) (years : Nat) :
    dispatchRecordRetentionSufficient record years ↔ 3 ≤ years := by
  rfl

example : dispatchRecordRetentionSufficient .callRecording 3 := by
  unfold dispatchRecordRetentionSufficient
  decide
example : ¬ dispatchRecordRetentionSufficient .ambulanceTripAudioVideo 2 := by
  unfold dispatchRecordRetentionSufficient
  decide
```

</details>

> 第三十八条　对执行急救任务的救护车，应当优先放行，免收道路通行费和道路停车费。

[第 38 条 · 救护车辆优先放行和收费减免 · 查看 Lean 形式化](南京市院前医疗急救条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救护车辆优先放行和收费减免。执行急救任务的救护车应当优先放行，免收道路通行费和道路停车费。 -/
inductive AmbulanceRoadBenefit where
  | priorityPassage
  | roadTollExemption
  | roadParkingFeeExemption

def ambulanceRoadBenefitApplies (isAmbulance onEmergencyAssignment : Bool)
    (_benefit : AmbulanceRoadBenefit) : Bool :=
  isAmbulance && onEmergencyAssignment

theorem emergency_ambulance_road_benefits (ambulance assignment : Bool) :
    (∀ benefit, ambulanceRoadBenefitApplies ambulance assignment benefit = true) ↔
      ambulance = true ∧ assignment = true := by
  constructor
  · intro eligible
    simpa [ambulanceRoadBenefitApplies] using eligible .priorityPassage
  · intro eligible benefit
    simp [ambulanceRoadBenefitApplies, eligible.1, eligible.2]

example : ambulanceRoadBenefitApplies true true .roadTollExemption = true := rfl
example : ambulanceRoadBenefitApplies true false .roadParkingFeeExemption = false := rfl
example : ambulanceRoadBenefitApplies false true .priorityPassage = false := rfl
```

</details>

### [南京市雨花台烈士陵园保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30)

索引公布日 2022-01-24，施行日 2022-04-05。

> 第十四条　雨花台烈士陵园保护范围和建设控制地带内既有建（构）筑物，不符合文物保护和英雄烈士纪念设施保护法律、法规以及相关保护规划要求的，应当依法治理。

[第 14 条 · 既有建（构）筑物治理 · 查看 Lean 形式化](南京市雨花台烈士陵园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有建（构）筑物治理。既有建（构）筑物位于保护范围或建设控制地带，并不符合相关法律法规及保护规划要求时，应当依法治理 -/
def remediationDuty (inProtectedArea inConstructionControlZone complies : Bool) : Bool :=
  (inProtectedArea || inConstructionControlZone) && !complies

theorem compliancePrecludesArticle14Duty (inProtectedArea : Bool) :
    remediationDuty inProtectedArea true true = false := by
  cases inProtectedArea <;> rfl

example : remediationDuty false true false = true := rfl
example : remediationDuty false false false = false := rfl
```

</details>

> 第二十条　除警车、消防车、救护车、工程救险车等执行特种任务的车辆和残疾人专用车以外，未经陵园管理机构同意，其他车辆不得进入雨花台烈士陵园保护范围。

[第 20 条 · 车辆进入保护范围的限制及例外 · 查看 Lean 形式化](南京市雨花台烈士陵园保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆进入保护范围的限制及例外。普通车辆未经陵园管理机构同意不得进入保护范围，执行特种任务的车辆和残疾人专用车除外 -/
def vehicleEntryBar
    (entersProtectedArea managementConsent onSpecialMission disabilityVehicle : Bool) : Bool :=
  entersProtectedArea && !managementConsent && !(onSpecialMission || disabilityVehicle)

theorem specialMissionVehicleExemptFromEntryBar (disabilityVehicle : Bool) :
    vehicleEntryBar true false true disabilityVehicle = false := rfl

example : vehicleEntryBar true false false false = true := rfl
example : vehicleEntryBar true false false true = false := rfl
```

</details>

> 第二十二条　雨花英烈的事迹展示了中国共产党人的崇高理想信念、高尚道德情操、为民牺牲的大无畏精神，是党和国家的宝贵财富。
> 本市将宣传和弘扬雨花英烈事迹与精神作为社会主义精神文明建设的重要内容，树立崇尚英雄、缅怀先烈的良好风尚，激发社会公众爱党爱国爱社会主义的情怀。

[第 22 条 · 第二款 · 查看 Lean 形式化](南京市雨花台烈士陵园保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。本市将宣传雨花英烈事迹精神纳入精神文明建设。 -/
def memorialCivicEducation22 (municipality yuhuaMartyrHistory civicCivilizationProgram : Bool) : Bool := municipality && yuhuaMartyrHistory && civicCivilizationProgram
theorem memorialCivicEducation22Positive : memorialCivicEducation22 true true true = true := rfl
example : memorialCivicEducation22 true true true = true := rfl
example : memorialCivicEducation22 true true false = false := rfl
```

</details>

### [南京市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19)

索引公布日 2016-12-12。

> 第十八条　对存续状态较好，具有市场潜力和发展优势的代表性项目，实行生产性保护。
> 文化行政主管部门和保护单位应当在保持其传统工艺流程整体性和核心技艺原真性的前提下，在培育和开发市场、完善和创新产品或者服务方面提供帮助。
> 被认定为老字号企业的传统技艺和商贸习俗，符合条件的，应当列入代表性项目名录。

[第 18 条 · 第一款的代表性项目生产性保护 · 查看 Lean 形式化](南京市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的代表性项目生产性保护。代表性项目存续状态较好、具有市场潜力和发展优势时实行生产性保护 -/
def article18ProductiveProtection (representative viable marketPotential developmentAdvantage : Bool) : Bool :=
  representative && viable && marketPotential && developmentAdvantage

theorem article18_developmentAdvantageRequired (representative viable marketPotential : Bool) :
    article18ProductiveProtection representative viable marketPotential false = false := by
  cases representative <;> cases viable <;> cases marketPotential <;> rfl

example : article18ProductiveProtection true true true true = true := by decide
example : article18ProductiveProtection false true true true = false := by decide
```

</details>

> 第二十七条　鼓励和支持公民、法人和其他组织通过下列方式，参与非物质文化遗产的合理利用与发展：
> （一）开发具有地方特色和市场潜力的文化、旅游产品和服务；
> （二）开展以弘扬优秀传统文化为主题的文学艺术创作；
> （三）开展非物质文化遗产原始文献、典籍、资料的收集、整理、翻译、出版和研究工作。

[第 27 条 · 第一项的文化和旅游产品及服务开发 · 查看 Lean 形式化](南京市非物质文化遗产保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项的文化和旅游产品及服务开发。鼓励支持公民、法人和其他组织开发兼有地方特色和市场潜力的文化或旅游产品及服务 -/
def article27ProductDevelopment (eligibleActor culturalOrTourism localCharacter marketPotential : Bool) : Bool :=
  eligibleActor && culturalOrTourism && localCharacter && marketPotential

theorem article27_marketPotentialRequired (actor sector : Bool) :
    article27ProductDevelopment actor sector true false = false := by
  cases actor <;> cases sector <;> rfl

example : article27ProductDevelopment true true true true = true := by decide
example : article27ProductDevelopment true true false true = false := by decide
```

</details>

### [南京市预防职务犯罪条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3)

索引公布日 2004-05-14。

> 第三条　预防职务犯罪应当贯彻标本兼治、综合治理的方针，实行教育、法制、监督相结合，特殊预防与一般预防相结合，专门工作与群众路线相结合的原则。

[第 3 条 · 全文 · 查看 Lean 形式化](南京市预防职务犯罪条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。预防工作同时满足综合治理方针和三项结合原则。 -/
def preventionPrinciples3 (addressesCausesAndSymptoms integratedGovernance educationLawOversight specialAndGeneral professionalAndPublic : Bool) : Bool := addressesCausesAndSymptoms && integratedGovernance && educationLawOversight && specialAndGeneral && professionalAndPublic
theorem preventionPrinciples3Positive : preventionPrinciples3 true true true true true = true := rfl
example : preventionPrinciples3 true true true true true = true := rfl
example : preventionPrinciples3 true true false true true = false := rfl
```

</details>

> 第十条　国家机关、人民团体、国有公司、国有控股公司、国有企业事业单位应当成立预防职务犯罪工作领导小组或者确定有关机构，负责预防职务犯罪工作，结合本单位实际制定并组织实施本单位预防职务犯罪的计划、制度和措施。
> 前款规定单位的主要负责人对本单位预防职务犯罪工作负总责，其他负责人根据分工负直接领导责任。

[第 10 条 · 第十条列举单位的预防职务犯罪内部安排 · 查看 Lean 形式化](南京市预防职务犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条列举单位的预防职务犯罪内部安排。列举单位须设领导小组或指定有关机构，并结合本单位实际制定和组织实施预防计划、制度和措施。 -/
def preventionArrangementsComplete
    (hasLeadershipGroup designatedOffice tailoredPlan organizedImplementation : Bool) : Bool :=
  (hasLeadershipGroup || designatedOffice) && tailoredPlan && organizedImplementation

theorem measuresMustBeImplemented (group office plan : Bool) :
    preventionArrangementsComplete group office plan false = false := by
  simp [preventionArrangementsComplete]

example : preventionArrangementsComplete false true true true = true := by decide
example : preventionArrangementsComplete false false true true = false := by decide
```

</details>

> 第十八条　社区居民委员会、村民委员会应当实行社务公开、村务公开制度，落实预防职务犯罪措施，在管理、使用国有资金活动时，应当接受检查、监督。

[第 18 条 · 社区居民委员会、村民委员会的公开、预防和监督义务 · 查看 Lean 形式化](南京市预防职务犯罪条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区居民委员会、村民委员会的公开、预防和监督义务。社区居民委员会和村民委员会须公开相应事务并落实预防措施。管理或使用国有资金时还须接受检查监督。 -/
def committeeDutiesSatisfied
    (affairsDisclosed preventionImplemented handlesStateFunds acceptsOversight : Bool) : Bool :=
  affairsDisclosed && preventionImplemented && (!handlesStateFunds || acceptsOversight)

theorem publicFundsRequireOversight :
    committeeDutiesSatisfied true true true false = false := by
  rfl

example : committeeDutiesSatisfied true true false false = true := by decide
example : committeeDutiesSatisfied true false true true = false := by decide
example : committeeDutiesSatisfied true true true true = true := by decide
```

</details>

> 第二十一条　指导委员会根据需要检查重点单位、行业履行预防职务犯罪职责的情况。

[第 21 条 · 全文 · 查看 Lean 形式化](南京市预防职务犯罪条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。指导委员会根据需要检查重点单位或行业履职情况。 -/
def committeeInspection21 (guidanceCommittee needed keyUnit keySector concernsDuty : Bool) : Bool := guidanceCommittee && needed && (keyUnit || keySector) && concernsDuty
theorem committeeInspection21Positive : committeeInspection21 true true false true true = true := rfl
example : committeeInspection21 true true false true true = true := rfl
example : committeeInspection21 true false false true true = false := rfl
```

</details>

### [南京市鼓励和保护台湾同胞投资条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0)

索引公布日 2010-11-19。

> 第十五条　对台湾同胞投资者投资1000万美元以上的基础设施建设或者生产性项目，有关部门应当在投资形式、控股比例、经营范围、产品内销比例方面适当放宽，并优先提供建设和生产经营所需的配套条件。

[第 15 条 · 台湾同胞投资者投资的基础设施建设或生产性项目 · 查看 Lean 形式化](南京市鼓励和保护台湾同胞投资条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台湾同胞投资者投资的基础设施建设或生产性项目。项目属于基础设施建设或生产性项目且投资额达到一千万美元时，触发适当放宽和优先提供配套条件的要求。 -/
inductive InvestmentProject where
  | infrastructure | productive | other
  deriving DecidableEq

def enhancedInvestmentTreatmentTriggered (taiwanInvestor : Bool)
    (project : InvestmentProject) (amountUSD : Nat) : Bool :=
  taiwanInvestor && decide (project ≠ .other) && decide (10000000 ≤ amountUSD)

theorem infrastructureInvestmentAtThresholdQualifies :
    enhancedInvestmentTreatmentTriggered true .infrastructure 10000000 = true := by decide

example : enhancedInvestmentTreatmentTriggered true .productive 10000001 = true := by decide
example : enhancedInvestmentTreatmentTriggered true .productive 9999999 = false := by decide
example : enhancedInvestmentTreatmentTriggered true .other 10000000 = false := by decide
```

</details>

> 第三十三条　台湾同胞投资者、台湾同胞投资企业与其他单位或者个人之间发生的与投资有关的争议，当事人可以通过协商或者调解解决。
> 当事人不愿协商、调解的，或者经协商、调解不成的，可以依照合同的仲裁条　款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。
> 当事人未在合同中订立仲裁条　款，事后又未达成书面仲裁协议的，可以依法向人民法院提起诉讼。

[第 33 条 · 台湾同胞投资者、台湾同胞投资企业与他方之间的投资争议 · 查看 Lean 形式化](南京市鼓励和保护台湾同胞投资条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台湾同胞投资者、台湾同胞投资企业与他方之间的投资争议。在条文所列投资争议中，当事人不愿协商、调解或协商、调解不成，可以凭合同仲裁条款或事后书面仲裁协议提交仲裁。合同无仲裁条款且事后未达成书面协议时，可以依法向人民法院起诉。 -/
inductive SettlementState where
  | unwilling | unsuccessful | other
  deriving DecidableEq

def investmentArbitrationAvailable (coveredDispute : Bool) (settlement : SettlementState)
    (contractClause laterWrittenAgreement : Bool) : Bool :=
  coveredDispute && decide (settlement ≠ .other) && (contractClause || laterWrittenAgreement)

def investmentCourtRouteWithoutAgreement (coveredDispute contractClause laterWrittenAgreement : Bool) :
    Bool :=
  coveredDispute && !contractClause && !laterWrittenAgreement

theorem laterWrittenAgreementExcludesNoAgreementCourtRoute (contractClause : Bool) :
    investmentCourtRouteWithoutAgreement true contractClause true = false := by
  cases contractClause <;> decide

example : investmentArbitrationAvailable true .unsuccessful false true = true := by decide
example : investmentArbitrationAvailable true .unwilling false false = false := by decide
example : investmentCourtRouteWithoutAgreement true false false = true := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [南京历史文化名城保护条例](原文/南京历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 8 条 · 并列四项任务](条文补录1101.lean#L13) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L211) · [12](南京历史文化名城保护条例.lean#L52) · [第 13 条 · 按项核对列明范围](条文补录9301.lean#L12) · [第 14 条 · 条件许可行为](条文补录901.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L215) · [第 16 条 · 普遍禁止](条文补录701.lean#L14) · [第 17 条 · 普遍禁止](条文补录701.lean#L27) · [第 18 条 · 法律法规转致](条文补录1001.lean#L13) · [第 19 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 条件义务](条文补录401.lean#L15) · [第 22 条 · 并列行为核对](条文补录2301.lean#L12) · [23](南京历史文化名城保护条例.lean#L11) · [第 24 条 · 分句条件禁止](条文补录601.lean#L27) · [第 25 条 · 分句条件义务](条文补录601.lean#L40) · [第 26 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 30 条 · 主体权利行使](条文补录901.lean#L25) · [第 31 条 · 义务](行为规范001.lean#L219) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 34 条 · 制定编制主体](条文补录2201.lean#L12) · [第 35 条 · 加强工作](条文补录1701.lean#L12) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 40 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 42 条 · 条件许可行为](条文补录901.lean#L51) · [第 43 条 · 可选办理方式](条文补录3101.lean#L26) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [45](南京历史文化名城保护条例.lean#L26) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 47 条 · 加强工作](条文补录1701.lean#L25) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 49 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 50 条 · 法律法规转致](条文补录1001.lean#L26) · [第 51 条 · 罚款区间](数值规则.lean#L11) · [第 52 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 53 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 56 条 · 何时开始施行](条文补录14202.lean#L14) |
| [南京城墙保护条例](原文/南京城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L14) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L226) · [第 6 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L230) · [第 8 条 · 义务](行为规范001.lean#L234) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L238) · [第 11 条 · 数量下限](条文补录101.lean#L13) · [第 12 条 · 禁止行为](条文补录001.lean#L14) · [第 13 条 · 并列两项任务](条文补录1101.lean#L26) · [第 14 条 · 数量下限](条文补录101.lean#L27) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 禁止](行为规范001.lean#L242) · [17](南京城墙保护条例.lean#L11) · [第 18 条 · 加强工作](条文补录1701.lean#L38) · [第 19 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L246) · [第 22 条 · 规划方案核对](条文补录1401.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L250) · [第 24 条 · 分句条件义务](条文补录601.lean#L53) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 26 条 · 分项义务](条文补录301.lean#L30) · [第 27 条 · 直接负责事项](条文补录801.lean#L26) · [第 28 条 · 分项义务](条文补录301.lean#L53) · [第 29 条 · 义务](行为规范001.lean#L254) · [第 30 条 · 条件许可行为](条文补录901.lean#L64) · [31](南京城墙保护条例.lean#L36) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 34 条 · 罚款区间](条文补录001.lean#L37) · [第 35 条 · 罚款区间](数值规则.lean#L24) · [第 36 条 · 义务](行为规范001.lean#L258) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 39 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 40 条 · 何时开始施行](条文补录14202.lean#L28) |
| [南京市中小学幼儿园用地保护条例](原文/南京市中小学幼儿园用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L74) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L265) · [第 8 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [10](南京市中小学幼儿园用地保护条例.lean#L11) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L54) · [14](南京市中小学幼儿园用地保护条例.lean#L26) · [第 15 条 · 分句条件义务](条文补录601.lean#L79) · [第 16 条 · 义务](行为规范001.lean#L269) · [第 17 条 · 条件义务](条文补录401.lean#L67) · [第 18 条 · 义务](行为规范001.lean#L273) · [第 19 条 · 及时办理](条文补录1201.lean#L13) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 21 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 22 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 23 条 · 期限余量](数值规则.lean#L37) · [第 24 条 · 分句条件义务](条文补录601.lean#L92) · [第 25 条 · 普遍禁止](条文补录701.lean#L40) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 28 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 29 条 · 何时开始施行](条文补录14202.lean#L42) |
| [南京市中山陵园风景区保护和管理条例](原文/南京市中山陵园风景区保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](南京市中山陵园风景区保护和管理条例.lean#L57) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L280) · [第 5 条 · 义务](行为规范001.lean#L284) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [7](南京市中山陵园风景区保护和管理条例.lean#L11) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 分句条件义务](条文补录601.lean#L105) · [第 11 条 · 及时办理](条文补录1201.lean#L26) · [第 12 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [16](南京市中山陵园风景区保护和管理条例.lean#L31) · [17](南京市中山陵园风景区保护和管理条例.lean#L68) · [第 18 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L288) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 23 条 · 义务](行为规范001.lean#L292) · [第 24 条 · 义务](行为规范001.lean#L296) · [第 25 条 · 日数余量](条文补录001.lean#L51) · [第 26 条 · 罚款区间](条文补录001.lean#L65) · [第 27 条 · 罚款区间](数值规则.lean#L50) · [第 28 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L28) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 30 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 31 条 · 何时开始施行](条文补录14202.lean#L56) |
| [南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定](原文/南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 5 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [9](南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定.lean#L11) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 13 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L12) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 15 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 19 条 · 义务](行为规范001.lean#L16) · [第 20 条 · 义务](行为规范001.lean#L20) · [第 21 条 · 前件和对应事项之同时办理](条文补录19501.lean#L26) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 及时办理](条文补录1201.lean#L39) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [25](南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定.lean#L44) · [第 26 条 · 义务](行为规范001.lean#L24) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 28 条 · 主体许可行为](条文补录901.lean#L77) · [第 29 条 · 及时办理](条文补录1201.lean#L52) · [第 30 条 · 义务](行为规范001.lean#L28) · [第 31 条 · 义务](行为规范001.lean#L32) · [第 32 条 · 主体许可行为](条文补录901.lean#L90) · [第 33 条 · 可选行为记录](条文补录9901.lean#L12) · [第 34 条 · 主体许可行为](条文补录901.lean#L103) · [第 35 条 · 何时开始施行](条文补录14202.lean#L70) |
| [南京市人民代表大会常务委员会讨论决定重大事项的规定](原文/南京市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [5](南京市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [6](南京市人民代表大会常务委员会讨论决定重大事项的规定.lean#L28) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 8 条 · 条件义务](条文补录401.lean#L80) · [第 9 条 · 期限余量](数值规则.lean#L65) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 11 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 12 条 · 过半数](条文补录101.lean#L43) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 14 条 · 日数余量](条文补录001.lean#L87) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 17 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 18 条 · 何时开始施行](条文补录14202.lean#L84) |
| [南京市人民代表大会议事规则](原文/南京市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 5 条 · 决定审批主体](条文补录2201.lean#L25) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 7 条 · 比例下限](条文补录101.lean#L56) · [第 8 条 · 按项核对列明工作](条文补录9301.lean#L46) · [第 9 条 · 前件和对应事项之事前办理](条文补录19501.lean#L44) · [第 10 条 · 办理程度核对](条文补录2501.lean#L13) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 可选行为记录](条文补录9901.lean#L31) · [第 13 条 · 过半数](条文补录101.lean#L69) · [第 14 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 15 条 · 过半数](条文补录101.lean#L83) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L63) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 18 条 · 可选行为记录](条文补录9901.lean#L50) · [第 19 条 · 阶段义务](条文补录501.lean#L67) · [第 20 条 · 报告报送要求](条文补录2401.lean#L11) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L39) · [第 23 条 · 条件义务](条文补录401.lean#L93) · [第 24 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 26 条 · 办理程度核对](条文补录2501.lean#L26) · [第 27 条 · 可选办理方式](条文补录3101.lean#L54) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 29 条 · 并列行为核对](条文补录2301.lean#L26) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 31 条 · 及时办理](条文补录1201.lean#L65) · [第 32 条 · 数量下限](条文补录101.lean#L98) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 36 条 · 数量上限](条文补录101.lean#L110) · [第 37 条 · 报告报送要求](条文补录2401.lean#L24) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 40 条 · 及时办理](条文补录1201.lean#L78) · [第 41 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 42 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 43 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 44 条 · 如实提供](条文补录1201.lean#L91) · [第 45 条 · 数量下限](条文补录101.lean#L122) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 47 条 · 公示公开要求](条文补录2401.lean#L37) · [第 48 条 · 组织实施主体](条文补录2201.lean#L38) · [第 49 条 · 阶段义务](条文补录501.lean#L80) · [第 50 条 · 登记备案要求](条文补录2401.lean#L50) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 53 条 · 条件许可行为](条文补录901.lean#L116) · [第 54 条 · 分句条件义务](条文补录601.lean#L131) · [55](南京市人民代表大会议事规则.lean#L11) · [第 56 条 · 条件义务](条文补录401.lean#L106) · [第 57 条 · 可选行为记录](条文补录9901.lean#L69) · [第 58 条 · 主体许可行为](条文补录901.lean#L129) · [第 59 条 · 条件义务](条文补录401.lean#L119) · [第 60 条 · 义务](行为规范001.lean#L43) · [第 61 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 62 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [63](南京市人民代表大会议事规则.lean#L37) · [第 64 条 · 过半数](条文补录101.lean#L134) · [第 65 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 66 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 67 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 68 条 · 何时开始施行](条文补录14202.lean#L98) |
| [南京市企业国有资产监督管理条例](原文/南京市企业国有资产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 5 条 · 分项义务](条文补录301.lean#L90) · [第 6 条 · 义务与禁止](条文补录601.lean#L144) · [第 7 条 · 义务](行为规范001.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L54) · [第 9 条 · 义务](行为规范001.lean#L58) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 11 条 · 可选办理方式](条文补录3101.lean#L96) · [12](南京市企业国有资产监督管理条例.lean#L11) · [第 13 条 · 数量下限](条文补录101.lean#L148) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 15 条 · 并列行为核对](条文补录2301.lean#L40) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L80) · [17](南京市企业国有资产监督管理条例.lean#L33) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 21 条 · 报告报送要求](条文补录2401.lean#L63) · [第 22 条 · 义务](行为规范001.lean#L62) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 25 条 · 何时开始施行](条文补录14202.lean#L115) |
| [南京市住宅物业管理条例](原文/南京市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37) | 89 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L113) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 鼓励事项](条文补录1501.lean#L26) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 9 条 · 义务](行为规范001.lean#L303) · [第 10 条 · 主体许可行为](条文补录901.lean#L142) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 日数余量](条文补录001.lean#L101) · [第 13 条 · 分项义务](条文补录301.lean#L130) · [第 14 条 · 日数余量](条文补录001.lean#L117) · [第 15 条 · 及时办理](条文补录1201.lean#L104) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 日数余量](条文补录001.lean#L139) · [18](南京市住宅物业管理条例.lean#L11) · [第 19 条 · 分项义务](条文补录301.lean#L149) · [第 20 条 · 日数余量](条文补录001.lean#L153) · [第 21 条 · 公示公开要求](条文补录2401.lean#L76) · [第 22 条 · 分项义务](条文补录301.lean#L169) · [第 23 条 · 禁止行为](条文补录001.lean#L170) · [第 24 条 · 书面方式](条文补录1201.lean#L117) · [第 25 条 · 期限余量](数值规则.lean#L78) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L110) · [27](南京市住宅物业管理条例.lean#L35) · [第 28 条 · 比例下限](条文补录101.lean#L159) · [第 29 条 · 日数余量](条文补录001.lean#L193) · [第 30 条 · 阶段义务](条文补录501.lean#L93) · [第 31 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 32 条 · 公示公开要求](条文补录2401.lean#L89) · [第 33 条 · 日数余量](条文补录001.lean#L207) · [第 34 条 · 工作日数余量](条文补录001.lean#L228) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 36 条 · 明确事项核对](条文补录3001.lean#L12) · [第 37 条 · 分项义务](条文补录301.lean#L193) · [第 38 条 · 日数余量](条文补录001.lean#L242) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 40 条 · 数量下限](条文补录101.lean#L174) · [第 41 条 · 数量上限](条文补录101.lean#L189) · [第 42 条 · 条件义务](条文补录401.lean#L158) · [第 43 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 44 条 · 条件许可行为](条文补录901.lean#L155) · [第 45 条 · 日数余量](条文补录001.lean#L255) · [第 46 条 · 禁止行为](条文补录001.lean#L275) · [第 47 条 · 两项禁止](条文补录601.lean#L157) · [第 48 条 · 条件义务](条文补录401.lean#L171) · [第 49 条 · 义务](行为规范001.lean#L307) · [第 50 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 51 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 52 条 · 义务](行为规范001.lean#L311) · [第 53 条 · 日数余量](条文补录001.lean#L295) · [第 54 条 · 加强工作](条文补录1701.lean#L51) · [第 55 条 · 按时办理](条文补录1201.lean#L130) · [第 56 条 · 禁止行为](条文补录001.lean#L310) · [第 57 条 · 禁止行为](条文补录001.lean#L333) · [第 58 条 · 主体权利行使](条文补录901.lean#L168) · [第 59 条 · 日数余量](条文补录001.lean#L357) · [第 60 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 61 条 · 条件许可行为](条文补录901.lean#L181) · [第 62 条 · 义务](行为规范001.lean#L315) · [第 63 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 64 条 · 业主参与及过半同意](条文补录201.lean#L31) · [第 65 条 · 工作日数余量](条文补录001.lean#L371) · [第 66 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 67 条 · 制定编制主体](条文补录2201.lean#L51) · [第 68 条 · 分项义务](条文补录301.lean#L216) · [第 69 条 · 分项义务](条文补录301.lean#L240) · [第 70 条 · 分项义务](条文补录301.lean#L262) · [第 71 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 72 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 73 条 · 义务](行为规范001.lean#L319) · [第 74 条 · 并列四项任务](条文补录1101.lean#L39) · [第 75 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 76 条 · 罚款区间](条文补录001.lean#L394) · [第 77 条 · 罚款区间](条文补录001.lean#L407) · [第 78 条 · 罚款区间](条文补录001.lean#L423) · [第 79 条 · 罚款区间](条文补录001.lean#L436) · [第 80 条 · 罚款区间](条文补录001.lean#L453) · [第 81 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 82 条 · 罚款区间](条文补录001.lean#L469) · [第 83 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 84 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 85 条 · 决定审批主体](条文补录2201.lean#L64) · [第 86 条 · 数量下限](条文补录101.lean#L209) · [第 87 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 88 条 · 义务](行为规范001.lean#L323) · [第 89 条 · 何时开始施行](条文补录14202.lean#L129) |
| [南京市住房公积金管理条例](原文/南京市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L283) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 日数余量](条文补录001.lean#L485) · [第 8 条 · 日数余量](条文补录001.lean#L498) · [第 9 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 10 条 · 并列义务](条文补录401.lean#L184) · [第 11 条 · 任一情形](条文补录001.lean#L512) · [第 12 条 · 分句条件义务](条文补录601.lean#L170) · [第 13 条 · 期限余量](数值规则.lean#L93) · [第 14 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 15 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 16 条 · 任一情形](条文补录001.lean#L531) · [第 17 条 · 日数余量](条文补录001.lean#L548) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L138) · [第 19 条 · 清单义务适用](条文补录2001.lean#L13) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L39) · [21](南京市住房公积金管理条例.lean#L11) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 23 条 · 日数余量](条文补录001.lean#L562) · [第 24 条 · 主体许可行为](条文补录901.lean#L194) · [25](南京市住房公积金管理条例.lean#L26) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 28 条 · 禁止](行为规范001.lean#L330) · [第 29 条 · 义务](行为规范001.lean#L334) · [第 30 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L338) · [第 32 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 33 条 · 报告报送要求](条文补录2401.lean#L102) · [第 34 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 35 条 · 禁止行为](条文补录001.lean#L576) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 37 条 · 周期办理](条文补录1201.lean#L143) · [第 38 条 · 并列时效核对](条文补录2301.lean#L54) · [第 39 条 · 条件许可行为](条文补录901.lean#L207) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 41 条 · 日数余量](条文补录001.lean#L593) · [第 42 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 43 条 · 阶段义务](条文补录501.lean#L106) · [第 44 条 · 罚款区间](条文补录001.lean#L607) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L624) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 48 条 · 可选申请及提议](条文补录3101.lean#L152) · [第 49 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 50 条 · 何时开始施行](条文补录14202.lean#L143) |
| [南京市体育经营活动管理条例](原文/南京市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 义务](行为规范001.lean#L345) · [第 5 条 · 义务](行为规范001.lean#L349) · [第 6 条 · 并列两项任务](条文补录1101.lean#L52) · [第 7 条 · 并列依据核对](条文补录2301.lean#L68) · [第 8 条 · 全部条件](条文补录001.lean#L638) · [第 9 条 · 分项义务](条文补录301.lean#L299) · [第 10 条 · 义务](行为规范001.lean#L353) · [第 11 条 · 分句条件义务](条文补录601.lean#L183) · [第 12 条 · 期限余量](数值规则.lean#L106) · [13](南京市体育经营活动管理条例.lean#L11) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [15](南京市体育经营活动管理条例.lean#L31) · [第 16 条 · 义务](行为规范001.lean#L357) · [第 17 条 · 分句条件义务](条文补录601.lean#L196) · [第 18 条 · 并列两项任务](条文补录1101.lean#L65) · [第 19 条 · 法律法规转致](条文补录1001.lean#L104) · [第 20 条 · 何时开始施行](条文补录001.lean#L656) |
| [南京市供水和节约用水管理条例](原文/南京市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L322) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 9 条 · 周期办理](条文补录1201.lean#L156) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 制定文件](条文补录1601.lean#L64) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L209) · [16](南京市供水和节约用水管理条例.lean#L11) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 18 条 · 清单义务适用](条文补录2001.lean#L27) · [第 19 条 · 义务](行为规范001.lean#L364) · [第 20 条 · 义务](行为规范001.lean#L368) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 22 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 23 条 · 及时办理](条文补录1201.lean#L169) · [第 24 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 25 条 · 规定要求核对](条文补录1401.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L372) · [27](南京市供水和节约用水管理条例.lean#L29) · [第 28 条 · 任一情形](条文补录001.lean#L669) · [第 29 条 · 义务](行为规范001.lean#L376) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 32 条 · 标准规范核对](条文补录1401.lean#L78) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 34 条 · 义务](行为规范001.lean#L380) · [第 35 条 · 条件义务](条文补录401.lean#L210) · [第 36 条 · 及时办理](条文补录1201.lean#L182) · [第 37 条 · 逐项禁令核对](条文补录4301.lean#L12) · [38](南京市供水和节约用水管理条例.lean#L55) · [第 39 条 · 义务](行为规范001.lean#L384) · [第 40 条 · 条件义务](条文补录401.lean#L223) · [第 41 条 · 义务](行为规范001.lean#L388) · [第 42 条 · 并列行为核对](条文补录2301.lean#L82) · [第 43 条 · 阶段义务](条文补录501.lean#L119) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 46 条 · 分项义务](条文补录301.lean#L338) · [第 47 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 49 条 · 条件义务](条文补录401.lean#L236) · [第 50 条 · 罚款区间](数值规则.lean#L122) · [第 51 条 · 罚款区间](条文补录001.lean#L688) · [第 52 条 · 罚款区间](条文补录001.lean#L701) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 54 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 55 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 56 条 · 何时开始施行](条文补录14202.lean#L157) |
| [南京市促进中医药传承创新发展条例](原文/南京市促进中医药传承创新发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57) | 47 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L357) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L395) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 11 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [第 12 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 15 条 · 义务](行为规范001.lean#L399) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 18 条 · 义务](行为规范001.lean#L403) · [第 19 条 · 义务](行为规范001.lean#L407) · [第 20 条 · 义务](行为规范001.lean#L411) · [第 21 条 · 并列三项任务](条文补录1101.lean#L78) · [第 22 条 · 会同办理](条文补录1201.lean#L195) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 24 条 · 并列四项任务](条文补录1101.lean#L91) · [第 25 条 · 会同办理](条文补录1201.lean#L208) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 29 条 · 支持事项](条文补录1501.lean#L68) · [第 30 条 · 规定要求核对](条文补录1401.lean#L91) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 34 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L103) · [36](南京市促进中医药传承创新发展条例.lean#L11) · [第 37 条 · 并列六项任务](条文补录1101.lean#L104) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 39 条 · 义务](行为规范001.lean#L415) · [第 40 条 · 义务](行为规范001.lean#L419) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 42 条 · 义务](行为规范001.lean#L423) · [43](南京市促进中医药传承创新发展条例.lean#L28) · [第 44 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 46 条 · 义务](行为规范001.lean#L427) · [第 47 条 · 何时开始施行](条文补录001.lean#L714) |
| [南京市促进技术转移条例](原文/南京市促进技术转移条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 编制文件](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 7 条 · 奖励适用对象核对](条文补录4801.lean#L42) · [8](南京市促进技术转移条例.lean#L58) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [13](南京市促进技术转移条例.lean#L68) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 16 条 · 条件义务](条文补录401.lean#L249) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 20 条 · 鼓励事项](条文补录1501.lean#L82) · [第 21 条 · 支持事项](条文补录1501.lean#L96) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 27 条 · 制定文件](条文补录1601.lean#L142) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 29 条 · 鼓励事项](条文补录1501.lean#L110) · [第 30 条 · 阶段义务](条文补录501.lean#L132) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 32 条 · 可选申请及提议](条文补录3101.lean#L166) · [第 33 条 · 层级履行核对](条文补录4701.lean#L28) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [36](南京市促进技术转移条例.lean#L11) · [第 37 条 · 可选办理方式](条文补录3101.lean#L180) · [第 38 条 · 事后履责分支核对](条文补录3701.lean#L68) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 41 条 · 并列原则核对](条文补录1401.lean#L104) · [第 42 条 · 签署事项核对](条文补录3001.lean#L25) · [第 43 条 · 条件禁止](条文补录401.lean#L262) · [44](南京市促进技术转移条例.lean#L31) · [第 45 条 · 普遍禁止](条文补录701.lean#L66) · [第 46 条 · 义务与禁止](条文补录601.lean#L222) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 48 条 · 规定要求核对](条文补录1401.lean#L117) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 50 条 · 清单职责适用](条文补录2001.lean#L41) · [第 51 条 · 并列五项任务](条文补录1101.lean#L117) · [第 52 条 · 义务](行为规范001.lean#L434) · [第 53 条 · 并列两项任务](条文补录1101.lean#L130) · [第 54 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 55 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 56 条 · 义务](行为规范001.lean#L438) · [第 57 条 · 罚款区间](数值规则.lean#L135) · [第 58 条 · 倍数罚款](条文补录101.lean#L220) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 60 条 · 何时开始施行](条文补录14202.lean#L171) |
| [南京市公共客运管理条例](原文/南京市公共客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 层级履行核对](条文补录4701.lean#L43) · [第 6 条 · 层级履行核对](条文补录4701.lean#L58) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [8](南京市公共客运管理条例.lean#L11) · [第 9 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [第 13 条 · 禁止](行为规范001.lean#L445) · [第 14 条 · 义务](行为规范001.lean#L449) · [第 15 条 · 义务](行为规范001.lean#L453) · [第 16 条 · 分项义务](条文补录301.lean#L373) · [第 17 条 · 义务](行为规范001.lean#L457) · [第 18 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 19 条 · 义务](行为规范001.lean#L461) · [第 20 条 · 条件义务](条文补录401.lean#L288) · [第 21 条 · 数量上限](条文补录101.lean#L234) · [第 22 条 · 直接负责事项](条文补录801.lean#L116) · [第 23 条 · 分项义务](条文补录301.lean#L393) · [第 24 条 · 分句条件义务](条文补录601.lean#L235) · [第 25 条 · 日数余量](条文补录001.lean#L727) · [第 26 条 · 义务](行为规范001.lean#L465) · [第 27 条 · 日数余量](条文补录001.lean#L741) · [第 28 条 · 期限余量](数值规则.lean#L148) · [第 29 条 · 条件义务](条文补录401.lean#L301) · [第 30 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 32 条 · 提前量](条文补录101.lean#L247) · [第 33 条 · 条件义务](条文补录401.lean#L314) · [第 34 条 · 层级履行核对](条文补录4701.lean#L73) · [第 35 条 · 分项义务](条文补录301.lean#L414) · [第 36 条 · 分项义务](条文补录301.lean#L438) · [37](南京市公共客运管理条例.lean#L29) · [第 38 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 39 条 · 分项义务](条文补录301.lean#L458) · [第 40 条 · 分项义务](条文补录301.lean#L480) · [第 41 条 · 同句分段核对权利与义务](条文补录14812.lean#L12) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 43 条 · 任一情形](条文补录001.lean#L756) · [第 44 条 · 任一情形](条文补录001.lean#L775) · [第 45 条 · 并列两项任务](条文补录1101.lean#L143) · [第 46 条 · 义务](行为规范001.lean#L469) · [第 47 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 48 条 · 及时办理](条文补录1201.lean#L221) · [第 49 条 · 加强工作](条文补录1701.lean#L77) · [第 50 条 · 并列两项任务](条文补录1101.lean#L156) · [第 51 条 · 分项义务](条文补录301.lean#L505) · [第 52 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 53 条 · 适用语境与履行义务](条文补录14814.lean#L11) · [第 54 条 · 分项义务](条文补录301.lean#L525) · [第 55 条 · 直接负责事项](条文补录801.lean#L131) · [第 56 条 · 分项义务](条文补录301.lean#L548) · [第 57 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 58 条 · 日数余量](条文补录001.lean#L793) · [第 59 条 · 日数余量](条文补录001.lean#L807) · [第 60 条 · 任一情形](条文补录001.lean#L821) · [第 61 条 · 任一情形](条文补录001.lean#L837) · [第 62 条 · 罚款区间](条文补录001.lean#L853) · [第 63 条 · 罚款区间](条文补录001.lean#L866) · [第 64 条 · 罚款区间](条文补录001.lean#L879) · [第 65 条 · 罚款区间](条文补录001.lean#L897) · [第 66 条 · 罚款区间](条文补录001.lean#L910) · [第 67 条 · 罚款区间](条文补录001.lean#L923) · [第 68 条 · 罚款区间](条文补录001.lean#L936) · [第 69 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 71 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 72 条 · 何时开始施行](条文补录14202.lean#L185) |
| [南京市公路路政管理条例](原文/南京市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 4 条 · 各级职责](条文补录701.lean#L79) · [第 5 条 · 义务](行为规范001.lean#L476) · [第 6 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 7 条 · 条件义务](条文补录401.lean#L327) · [第 8 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [9](南京市公路路政管理条例.lean#L11) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 14 条 · 分句条件禁止](条文补录601.lean#L274) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 17 条 · 条件义务](条文补录401.lean#L340) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 19 条 · 规定要求核对](条文补录1401.lean#L130) · [第 20 条 · 及时办理](条文补录1201.lean#L247) · [第 21 条 · 数量下限](条文补录101.lean#L260) · [第 22 条 · 普遍禁止](条文补录701.lean#L92) · [23](南京市公路路政管理条例.lean#L25) · [第 24 条 · 数量下限](条文补录101.lean#L275) · [第 25 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 27 条 · 任一情形](条文补录001.lean#L952) · [第 28 条 · 罚款区间](数值规则.lean#L161) · [第 29 条 · 罚款上限](条文补录101.lean#L291) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 31 条 · 任一情形](条文补录001.lean#L970) · [第 32 条 · 条件许可行为](条文补录901.lean#L220) · [第 33 条 · 司法机关追究分支](条文补录1001.lean#L156) · [第 34 条 · 并列行为核对](条文补录2301.lean#L96) · [第 35 条 · 义务](行为规范001.lean#L480) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 37 条 · 何时开始施行](条文补录14202.lean#L199) |
| [南京市关于禁止燃放烟花爆竹的规定](原文/南京市关于禁止燃放烟花爆竹的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904) | 15 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [2](南京市关于禁止燃放烟花爆竹的规定.lean#L53) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [4](南京市关于禁止燃放烟花爆竹的规定.lean#L11) · [5](南京市关于禁止燃放烟花爆竹的规定.lean#L27) · [6](南京市关于禁止燃放烟花爆竹的规定.lean#L65) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L287) · [8](南京市关于禁止燃放烟花爆竹的规定.lean#L75) · [第 9 条 · 阶段义务](条文补录501.lean#L145) · [10](南京市关于禁止燃放烟花爆竹的规定.lean#L86) · [第 11 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 12 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 13 条 · 及时办理](条文补录1201.lean#L260) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 15 条 · 何时开始施行](条文补录14401.lean#L14) |
| [南京市养犬管理条例](原文/南京市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [5](南京市养犬管理条例.lean#L11) · [第 6 条 · 各级职责](条文补录701.lean#L105) · [第 7 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 9 条 · 条件禁止](条文补录401.lean#L353) · [第 10 条 · 全部条件](条文补录001.lean#L987) · [第 11 条 · 全部条件](条文补录001.lean#L1005) · [第 12 条 · 条件义务](条文补录401.lean#L366) · [第 13 条 · 期限余量](数值规则.lean#L174) · [第 14 条 · 条件义务](条文补录401.lean#L379) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 16 条 · 条件义务](条文补录401.lean#L392) · [第 17 条 · 日数余量](条文补录001.lean#L1022) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 20 条 · 立即办理](条文补录1201.lean#L273) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 22 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [23](南京市养犬管理条例.lean#L30) · [第 24 条 · 清单义务适用](条文补录2001.lean#L55) · [第 25 条 · 日数余量](条文补录001.lean#L1040) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 30 条 · 分项义务](条文补录301.lean#L569) · [第 31 条 · 条件许可行为](条文补录901.lean#L233) · [第 32 条 · 分句条件义务](条文补录601.lean#L300) · [第 33 条 · 日数余量](条文补录001.lean#L1054) · [第 34 条 · 义务](行为规范001.lean#L487) · [第 35 条 · 义务](行为规范001.lean#L491) · [第 36 条 · 义务](行为规范001.lean#L495) · [第 37 条 · 义务](行为规范001.lean#L499) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 39 条 · 义务](行为规范001.lean#L503) · [第 40 条 · 行使条件与完整事项](条文补录2101.lean#L64) · [第 41 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L12) · [第 42 条 · 罚款区间](条文补录001.lean#L1070) · [第 43 条 · 罚款区间](条文补录001.lean#L1083) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 45 条 · 罚款区间](条文补录001.lean#L1096) · [第 46 条 · 罚款区间](条文补录001.lean#L1112) · [第 47 条 · 罚款区间](条文补录001.lean#L1126) · [第 48 条 · 同版引项前件](条文补录10201.lean#L12) · [第 49 条 · 罚款区间](条文补录001.lean#L1145) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 51 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 52 条 · 本法规的直接适用与参照](条文补录32601.lean#L8) · [第 53 条 · 何时开始施行](条文补录14202.lean#L213) |
| [南京市养老服务条例](原文/南京市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L589) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 7 条 · 办理程度核对](条文补录2501.lean#L65) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 9 条 · 公示公开要求](条文补录2401.lean#L115) · [10](南京市养老服务条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L510) · [第 12 条 · 义务](行为规范001.lean#L514) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 14 条 · 分句条件义务](条文补录601.lean#L313) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 16 条 · 条件义务](条文补录401.lean#L405) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L518) · [第 19 条 · 两项禁止](条文补录601.lean#L326) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 23 条 · 周期办理](条文补录1201.lean#L286) · [第 24 条 · 数量下限](条文补录101.lean#L306) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 28 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 30 条 · 条件禁止](条文补录401.lean#L418) · [第 31 条 · 义务](行为规范001.lean#L522) · [第 32 条 · 义务](行为规范001.lean#L526) · [第 33 条 · 义务](行为规范001.lean#L530) · [第 34 条 · 义务](行为规范001.lean#L534) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 36 条 · 数量下限](条文补录101.lean#L324) · [第 37 条 · 禁止](行为规范001.lean#L538) · [第 38 条 · 日数余量](条文补录001.lean#L1158) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 40 条 · 义务](行为规范001.lean#L542) · [第 41 条 · 义务](行为规范001.lean#L546) · [第 42 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 44 条 · 比例下限](条文补录101.lean#L337) · [第 45 条 · 办理依据核对](条文补录3801.lean#L26) · [第 46 条 · 鼓励事项](条文补录1501.lean#L166) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 49 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 50 条 · 并列两项任务](条文补录1101.lean#L169) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 52 条 · 义务](行为规范001.lean#L550) · [第 53 条 · 并列三项任务](条文补录1101.lean#L182) · [54](南京市养老服务条例.lean#L53) · [第 55 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 56 条 · 条件许可行为](条文补录901.lean#L246) · [第 57 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 58 条 · 义务](行为规范001.lean#L554) · [第 59 条 · 加强工作](条文补录1701.lean#L90) · [第 60 条 · 义务](行为规范001.lean#L558) · [第 61 条 · 逐年办理](条文补录1201.lean#L299) · [62](南京市养老服务条例.lean#L27) · [第 63 条 · 义务](行为规范001.lean#L562) · [第 64 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 65 条 · 义务](行为规范001.lean#L566) · [第 66 条 · 义务](行为规范001.lean#L570) · [第 67 条 · 义务](行为规范001.lean#L574) · [第 68 条 · 日数余量](条文补录001.lean#L1172) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 71 条 · 罚款区间](条文补录001.lean#L1185) · [第 72 条 · 罚款区间](数值规则.lean#L187) · [第 73 条 · 未满周岁](条文补录101.lean#L350) · [第 74 条 · 何时开始施行](条文补录14202.lean#L227) |
| [南京市农村公路条例](原文/南京市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L606) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 义务](行为规范001.lean#L581) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 禁止](行为规范001.lean#L585) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [11](南京市农村公路条例.lean#L11) · [第 12 条 · 加强工作](条文补录1701.lean#L103) · [第 13 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [第 15 条 · 条件禁止](条文补录401.lean#L431) · [16](南京市农村公路条例.lean#L62) · [17](南京市农村公路条例.lean#L27) · [第 18 条 · 提前量](条文补录101.lean#L364) · [第 19 条 · 条件义务](条文补录401.lean#L444) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 23 条 · 直接负责事项](条文补录801.lean#L176) · [第 24 条 · 数量下限](条文补录101.lean#L376) · [第 25 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 26 条 · 条件义务](条文补录401.lean#L457) · [第 27 条 · 数量下限](条文补录101.lean#L388) · [第 28 条 · 条件义务](条文补录401.lean#L470) · [第 29 条 · 义务](行为规范001.lean#L589) · [第 30 条 · 义务](行为规范001.lean#L593) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 32 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 33 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 34 条 · 日数余量](条文补录001.lean#L1201) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 36 条 · 罚款区间](条文补录001.lean#L1216) · [第 37 条 · 罚款区间](条文补录001.lean#L1229) · [第 38 条 · 罚款区间](条文补录001.lean#L1242) · [第 39 条 · 完整前件与可选分支](条文补录13201.lean#L11) · [第 40 条 · 罚款区间](数值规则.lean#L203) · [第 41 条 · 何时开始施行](条文补录14202.lean#L241) |
| [南京市农田水利条例](原文/南京市农田水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L622) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L600) · [第 7 条 · 义务](行为规范001.lean#L604) · [第 8 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 9 条 · 并列义务](条文补录401.lean#L483) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 12 条 · 可选办理方式](条文补录3101.lean#L194) · [第 13 条 · 规定要求核对](条文补录1401.lean#L143) · [14](南京市农田水利条例.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L496) · [第 16 条 · 及时办理](条文补录1201.lean#L312) · [第 17 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 18 条 · 条件义务](条文补录401.lean#L509) · [第 19 条 · 分项义务](条文补录301.lean#L639) · [第 20 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 22 条 · 分句条件义务](条文补录601.lean#L352) · [23](南京市农田水利条例.lean#L25) · [第 24 条 · 义务](行为规范001.lean#L608) · [第 25 条 · 义务](行为规范001.lean#L612) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 27 条 · 办理依据核对](条文补录3801.lean#L54) · [第 28 条 · 义务](行为规范001.lean#L616) · [第 29 条 · 可选申请及提议](条文补录3101.lean#L208) · [第 30 条 · 义务](行为规范001.lean#L620) · [第 31 条 · 义务](行为规范001.lean#L624) · [第 32 条 · 罚款区间](数值规则.lean#L216) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 35 条 · 何时开始施行](条文补录14202.lean#L255) |
| [南京市制定地方性法规条例](原文/南京市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 11 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 12 条 · 按项核对地方立法事项](条文补录9301.lean#L114) · [第 13 条 · 办理程度核对](条文补录2501.lean#L104) · [第 14 条 · 阶段义务](条文补录501.lean#L158) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 16 条 · 可选事项正反记录核对](条文补录9701.lean#L152) · [第 17 条 · 分句条件义务](条文补录601.lean#L365) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 19 条 · 行动时效性核对](条文补录2501.lean#L117) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 21 条 · 同一记录办理事项核对](条文补录14802.lean#L11) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 23 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 26 条 · 数量下限](条文补录101.lean#L405) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 31 条 · 可选申请及提议](条文补录3101.lean#L222) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L236) · [33](南京市制定地方性法规条例.lean#L11) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L250) · [第 35 条 · 过半数](条文补录101.lean#L418) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 37 条 · 条件许可行为](条文补录901.lean#L259) · [第 38 条 · 条件义务](条文补录401.lean#L522) · [第 39 条 · 决定审批主体](条文补录2201.lean#L77) · [第 40 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 41 条 · 阶段义务](条文补录501.lean#L171) · [第 42 条 · 条件许可行为](条文补录901.lean#L272) · [第 43 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 44 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 45 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 46 条 · 可选委托、授权及邀请](条文补录3101.lean#L264) · [第 47 条 · 条件义务](条文补录401.lean#L535) · [第 48 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 49 条 · 报告报送要求](条文补录2401.lean#L128) · [第 50 条 · 分句条件义务](条文补录601.lean#L378) · [第 51 条 · 数量下限](条文补录101.lean#L431) · [第 52 条 · 指定事件之前的办理记录](条文补录13601.lean#L26) · [第 53 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 54 条 · 暂缓表决记录](条文补录9901.lean#L88) · [第 55 条 · 过半数](条文补录101.lean#L444) · [第 56 条 · 可选决策程序](条文补录3101.lean#L278) · [第 57 条 · 可选办理方式](条文补录3101.lean#L292) · [58](南京市制定地方性法规条例.lean#L28) · [第 59 条 · 日数余量](条文补录001.lean#L1256) · [第 60 条 · 期限余量](数值规则.lean#L229) · [第 61 条 · 阶段义务](条文补录501.lean#L184) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 63 条 · 日数余量](条文补录001.lean#L1269) · [第 64 条 · 阶段义务](条文补录501.lean#L197) · [第 65 条 · 组织实施主体](条文补录2201.lean#L90) · [第 66 条 · 并列行为核对](条文补录2301.lean#L110) · [第 67 条 · 义务](行为规范001.lean#L631) · [第 68 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 69 条 · 加强工作](条文补录1701.lean#L142) · [第 70 条 · 数量下限](条文补录101.lean#L457) · [第 71 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 72 条 · 并列两项任务](条文补录1101.lean#L195) · [第 73 条 · 条件义务](条文补录401.lean#L548) · [第 74 条 · 分句条件义务](条文补录601.lean#L391) · [第 75 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 76 条 · 及时办理](条文补录1201.lean#L325) · [第 77 条 · 报告报送要求](条文补录2401.lean#L141) · [第 78 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 79 条 · 何时开始施行](条文补录14202.lean#L269) |
| [南京市动物重大疫病免疫条例](原文/南京市动物重大疫病免疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775) | 39 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L659) · [第 3 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L10) · [第 4 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 5 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 6 条 · 义务](行为规范001.lean#L638) · [第 7 条 · 义务](行为规范001.lean#L642) · [第 8 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 9 条 · 日数余量](条文补录001.lean#L1286) · [第 10 条 · 义务](行为规范001.lean#L646) · [第 11 条 · 办理程度核对](条文补录2501.lean#L130) · [12](南京市动物重大疫病免疫条例.lean#L38) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 14 条 · 明示办理机关与程序步骤](条文补录29201.lean#L8) · [第 15 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 16 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 17 条 · 明示办理主体与职责范围](条文补录27201.lean#L9) · [第 18 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L50) · [第 19 条 · 义务](行为规范001.lean#L650) · [第 20 条 · 层级履行核对](条文补录4701.lean#L88) · [第 21 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 22 条 · 清单义务适用](条文补录2001.lean#L69) · [第 23 条 · 前件合读与履行义务](条文补录16001.lean#L11) · [第 24 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 25 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 27 条 · 阶段义务](条文补录501.lean#L210) · [第 28 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [29](南京市动物重大疫病免疫条例.lean#L50) · [第 30 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 31 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 32 条 · 责令改正主体](条文补录2201.lean#L103) · [第 33 条 · 责令改正主体](条文补录2201.lean#L116) · [第 34 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 35 条 · 罚款上限](条文补录101.lean#L470) · [第 36 条 · 罚款上限](条文补录101.lean#L482) · [第 37 条 · 罚款区间](数值规则.lean#L244) · [第 38 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [39](南京市动物重大疫病免疫条例.lean#L11) |
| [南京市华侨权益保护条例](原文/南京市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L677) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 6 条 · 阶段义务](条文补录501.lean#L223) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [9](南京市华侨权益保护条例.lean#L11) · [第 10 条 · 可选议事与提交程序](条文补录3101.lean#L306) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [12](南京市华侨权益保护条例.lean#L57) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [14](南京市华侨权益保护条例.lean#L28) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 16 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 17 条 · 可选行为记录](条文补录9901.lean#L107) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 20 条 · 条件义务](条文补录401.lean#L561) · [第 21 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L574) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 24 条 · 何时开始施行](条文补录001.lean#L1300) |
| [南京市南朝陵墓石刻保护条例](原文/南京市南朝陵墓石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L693) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范001.lean#L657) · [5](南京市南朝陵墓石刻保护条例.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L129) · [9](南京市南朝陵墓石刻保护条例.lean#L28) · [第 10 条 · 并列行为核对](条文补录2301.lean#L124) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 12 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 13 条 · 禁止行为](条文补录001.lean#L1313) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 15 条 · 义务](行为规范001.lean#L661) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 17 条 · 阶段义务](条文补录501.lean#L236) · [第 18 条 · 鼓励事项](条文补录1501.lean#L180) · [第 19 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 21 条 · 罚款区间](数值规则.lean#L257) · [第 22 条 · 义务](行为规范001.lean#L665) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 24 条 · 何时开始施行](条文补录001.lean#L1330) |
| [南京市商品交易市场管理条例](原文/南京市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L713) · [第 4 条 · 义务](行为规范001.lean#L672) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 7 条 · 主体许可行为](条文补录901.lean#L285) · [第 8 条 · 义务](行为规范001.lean#L676) · [9](南京市商品交易市场管理条例.lean#L11) · [第 10 条 · 规划方案核对](条文补录1401.lean#L156) · [第 11 条 · 全部条件](条文补录001.lean#L1343) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 14 条 · 登记备案要求](条文补录2401.lean#L154) · [第 15 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 16 条 · 分项义务](条文补录301.lean#L729) · [第 17 条 · 禁止行为](条文补录001.lean#L1361) · [第 18 条 · 义务](行为规范001.lean#L680) · [第 19 条 · 义务](行为规范001.lean#L684) · [第 20 条 · 周期办理](条文补录1201.lean#L364) · [第 21 条 · 义务](行为规范001.lean#L688) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L234) · [第 23 条 · 逐项权利核对](条文补录4301.lean#L60) · [第 24 条 · 义务](行为规范001.lean#L692) · [25](南京市商品交易市场管理条例.lean#L53) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 27 条 · 义务与禁止](条文补录601.lean#L417) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L124) · [第 29 条 · 条件义务](条文补录401.lean#L587) · [第 30 条 · 义务](行为规范001.lean#L696) · [第 31 条 · 义务](行为规范001.lean#L700) · [第 32 条 · 禁止行为](条文补录001.lean#L1378) · [33](南京市商品交易市场管理条例.lean#L63) · [第 34 条 · 义务](行为规范001.lean#L704) · [第 35 条 · 义务](行为规范001.lean#L708) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 37 条 · 义务](行为规范001.lean#L712) · [第 38 条 · 并列义务](条文补录401.lean#L600) · [第 39 条 · 义务](行为规范001.lean#L716) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L246) · [41](南京市商品交易市场管理条例.lean#L27) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 43 条 · 罚款区间](条文补录001.lean#L1396) · [第 44 条 · 罚款区间](数值规则.lean#L271) · [第 45 条 · 罚款区间](条文补录001.lean#L1409) · [第 46 条 · 法律法规转致](条文补录1001.lean#L260) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 48 条 · 处分对象及认定核对](条文补录14805.lean#L11) · [第 49 条 · 何时开始施行](条文补录14202.lean#L283) |
| [南京市固体废物污染环境防治条例](原文/南京市固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 制度建立和完善分项核对](条文补录14809.lean#L11) · [第 7 条 · 并列三项任务](条文补录1101.lean#L208) · [第 8 条 · 鼓励事项](条文补录1501.lean#L208) · [第 9 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 10 条 · 两项政策用词核对](条文补录6401.lean#L67) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 16 条 · 可选行为记录](条文补录9901.lean#L126) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 18 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 19 条 · 义务](行为规范001.lean#L723) · [第 20 条 · 义务](行为规范001.lean#L727) · [第 21 条 · 并列两项任务](条文补录1101.lean#L221) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 23 条 · 规定要求核对](条文补录1401.lean#L169) · [第 24 条 · 义务](行为规范001.lean#L731) · [第 25 条 · 并列行为核对](条文补录2301.lean#L138) · [第 26 条 · 条件义务](条文补录401.lean#L613) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 30 条 · 组织活动](条文补录1701.lean#L155) · [31](南京市固体废物污染环境防治条例.lean#L11) · [第 32 条 · 加强工作](条文补录1701.lean#L168) · [33](南京市固体废物污染环境防治条例.lean#L50) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 35 条 · 直接负责事项](条文补录801.lean#L236) · [第 36 条 · 鼓励事项](条文补录1501.lean#L222) · [第 37 条 · 条件义务](条文补录401.lean#L626) · [第 38 条 · 会同办理](条文补录1201.lean#L377) · [第 39 条 · 义务](行为规范001.lean#L735) · [第 40 条 · 直接负责事项](条文补录801.lean#L251) · [第 41 条 · 分句条件义务](条文补录601.lean#L430) · [第 42 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 43 条 · 条件义务](条文补录401.lean#L639) · [44](南京市固体废物污染环境防治条例.lean#L62) · [第 45 条 · 义务](行为规范001.lean#L739) · [第 46 条 · 条件义务](条文补录401.lean#L652) · [第 47 条 · 义务](行为规范001.lean#L743) · [第 48 条 · 义务](行为规范001.lean#L747) · [49](南京市固体废物污染环境防治条例.lean#L26) · [第 50 条 · 义务](行为规范001.lean#L751) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 52 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 53 条 · 义务](行为规范001.lean#L755) · [第 54 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 55 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 56 条 · 法律法规转致](条文补录1001.lean#L286) · [第 57 条 · 罚款区间](数值规则.lean#L284) · [第 58 条 · 依法许可事项核对](条文补录5501.lean#L26) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 60 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 61 条 · 何时开始施行](条文补录001.lean#L1422) |
| [南京市国土空间规划条例](原文/南京市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L750) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 普遍义务](条文补录701.lean#L118) · [第 5 条 · 义务](行为规范001.lean#L762) · [第 6 条 · 职责分工事项](条文补录801.lean#L266) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 9 条 · 并列两项任务](条文补录1101.lean#L234) · [第 10 条 · 及时办理](条文补录1201.lean#L390) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 13 条 · 分项义务](条文补录301.lean#L767) · [第 14 条 · 组织实施主体](条文补录2201.lean#L129) · [第 15 条 · 分项义务](条文补录301.lean#L788) · [第 16 条 · 并列义务](条文补录401.lean#L665) · [第 17 条 · 阶段禁止](条文补录501.lean#L249) · [第 18 条 · 明确事项核对](条文补录3001.lean#L38) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 20 条 · 分项义务](条文补录301.lean#L806) · [第 21 条 · 条件义务](条文补录401.lean#L678) · [第 22 条 · 指定主体共同办理的核对](条文补录13901.lean#L78) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 24 条 · 会同办理](条文补录1201.lean#L403) · [25](南京市国土空间规划条例.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L443) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 28 条 · 义务](行为规范001.lean#L766) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 31 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 32 条 · 制定编制主体](条文补录2201.lean#L142) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 35 条 · 义务事项明示除外核对](条文补录8601.lean#L47) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 37 条 · 义务](行为规范001.lean#L770) · [第 38 条 · 可选办理方式](条文补录3101.lean#L320) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 40 条 · 并列行为核对](条文补录2301.lean#L152) · [第 41 条 · 分句条件义务](条文补录601.lean#L456) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 45 条 · 阶段义务](条文补录501.lean#L262) · [第 46 条 · 条件许可行为](条文补录901.lean#L298) · [第 47 条 · 条件义务](条文补录401.lean#L691) · [第 48 条 · 周期办理](条文补录1201.lean#L416) · [第 49 条 · 指定主体共同办理的核对](条文补录13901.lean#L95) · [第 50 条 · 数量下限](条文补录101.lean#L493) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L324) · [52](南京市国土空间规划条例.lean#L31) · [第 53 条 · 条件许可行为](条文补录901.lean#L311) · [第 54 条 · 义务与禁止](条文补录601.lean#L469) · [第 55 条 · 义务](行为规范001.lean#L774) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 57 条 · 法律法规转致](条文补录1001.lean#L312) · [第 58 条 · 责令停止事项核对](条文补录14806.lean#L11) · [第 59 条 · 条件许可行为](条文补录901.lean#L324) · [第 60 条 · 任一情形](条文补录001.lean#L1435) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 62 条 · 倍数罚款](条文补录101.lean#L507) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 64 条 · 何时开始施行](条文补录14202.lean#L297) |
| [南京市国家公祭保障条例](原文/南京市国家公祭保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L781) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 8 条 · 层级履行核对](条文补录4701.lean#L103) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 11 条 · 普遍禁止](条文补录701.lean#L131) · [第 12 条 · 分项义务](条文补录301.lean#L825) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [15](南京市国家公祭保障条例.lean#L11) · [第 16 条 · 阶段义务](条文补录501.lean#L275) · [17](南京市国家公祭保障条例.lean#L59) · [第 18 条 · 受保护事项及适用前提](条文补录23201.lean#L8) · [第 19 条 · 义务](行为规范001.lean#L785) · [第 20 条 · 规划方案核对](条文补录1401.lean#L182) · [第 21 条 · 禁止行为](条文补录001.lean#L1451) · [第 22 条 · 义务](行为规范001.lean#L789) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L33) · [24](南京市国家公祭保障条例.lean#L32) · [第 25 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 27 条 · 条件义务](条文补录401.lean#L704) · [第 28 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [29](南京市国家公祭保障条例.lean#L69) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 31 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L793) · [第 33 条 · 层级履行核对](条文补录4701.lean#L118) · [第 34 条 · 义务](行为规范001.lean#L797) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 36 条 · 分项义务](条文补录301.lean#L843) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 42 条 · 条件义务](条文补录401.lean#L717) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 45 条 · 何时开始施行](条文补录14202.lean#L311) |
| [南京市地下文物保护条例](原文/南京市地下文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 6 条 · 义务](行为规范001.lean#L804) · [第 7 条 · 列举情形之一](条文补录301.lean#L864) · [8](南京市地下文物保护条例.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L730) · [第 10 条 · 条件义务](条文补录401.lean#L743) · [11](南京市地下文物保护条例.lean#L28) · [第 12 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 13 条 · 分项义务](条文补录301.lean#L885) · [第 14 条 · 前件和对应事项之同时办理](条文补录19501.lean#L98) · [第 15 条 · 分句条件义务](条文补录601.lean#L482) · [第 16 条 · 组织实施主体](条文补录2201.lean#L155) · [第 17 条 · 并列行为核对](条文补录2301.lean#L166) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 19 条 · 日数余量](条文补录001.lean#L1468) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 21 条 · 阶段义务](条文补录501.lean#L288) · [第 22 条 · 日数余量](条文补录001.lean#L1482) · [第 23 条 · 条件许可行为](条文补录901.lean#L337) · [第 24 条 · 条件义务](条文补录401.lean#L756) · [第 25 条 · 工作日数余量](条文补录001.lean#L1497) · [第 26 条 · 并列行为核对](条文补录2301.lean#L180) · [第 27 条 · 事后履责分支核对](条文补录3701.lean#L152) · [第 28 条 · 义务](行为规范001.lean#L808) · [第 29 条 · 清单义务适用](条文补录2001.lean#L83) · [第 30 条 · 义务](行为规范001.lean#L812) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 32 条 · 任一情形](条文补录001.lean#L1510) · [第 33 条 · 罚款区间](数值规则.lean#L297) · [第 34 条 · 罚款区间](条文补录001.lean#L1529) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 36 条 · 列举行为行政处分核对](条文补录3401.lean#L40) · [第 37 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 38 条 · 何时开始施行](条文补录14202.lean#L325) |
| [南京市地名管理条例](原文/南京市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L906) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L922) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 8 条 · 批准或同意等前提](条文补录501.lean#L301) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 分项义务](条文补录301.lean#L945) · [第 11 条 · 日数余量](条文补录001.lean#L1542) · [第 12 条 · 日数余量](条文补录001.lean#L1561) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 14 条 · 日数余量](条文补录001.lean#L1577) · [第 15 条 · 阶段义务](条文补录501.lean#L314) · [第 16 条 · 期限余量](数值规则.lean#L310) · [17](南京市地名管理条例.lean#L11) · [第 18 条 · 制定编制主体](条文补录2201.lean#L168) · [第 19 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 21 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 23 条 · 规定要求核对](条文补录1401.lean#L195) · [第 24 条 · 并列义务](条文补录401.lean#L769) · [第 25 条 · 日数余量](条文补录001.lean#L1591) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 27 条 · 条件义务](条文补录401.lean#L782) · [第 28 条 · 任一情形](条文补录001.lean#L1606) · [第 29 条 · 义务](行为规范001.lean#L819) · [第 30 条 · 义务](行为规范001.lean#L823) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 32 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 33 条 · 并列原则分项复核](条文补录5901.lean#L131) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 35 条 · 组织实施主体](条文补录2201.lean#L181) · [第 36 条 · 分句条件义务](条文补录601.lean#L508) · [37](南京市地名管理条例.lean#L28) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 40 条 · 罚款区间](条文补录001.lean#L1623) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 42 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 43 条 · 罚款区间](条文补录001.lean#L1636) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 45 条 · 何时开始施行](条文补录14202.lean#L339) |
| [南京市城乡居民最低生活保障条例](原文/南京市城乡居民最低生活保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 5 条 · 职责分工事项](条文补录801.lean#L281) · [第 6 条 · 义务](行为规范001.lean#L830) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L139) · [第 8 条 · 报批后两项程序核对](条文补录4501.lean#L38) · [第 9 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 12 条 · 制定编制主体](条文补录2201.lean#L194) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [14](南京市城乡居民最低生活保障条例.lean#L11) · [15](南京市城乡居民最低生活保障条例.lean#L27) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 17 条 · 分句条件义务](条文补录601.lean#L521) · [第 18 条 · 并列行为核对](条文补录2301.lean#L194) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 21 条 · 期限余量](数值规则.lean#L323) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 23 条 · 如实提供](条文补录1201.lean#L429) · [第 24 条 · 义务](行为规范001.lean#L834) · [第 25 条 · 条件下的义务与禁止](条文补录601.lean#L547) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 27 条 · 书面方式](条文补录1201.lean#L442) · [第 28 条 · 义务](行为规范001.lean#L838) · [第 29 条 · 义务](行为规范001.lean#L842) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 32 条 · 罚款上限](条文补录101.lean#L524) · [第 33 条 · 倍数罚款](条文补录101.lean#L535) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 35 条 · 条件许可行为](条文补录901.lean#L350) · [第 36 条 · 何时开始施行](条文补录14202.lean#L353) |
| [南京市城市数字治理若干规定](原文/南京市城市数字治理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 原则适用核对](条文补录3801.lean#L68) · [第 3 条 · 义务](行为规范001.lean#L849) · [第 4 条 · 义务](行为规范001.lean#L853) · [第 5 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L857) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L861) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 10 条 · 义务](行为规范001.lean#L865) · [第 11 条 · 义务](行为规范001.lean#L869) · [第 12 条 · 义务](行为规范001.lean#L873) · [第 13 条 · 如实提供](条文补录1201.lean#L455) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L157) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 18 条 · 义务](行为规范001.lean#L877) · [第 19 条 · 办理程度核对](条文补录2501.lean#L156) · [第 20 条 · 义务](行为规范001.lean#L881) · [第 21 条 · 另有规定例外核对](条文补录8001.lean#L56) · [22](南京市城市数字治理若干规定.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L885) · [第 24 条 · 并列两项任务](条文补录1101.lean#L247) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [26](南京市城市数字治理若干规定.lean#L26) · [第 27 条 · 何时开始施行](条文补录001.lean#L1650) |
| [南京市城市治理条例](原文/南京市城市治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 3 条 · 并列义务](条文补录401.lean#L795) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L363) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 8 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 10 条 · 比例下限](条文补录101.lean#L549) · [第 11 条 · 分项义务](条文补录301.lean#L965) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 14 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 15 条 · 义务](行为规范001.lean#L892) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 19 条 · 义务](行为规范001.lean#L896) · [第 20 条 · 各级职责](条文补录701.lean#L144) · [第 21 条 · 并列两项任务](条文补录1101.lean#L260) · [第 22 条 · 分句条件义务](条文补录601.lean#L560) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 24 条 · 立即办理](条文补录1201.lean#L468) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 26 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 27 条 · 条件义务](条文补录401.lean#L808) · [第 28 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L182) · [第 29 条 · 任一情形](条文补录001.lean#L1663) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 31 条 · 罚款区间](条文补录001.lean#L1682) · [第 32 条 · 组织实施主体](条文补录2201.lean#L207) · [第 33 条 · 阶段义务](条文补录501.lean#L327) · [第 34 条 · 阶段义务](条文补录501.lean#L340) · [第 35 条 · 分项禁止](条文补录301.lean#L984) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 37 条 · 办理管理主体](条文补录2201.lean#L220) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L169) · [第 39 条 · 罚款区间](条文补录001.lean#L1701) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 41 条 · 义务](行为规范001.lean#L900) · [第 42 条 · 罚款区间](条文补录001.lean#L1719) · [第 43 条 · 义务](行为规范001.lean#L904) · [第 44 条 · 主语或事项与履行记录](条文补录14807.lean#L12) · [第 45 条 · 鼓励事项](条文补录1501.lean#L250) · [第 46 条 · 义务](行为规范001.lean#L908) · [第 47 条 · 罚款区间](条文补录001.lean#L1737) · [第 48 条 · 规划方案核对](条文补录1401.lean#L208) · [第 49 条 · 任一情形](条文补录001.lean#L1753) · [第 50 条 · 条件义务](条文补录401.lean#L821) · [第 51 条 · 标准规范核对](条文补录1401.lean#L221) · [第 52 条 · 擅自行为限制](条文补录1301.lean#L286) · [第 53 条 · 罚款区间](条文补录001.lean#L1773) · [第 54 条 · 义务](行为规范001.lean#L912) · [第 55 条 · 阶段禁止](条文补录501.lean#L353) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 57 条 · 义务](行为规范001.lean#L916) · [第 58 条 · 罚款区间](条文补录001.lean#L1793) · [第 59 条 · 适用语境与履行义务](条文补录14814.lean#L28) · [第 60 条 · 条件义务](条文补录401.lean#L834) · [第 61 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 62 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 63 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 64 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 66 条 · 工作日数余量](条文补录001.lean#L1807) · [第 67 条 · 分句条件义务](条文补录601.lean#L586) · [第 68 条 · 列举情形之一](条文补录301.lean#L1008) · [第 69 条 · 条件下的义务与禁止](条文补录601.lean#L599) · [第 70 条 · 期限余量](数值规则.lean#L337) · [第 71 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [72](南京市城市治理条例.lean#L11) · [第 73 条 · 条件义务](条文补录401.lean#L847) · [第 74 条 · 日数余量](条文补录001.lean#L1821) · [第 75 条 · 义务](行为规范001.lean#L920) · [第 76 条 · 义务](行为规范001.lean#L924) · [第 77 条 · 条件义务](条文补录401.lean#L860) · [第 78 条 · 并列行为核对](条文补录2301.lean#L208) · [第 79 条 · 义务](行为规范001.lean#L928) · [第 80 条 · 义务](行为规范001.lean#L932) · [第 81 条 · 条件权利行使](条文补录901.lean#L363) · [第 82 条 · 列举情形择一核对](条文补录4201.lean#L109) · [83](南京市城市治理条例.lean#L26) · [第 84 条 · 两处明示条件及对应事项核对](条文补录14804.lean#L12) · [第 85 条 · 事项发生阶段核对](条文补录7001.lean#L101) · [第 86 条 · 何时开始施行](条文补录14202.lean#L367) |
| [南京市城市绿化条例](原文/南京市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e) | 59 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 职责分工事项](条文补录801.lean#L296) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 5 条 · 办理程度核对](条文补录2501.lean#L182) · [第 6 条 · 并列义务](条文补录401.lean#L873) · [第 7 条 · 加强工作](条文补录1701.lean#L181) · [第 8 条 · 主体权利行使](条文补录901.lean#L376) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 10 条 · 义务](行为规范001.lean#L939) · [第 11 条 · 比例下限](条文补录101.lean#L564) · [第 12 条 · 同句分段核对义务与义务](条文补录13001.lean#L66) · [第 13 条 · 阶段义务](条文补录501.lean#L366) · [第 14 条 · 规定要求核对](条文补录1401.lean#L234) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L612) · [16](南京市城市绿化条例.lean#L11) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 18 条 · 阶段义务](条文补录501.lean#L379) · [第 19 条 · 条件义务](条文补录401.lean#L886) · [第 20 条 · 分句条件义务](条文补录601.lean#L638) · [第 21 条 · 条件义务](条文补录401.lean#L899) · [第 22 条 · 条件义务](条文补录401.lean#L912) · [第 23 条 · 义务限定核对·行为方式](条文补录10001.lean#L33) · [第 24 条 · 两项禁止](条文补录601.lean#L651) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L164) · [第 26 条 · 日数余量](条文补录001.lean#L1836) · [第 27 条 · 日数余量](条文补录001.lean#L1857) · [第 28 条 · 禁止](行为规范001.lean#L943) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 30 条 · 并列行为核对](条文补录2301.lean#L222) · [第 31 条 · 择一事由和适用性核对](条文补录7901.lean#L51) · [第 32 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 33 条 · 日数余量](条文补录001.lean#L1871) · [第 34 条 · 事前履责分支核对](条文补录3701.lean#L180) · [第 35 条 · 条件义务](条文补录401.lean#L925) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 37 条 · 制定编制主体](条文补录2201.lean#L233) · [38](南京市城市绿化条例.lean#L37) · [第 39 条 · 加强工作](条文补录1701.lean#L194) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 41 条 · 义务](行为规范001.lean#L947) · [第 42 条 · 义务](行为规范001.lean#L951) · [第 43 条 · 义务](行为规范001.lean#L955) · [第 44 条 · 期限余量](数值规则.lean#L351) · [第 45 条 · 义务与禁止](条文补录601.lean#L664) · [第 46 条 · 罚款区间](条文补录001.lean#L1892) · [第 47 条 · 罚款区间](条文补录001.lean#L1906) · [第 48 条 · 罚款区间](条文补录001.lean#L1920) · [第 49 条 · 罚款区间](条文补录001.lean#L1936) · [第 50 条 · 罚款区间](条文补录001.lean#L1949) · [第 51 条 · 罚款区间](条文补录001.lean#L1962) · [第 52 条 · 罚款区间](条文补录001.lean#L1977) · [第 53 条 · 倍数罚款](条文补录101.lean#L587) · [第 54 条 · 罚款区间](条文补录001.lean#L1990) · [第 55 条 · 倍数罚款](条文补录101.lean#L601) · [第 56 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 57 条 · 追责前提及认定核对](条文补录13701.lean#L65) · [第 58 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 59 条 · 何时开始施行](条文补录18101.lean#L14) |
| [南京市城市道路设施管理条例](原文/南京市城市道路设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 职责分工事项](条文补录801.lean#L311) · [第 4 条 · 办理程度核对](条文补录2501.lean#L195) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 6 条 · 禁止](行为规范001.lean#L962) · [第 7 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [8](南京市城市道路设施管理条例.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L176) · [第 10 条 · 制定编制主体](条文补录2201.lean#L246) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 12 条 · 及时办理](条文补录1201.lean#L481) · [第 13 条 · 禁止](行为规范001.lean#L966) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 15 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 16 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 17 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [第 18 条 · 条件与行为同案核对](条文补录14810.lean#L11) · [第 19 条 · 义务与禁止](条文补录601.lean#L677) · [第 20 条 · 日数余量](条文补录001.lean#L2003) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 22 条 · 义务](行为规范001.lean#L970) · [第 23 条 · 分项禁止](条文补录301.lean#L1029) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [25](南京市城市道路设施管理条例.lean#L43) · [第 26 条 · 并列行为核对](条文补录2301.lean#L236) · [第 27 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 28 条 · 罚款区间](条文补录001.lean#L2022) · [第 29 条 · 罚款区间](数值规则.lean#L370) · [30](南京市城市道路设施管理条例.lean#L79) · [第 31 条 · 罚款区间](条文补录001.lean#L2035) · [第 32 条 · 罚款上限](条文补录101.lean#L615) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 37 条 · 何时开始施行](条文补录14202.lean#L381) |
| [南京市大气污染防治条例](原文/南京市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 5 条 · 职责分工事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范001.lean#L977) · [第 7 条 · 义务](行为规范001.lean#L981) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 9 条 · 主体权利行使](条文补录901.lean#L389) · [第 10 条 · 义务](行为规范001.lean#L985) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 14 条 · 阶段义务](条文补录501.lean#L392) · [第 15 条 · 层级履行核对](条文补录4701.lean#L133) · [16](南京市大气污染防治条例.lean#L11) · [第 17 条 · 条件许可行为](条文补录901.lean#L402) · [第 18 条 · 分句条件禁止](条文补录601.lean#L690) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 21 条 · 公示公开要求](条文补录2401.lean#L167) · [第 22 条 · 列举情形之一](条文补录301.lean#L1049) · [第 23 条 · 义务](行为规范001.lean#L989) · [第 24 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 25 条 · 义务](行为规范001.lean#L993) · [第 26 条 · 禁止行为](条文补录001.lean#L2048) · [第 27 条 · 义务](行为规范001.lean#L997) · [第 28 条 · 鼓励事项](条文补录1501.lean#L264) · [第 29 条 · 分句条件义务](条文补录601.lean#L716) · [第 30 条 · 分句条件义务](条文补录601.lean#L729) · [第 31 条 · 分句条件义务](条文补录601.lean#L742) · [第 32 条 · 分句条件义务](条文补录601.lean#L755) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 34 条 · 主体许可行为](条文补录901.lean#L415) · [第 35 条 · 分句条件义务](条文补录601.lean#L768) · [第 36 条 · 主体权利行使](条文补录901.lean#L428) · [第 37 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 38 条 · 制定编制主体](条文补录2201.lean#L259) · [第 39 条 · 义务](行为规范001.lean#L1001) · [第 40 条 · 分句条件义务](条文补录601.lean#L781) · [第 41 条 · 义务](行为规范001.lean#L1005) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 43 条 · 并列三项任务](条文补录1101.lean#L273) · [第 44 条 · 加强工作](条文补录1701.lean#L207) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 46 条 · 分项义务](条文补录301.lean#L1068) · [第 47 条 · 义务](行为规范001.lean#L1009) · [第 48 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 50 条 · 制定文件](条文补录1601.lean#L428) · [第 51 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 52 条 · 适用语境与履行义务](条文补录14814.lean#L45) · [第 53 条 · 并列两项任务](条文补录1101.lean#L286) · [第 54 条 · 罚款区间](条文补录001.lean#L2064) · [第 55 条 · 罚款区间](数值规则.lean#L383) · [第 56 条 · 罚款区间](条文补录001.lean#L2077) · [第 57 条 · 罚款区间](条文补录001.lean#L2093) · [58](南京市大气污染防治条例.lean#L26) · [第 59 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 60 条 · 何时开始施行](条文补录14202.lean#L395) |
| [南京市夫子庙秦淮风光带风景名胜区条例](原文/南京市夫子庙秦淮风光带风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 义务](行为规范001.lean#L1016) · [第 5 条 · 分项义务](条文补录301.lean#L1086) · [第 6 条 · 职责分工事项](条文补录801.lean#L341) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 10 条 · 并列行为核对](条文补录2301.lean#L250) · [第 11 条 · 义务](行为规范001.lean#L1020) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 16 条 · 并列两项任务](条文补录1101.lean#L299) · [第 17 条 · 分句条件义务](条文补录601.lean#L807) · [第 18 条 · 义务](行为规范001.lean#L1024) · [第 19 条 · 清单义务适用](条文补录2001.lean#L97) · [第 20 条 · 义务](行为规范001.lean#L1028) · [第 21 条 · 义务](行为规范001.lean#L1032) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [23](南京市夫子庙秦淮风光带风景名胜区条例.lean#L11) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [25](南京市夫子庙秦淮风光带风景名胜区条例.lean#L26) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L247) · [第 28 条 · 加强工作](条文补录1701.lean#L220) · [第 29 条 · 义务](行为规范001.lean#L1036) · [第 30 条 · 义务](行为规范001.lean#L1040) · [第 31 条 · 条件义务](条文补录401.lean#L938) · [第 32 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 33 条 · 会同办理](条文补录1201.lean#L507) · [第 34 条 · 义务](行为规范001.lean#L1044) · [第 35 条 · 标准规范核对](条文补录1401.lean#L247) · [第 36 条 · 义务](行为规范001.lean#L1048) · [第 37 条 · 义务](行为规范001.lean#L1052) · [第 38 条 · 条件义务](条文补录401.lean#L951) · [第 39 条 · 义务](行为规范001.lean#L1056) · [第 40 条 · 禁止行为与对象同案核对](条文补录7601.lean#L284) · [第 41 条 · 义务](行为规范001.lean#L1060) · [第 42 条 · 期限余量](数值规则.lean#L396) · [第 43 条 · 条件义务](条文补录401.lean#L964) · [第 44 条 · 根据实际情况办理](条文补录1801.lean#L285) · [第 45 条 · 义务](行为规范001.lean#L1064) · [第 46 条 · 机构身份与可选事项记录](条文补录14811.lean#L10) · [第 47 条 · 规定要求核对](条文补录1401.lean#L260) · [第 48 条 · 分句条件义务](条文补录601.lean#L820) · [第 49 条 · 标准规范核对](条文补录1401.lean#L273) · [第 50 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 51 条 · 开展活动](条文补录1701.lean#L233) · [第 52 条 · 禁止行为](条文补录001.lean#L2106) · [第 53 条 · 规定要求核对](条文补录1401.lean#L286) · [第 54 条 · 禁止行为](条文补录001.lean#L2126) · [第 55 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 56 条 · 责任转致核对](条文补录3301.lean#L26) · [第 57 条 · 罚款区间](条文补录001.lean#L2147) · [第 58 条 · 罚款区间](条文补录001.lean#L2160) · [第 59 条 · 罚款区间](条文补录001.lean#L2175) · [第 60 条 · 罚款区间](条文补录001.lean#L2189) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 62 条 · 罚款区间](条文补录001.lean#L2202) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 64 条 · 何时开始施行](条文补录14202.lean#L409) |
| [南京市奖励和保护见义勇为人员条例](原文/南京市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 5 条 · 并列义务](条文补录401.lean#L977) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 7 条 · 及时办理](条文补录1201.lean#L520) · [第 8 条 · 并列两项任务](条文补录1101.lean#L312) · [第 9 条 · 条件义务](条文补录401.lean#L990) · [第 10 条 · 阶段义务](条文补录501.lean#L405) · [第 11 条 · 及时办理](条文补录1201.lean#L533) · [第 12 条 · 任一情形](条文补录001.lean#L2215) · [第 13 条 · 日数余量](条文补录001.lean#L2233) · [第 14 条 · 期限余量](数值规则.lean#L415) · [第 15 条 · 条件许可行为](条文补录901.lean#L441) · [第 16 条 · 及时办理](条文补录1201.lean#L546) · [17](南京市奖励和保护见义勇为人员条例.lean#L11) · [第 18 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 19 条 · 周期办理](条文补录1201.lean#L559) · [第 20 条 · 义务](行为规范001.lean#L1071) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L194) · [第 23 条 · 及时办理](条文补录1201.lean#L585) · [第 24 条 · 分句条件义务](条文补录601.lean#L833) · [第 25 条 · 转引依据与办理记录](条文补录14808.lean#L10) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 27 条 · 分句条件义务](条文补录601.lean#L846) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 29 条 · 实际情况和需要核对](条文补录14801.lean#L11) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 31 条 · 义务](行为规范001.lean#L1075) · [32](南京市奖励和保护见义勇为人员条例.lean#L30) · [第 33 条 · 条件义务](条文补录401.lean#L1003) · [第 34 条 · 条件义务](条文补录401.lean#L1016) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 37 条 · 可选办理方式](条文补录3101.lean#L334) · [第 38 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 41 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L65) · [第 42 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L96) · [第 43 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L83) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 47 条 · 何时开始施行](条文补录14202.lean#L423) |
| [南京市妇女权益保障条例](原文/南京市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 3 条 · 职责分工事项](条文补录801.lean#L356) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 义务](行为规范001.lean#L1082) · [7](南京市妇女权益保障条例.lean#L11) · [第 8 条 · 开展活动](条文补录1701.lean#L246) · [第 9 条 · 并列义务](条文补录401.lean#L1029) · [10](南京市妇女权益保障条例.lean#L37) · [第 11 条 · 村居委员会职责](条文补录701.lean#L157) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 14 条 · 分句条件义务](条文补录601.lean#L859) · [第 15 条 · 条件许可行为](条文补录901.lean#L454) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 17 条 · 并列义务](条文补录401.lean#L1042) · [第 18 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 20 条 · 及时办理](条文补录1201.lean#L598) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 26 条 · 并列两项任务](条文补录1101.lean#L325) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 28 条 · 工作措施与目标分列核对](条文补录14813.lean#L12) · [第 29 条 · 条件义务](条文补录401.lean#L1055) · [第 30 条 · 禁止事项正反记录核对](条文补录9701.lean#L332) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 34 条 · 鼓励事项](条文补录1501.lean#L278) · [第 35 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 36 条 · 适用语境与禁止行为](条文补录13801.lean#L96) · [第 37 条 · 前件合读与禁止行为](条文补录15301.lean#L407) · [第 38 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 40 条 · 鼓励事项](条文补录1501.lean#L292) · [第 41 条 · 选项和义务分句分别核对](条文补录10301.lean#L76) · [第 42 条 · 禁止事项正反记录核对](条文补录9701.lean#L372) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 44 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L92) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 46 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 47 条 · 前件合读与选择办理](条文补录15301.lean#L425) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 49 条 · 条件义务](条文补录401.lean#L1068) · [第 50 条 · 可选申请及提议](条文补录3101.lean#L348) · [第 51 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 52 条 · 条件授权分支核对](条文补录3701.lean#L194) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 55 条 · 何时开始施行](条文补录001.lean#L2247) |
| [南京市安全生产条例](原文/南京市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L260) · [5](南京市安全生产条例.lean#L11) · [第 6 条 · 加强工作](条文补录1701.lean#L259) · [7](南京市安全生产条例.lean#L35) · [第 8 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 9 条 · 加强工作](条文补录1701.lean#L272) · [第 10 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L32) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 12 条 · 分项义务](条文补录301.lean#L1111) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 16 条 · 义务](行为规范001.lean#L1089) · [第 17 条 · 义务](行为规范001.lean#L1093) · [第 18 条 · 义务](行为规范001.lean#L1097) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 20 条 · 义务](行为规范001.lean#L1101) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 22 条 · 并列三项任务](条文补录1101.lean#L338) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 24 条 · 鼓励事项](条文补录1501.lean#L306) · [第 25 条 · 加强工作](条文补录1701.lean#L285) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 27 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 28 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 29 条 · 义务](行为规范001.lean#L1105) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 36 条 · 条件下的义务与禁止](条文补录601.lean#L885) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 39 条 · 逐项分工核对](条文补录4301.lean#L92) · [第 40 条 · 分项义务](条文补录301.lean#L1131) · [第 41 条 · 村居委员会职责](条文补录701.lean#L170) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 43 条 · 义务](行为规范001.lean#L1109) · [第 44 条 · 义务](行为规范001.lean#L1113) · [第 45 条 · 义务](行为规范001.lean#L1117) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [47](南京市安全生产条例.lean#L65) · [48](南京市安全生产条例.lean#L75) · [第 49 条 · 适用语境与禁止行为](条文补录13801.lean#L164) · [第 50 条 · 并列三项任务](条文补录1101.lean#L351) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L493) · [第 52 条 · 阶段义务](条文补录501.lean#L418) · [第 53 条 · 条件禁止](条文补录401.lean#L1081) · [第 54 条 · 工作日数余量](条文补录001.lean#L2260) · [第 55 条 · 法律法规转致](条文补录1001.lean#L494) · [第 56 条 · 罚款区间](数值规则.lean#L429) · [第 57 条 · 罚款区间](条文补录001.lean#L2281) · [第 58 条 · 罚款区间](条文补录001.lean#L2294) · [第 59 条 · 罚款区间](条文补录001.lean#L2307) · [第 60 条 · 罚款区间](条文补录001.lean#L2320) · [第 61 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L101) · [第 62 条 · 任一情形](条文补录001.lean#L2333) · [第 63 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [第 64 条 · 何时开始施行](条文补录001.lean#L2351) |
| [南京市家政服务条例](原文/南京市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L1152) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 加强工作](条文补录1701.lean#L298) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 6 条 · 并列三项任务](条文补录1101.lean#L364) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 9 条 · 义务](行为规范001.lean#L1124) · [第 10 条 · 分项义务](条文补录301.lean#L1171) · [第 11 条 · 禁止行为](条文补录001.lean#L2364) · [第 12 条 · 义务](行为规范001.lean#L1128) · [第 13 条 · 义务与禁止](条文补录601.lean#L898) · [14](南京市家政服务条例.lean#L11) · [第 15 条 · 分项义务](条文补录301.lean#L1191) · [第 16 条 · 禁止行为](条文补录001.lean#L2385) · [第 17 条 · 行使条件与完整事项](条文补录2101.lean#L155) · [第 18 条 · 义务](行为规范001.lean#L1132) · [第 19 条 · 禁止行为](条文补录001.lean#L2404) · [第 20 条 · 并列三项任务](条文补录1101.lean#L377) · [第 21 条 · 并列三项任务](条文补录1101.lean#L390) · [第 22 条 · 政策表述与方式](条文补录1901.lean#L433) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 24 条 · 主体许可行为](条文补录901.lean#L467) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 26 条 · 义务](行为规范001.lean#L1136) · [第 27 条 · 鼓励事项](条文补录1501.lean#L320) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 29 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L1140) · [第 31 条 · 义务](行为规范001.lean#L1144) · [第 32 条 · 并列两项任务](条文补录1101.lean#L403) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L461) · [35](南京市家政服务条例.lean#L35) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 37 条 · 法律法规转致](条文补录1001.lean#L507) · [38](施行日期.lean#L1) |
| [南京市律师社会责任与执业保障条例](原文/南京市律师社会责任与执业保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 5 条 · 义务](行为规范001.lean#L1151) · [第 6 条 · 义务](行为规范001.lean#L1155) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 10 条 · 分句条件义务](条文补录601.lean#L911) · [第 11 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 12 条 · 鼓励事项](条文补录1501.lean#L334) · [第 13 条 · 并列两项任务](条文补录1101.lean#L416) · [第 14 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L202) · [第 15 条 · 鼓励事项](条文补录1501.lean#L348) · [第 16 条 · 办理程度核对](条文补录2501.lean#L286) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 18 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L221) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 20 条 · 并列两项任务](条文补录1101.lean#L429) · [第 21 条 · 并列三项任务](条文补录1101.lean#L442) · [第 22 条 · 并列义务](条文补录401.lean#L1094) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L332) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 26 条 · 主体许可行为](条文补录901.lean#L480) · [第 27 条 · 如实提供](条文补录1201.lean#L611) · [28](南京市律师社会责任与执业保障条例.lean#L11) · [第 29 条 · 并列两项任务](条文补录1101.lean#L455) · [第 30 条 · 期限余量](数值规则.lean#L442) · [第 31 条 · 条件义务](条文补录401.lean#L1107) · [第 32 条 · 加强工作](条文补录1701.lean#L311) · [第 33 条 · 条件义务](条文补录401.lean#L1120) · [第 34 条 · 分句条件义务](条文补录601.lean#L924) · [第 35 条 · 前件合读与选择办理](条文补录15301.lean#L551) · [第 36 条 · 条件义务](条文补录401.lean#L1133) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 38 条 · 并列义务](条文补录401.lean#L1146) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L506) · [第 40 条 · 分项禁止](条文补录301.lean#L1210) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 42 条 · 并列义务](条文补录401.lean#L1159) · [43](南京市律师社会责任与执业保障条例.lean#L27) · [第 44 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 46 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 47 条 · 何时开始施行](条文补录001.lean#L2423) |
| [南京市志愿服务条例](原文/南京市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 5 条 · 义务](行为规范001.lean#L69) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [7](南京市志愿服务条例.lean#L11) · [第 8 条 · 逐项权利核对](条文补录4301.lean#L108) · [第 9 条 · 清单义务适用](条文补录2001.lean#L111) · [第 10 条 · 主体许可行为](条文补录901.lean#L493) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 12 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 14 条 · 义务](行为规范001.lean#L73) · [第 15 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 16 条 · 办理程度核对](条文补录2501.lean#L325) · [第 17 条 · 分句条件义务](条文补录601.lean#L950) · [18](南京市志愿服务条例.lean#L52) · [第 19 条 · 可选办理方式](条文补录3101.lean#L362) · [第 20 条 · 阶段义务](条文补录501.lean#L431) · [第 21 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 22 条 · 并列两项任务](条文补录1101.lean#L468) · [第 23 条 · 义务](行为规范001.lean#L77) · [第 24 条 · 条件义务](条文补录401.lean#L1172) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 27 条 · 义务](行为规范001.lean#L81) · [第 28 条 · 办理管理主体](条文补录2201.lean#L272) · [29](南京市志愿服务条例.lean#L27) · [第 30 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L569) · [第 32 条 · 何时开始施行](条文补录14202.lean#L437) |
| [南京市房屋使用安全管理条例](原文/南京市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 7 条 · 直接负责事项](条文补录801.lean#L371) · [第 8 条 · 制定编制主体](条文补录2201.lean#L285) · [9](南京市房屋使用安全管理条例.lean#L11) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 11 条 · 分项禁止](条文补录301.lean#L1230) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 13 条 · 完整前件与排除分支](条文补录13201.lean#L28) · [第 14 条 · 分句条件义务](条文补录601.lean#L963) · [第 15 条 · 工作日数余量](条文补录001.lean#L2436) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L976) · [第 17 条 · 及时办理](条文补录1201.lean#L637) · [第 18 条 · 义务](行为规范002.lean#L12) · [第 19 条 · 规定要求核对](条文补录1401.lean#L312) · [第 20 条 · 列举情形之一](条文补录301.lean#L1249) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 22 条 · 条件义务](条文补录401.lean#L1185) · [第 23 条 · 分项义务](条文补录301.lean#L1268) · [第 24 条 · 并列行为核对](条文补录2301.lean#L264) · [第 25 条 · 日数余量](条文补录001.lean#L2450) · [第 26 条 · 期限余量](数值规则.lean#L457) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L989) · [第 28 条 · 义务](行为规范002.lean#L16) · [第 29 条 · 条件禁止](条文补录401.lean#L1198) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 31 条 · 及时办理](条文补录1201.lean#L650) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 34 条 · 义务](行为规范002.lean#L20) · [第 35 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 36 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 37 条 · 本级和同级财政归属](条文补录32901.lean#L9) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 39 条 · 义务](行为规范002.lean#L24) · [40](南京市房屋使用安全管理条例.lean#L32) · [第 41 条 · 数量下限](条文补录101.lean#L626) · [第 42 条 · 义务](行为规范002.lean#L28) · [第 43 条 · 数量下限](条文补录101.lean#L638) · [第 44 条 · 分句条件义务](条文补录601.lean#L1002) · [第 45 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 46 条 · 义务](行为规范002.lean#L32) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 48 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 50 条 · 义务和选项分句分别核对](条文补录10301.lean#L108) · [第 51 条 · 标准规范核对](条文补录1401.lean#L325) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 53 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 55 条 · 分项义务](条文补录301.lean#L1288) · [第 56 条 · 分项义务](条文补录301.lean#L1309) · [第 57 条 · 分项义务](条文补录301.lean#L1333) · [第 58 条 · 义务](行为规范002.lean#L36) · [第 59 条 · 义务](行为规范002.lean#L40) · [第 60 条 · 罚款区间](条文补录001.lean#L2463) · [第 61 条 · 罚款区间](条文补录001.lean#L2478) · [第 62 条 · 罚款区间](条文补录001.lean#L2491) · [第 63 条 · 罚款区间](条文补录001.lean#L2504) · [第 64 条 · 罚款区间](条文补录001.lean#L2517) · [第 65 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L119) · [第 66 条 · 罚款区间](条文补录001.lean#L2531) · [第 67 条 · 罚款区间](条文补录001.lean#L2545) · [第 68 条 · 罚款区间](条文补录001.lean#L2558) · [第 69 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 70 条 · 追责前提及认定核对](条文补录13701.lean#L119) · [第 71 条 · 列举行为行政处分核对](条文补录3401.lean#L68) · [第 72 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 73 条 · 义务](行为规范002.lean#L44) · [第 74 条 · 何时开始施行](条文补录14202.lean#L451) |
| [南京市技术市场促进条例](原文/南京市技术市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 3 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 4 条 · 义务](行为规范002.lean#L51) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 8 条 · 禁止行为](条文补录001.lean#L2571) · [第 9 条 · 会同分工核对](条文补录4401.lean#L28) · [第 10 条 · 政策表述与方式](条文补录1901.lean#L531) · [第 11 条 · 并列行为核对](条文补录2301.lean#L278) · [12](南京市技术市场促进条例.lean#L11) · [第 13 条 · 日数余量](条文补录001.lean#L2589) · [第 14 条 · 鼓励事项](条文补录1501.lean#L362) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 16 条 · 按时办理](条文补录1201.lean#L663) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L676) · [第 18 条 · 鼓励事项](条文补录1501.lean#L376) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L390) · [20](南京市技术市场促进条例.lean#L28) · [第 21 条 · 分项义务](条文补录301.lean#L1353) · [第 22 条 · 日数余量](条文补录001.lean#L2604) · [第 23 条 · 可选行为记录](条文补录9901.lean#L145) · [第 24 条 · 条件义务](条文补录401.lean#L1211) · [第 25 条 · 义务](行为规范002.lean#L55) · [第 26 条 · 义务](行为规范002.lean#L59) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 30 条 · 期限余量](数值规则.lean#L471) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 32 条 · 义务](行为规范002.lean#L63) · [第 33 条 · 罚款区间](条文补录001.lean#L2620) · [第 34 条 · 列举行为行政处分核对](条文补录3401.lean#L82) · [第 35 条 · 可选行为逐份记录核对](条文补录9101.lean#L210) · [第 36 条 · 何时开始施行](条文补录14202.lean#L465) |
| [南京市授予荣誉市民称号条例](原文/南京市授予荣誉市民称号条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24) | 15 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [3](南京市授予荣誉市民称号条例.lean#L11) · [第 4 条 · 列举条件择一核对](条文补录4201.lean#L137) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 6 条 · 并列行为核对](条文补录2301.lean#L292) · [第 7 条 · 阶段义务](条文补录501.lean#L444) · [第 8 条 · 决定审批主体](条文补录2201.lean#L298) · [9](南京市授予荣誉市民称号条例.lean#L25) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 11 条 · 义务](行为规范001.lean#L88) · [第 12 条 · 及时办理](条文补录1201.lean#L689) · [第 13 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L11) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 15 条 · 何时开始施行](条文补录14202.lean#L479) |
| [南京市排水条例](原文/南京市排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 加强工作](条文补录1701.lean#L324) · [第 5 条 · 职责分工事项](条文补录801.lean#L386) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 7 条 · 义务](行为规范002.lean#L70) · [第 8 条 · 义务](行为规范002.lean#L74) · [第 9 条 · 并列义务](条文补录401.lean#L1224) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L364) · [第 11 条 · 义务](行为规范002.lean#L78) · [第 12 条 · 规定要求核对](条文补录1401.lean#L338) · [第 13 条 · 条件义务](条文补录401.lean#L1237) · [第 14 条 · 加强工作](条文补录1701.lean#L337) · [第 15 条 · 依规办理核对](条文补录3801.lean#L110) · [第 16 条 · 义务](行为规范002.lean#L82) · [第 17 条 · 义务](行为规范002.lean#L86) · [第 18 条 · 并列行为核对](条文补录2301.lean#L306) · [19](南京市排水条例.lean#L11) · [第 20 条 · 义务](行为规范002.lean#L90) · [第 21 条 · 期限余量](数值规则.lean#L485) · [第 22 条 · 工作日数余量](条文补录001.lean#L2633) · [第 23 条 · 日数余量](条文补录001.lean#L2648) · [第 24 条 · 办理场合与履行记录](条文补录10701.lean#L212) · [25](南京市排水条例.lean#L34) · [第 26 条 · 条件义务](条文补录401.lean#L1250) · [第 27 条 · 义务](行为规范002.lean#L94) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 29 条 · 义务](行为规范002.lean#L98) · [第 30 条 · 阶段义务](条文补录501.lean#L457) · [第 31 条 · 禁止](行为规范002.lean#L102) · [第 32 条 · 义务](行为规范002.lean#L106) · [第 33 条 · 条件禁止](条文补录401.lean#L1263) · [第 34 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 35 条 · 分项义务](条文补录301.lean#L1371) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 37 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 38 条 · 条件义务](条文补录401.lean#L1276) · [第 39 条 · 分项禁止](条文补录301.lean#L1391) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 41 条 · 清单义务适用](条文补录2001.lean#L125) · [第 42 条 · 逐项分工核对](条文补录4301.lean#L124) · [第 43 条 · 义务](行为规范002.lean#L110) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 45 条 · 数量上限](条文补录101.lean#L650) · [第 46 条 · 义务与禁止](条文补录601.lean#L1015) · [第 47 条 · 义务](行为规范002.lean#L114) · [第 48 条 · 罚款区间](条文补录002.lean#L14) · [第 49 条 · 罚款区间](条文补录002.lean#L27) · [第 50 条 · 罚款区间](条文补录002.lean#L40) · [第 51 条 · 罚款区间](条文补录002.lean#L53) · [第 52 条 · 罚款区间](条文补录002.lean#L66) · [第 53 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 54 条 · 分项释义同一对象核对](条文补录9201.lean#L131) · [第 55 条 · 何时开始施行](条文补录14202.lean#L493) |
| [南京市政府投资建设项目审计监督条例](原文/南京市政府投资建设项目审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 并列两项任务](条文补录1101.lean#L481) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 7 条 · 逐年办理](条文补录1201.lean#L715) · [第 8 条 · 义务](行为规范002.lean#L121) · [9](南京市政府投资建设项目审计监督条例.lean#L11) · [第 10 条 · 义务](行为规范002.lean#L125) · [第 11 条 · 制定文件](条文补录1601.lean#L571) · [第 12 条 · 义务](行为规范002.lean#L129) · [第 13 条 · 条件义务](条文补录401.lean#L1289) · [第 14 条 · 义务](行为规范002.lean#L133) · [第 15 条 · 分项义务](条文补录301.lean#L1414) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 17 条 · 义务](行为规范002.lean#L137) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 19 条 · 义务](行为规范002.lean#L141) · [第 20 条 · 义务](行为规范002.lean#L145) · [第 21 条 · 工作日数余量](条文补录002.lean#L81) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 23 条 · 罚款区间](数值规则.lean#L500) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 25 条 · 义务](行为规范002.lean#L149) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L151) · [27](南京市政府投资建设项目审计监督条例.lean#L42) · [第 28 条 · 何时开始施行](条文补录14202.lean#L507) |
| [南京市教育督导条例](原文/南京市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 4 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 6 条 · 加强工作](条文补录1701.lean#L350) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [第 9 条 · 分项义务](条文补录301.lean#L1439) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 11 条 · 主体许可行为](条文补录901.lean#L506) · [第 12 条 · 全部条件](条文补录002.lean#L95) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 14 条 · 义务](行为规范002.lean#L156) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L728) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [19](南京市教育督导条例.lean#L11) · [第 20 条 · 数量下限](条文补录101.lean#L661) · [第 21 条 · 数量下限](条文补录101.lean#L673) · [第 22 条 · 清单许可适用](条文补录2001.lean#L139) · [第 23 条 · 期限余量](数值规则.lean#L513) · [24](南京市教育督导条例.lean#L35) · [第 25 条 · 及时办理](条文补录1201.lean#L741) · [第 26 条 · 条件义务](条文补录401.lean#L1302) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 29 条 · 阶段义务](条文补录501.lean#L470) · [第 30 条 · 及时办理](条文补录1201.lean#L754) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 35 条 · 何时开始施行](条文补录14202.lean#L521) |
| [南京市文明行为促进条例](原文/南京市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L1461) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 8 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 9 条 · 主体权利行使](条文补录901.lean#L519) · [第 10 条 · 义务](行为规范001.lean#L95) · [第 11 条 · 义务](行为规范001.lean#L99) · [第 12 条 · 义务](行为规范001.lean#L103) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L172) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L188) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L204) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L301) · [第 21 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L236) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [25](南京市文明行为促进条例.lean#L11) · [第 26 条 · 周期办理](条文补录1201.lean#L767) · [第 27 条 · 义务](行为规范001.lean#L107) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 29 条 · 并列依据核对](条文补录2301.lean#L320) · [第 30 条 · 义务](行为规范001.lean#L111) · [第 31 条 · 义务](行为规范001.lean#L115) · [第 32 条 · 义务](行为规范001.lean#L119) · [第 33 条 · 可选行为记录](条文补录9901.lean#L164) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 35 条 · 鼓励事项](条文补录1501.lean#L404) · [第 36 条 · 阶段义务](条文补录501.lean#L483) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 38 条 · 制度建立和完善分项核对](条文补录7201.lean#L116) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 41 条 · 并列两项任务](条文补录1101.lean#L494) · [第 42 条 · 义务](行为规范001.lean#L123) · [第 43 条 · 阶段义务](条文补录501.lean#L496) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L1028) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 47 条 · 处理依据转引核对](条文补录13701.lean#L137) · [48](南京市文明行为促进条例.lean#L36) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 50 条 · 何时开始施行](条文补录14202.lean#L535) |
| [南京市旅游市场管理条例](原文/南京市旅游市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 直接负责事项](条文补录801.lean#L401) · [第 4 条 · 并列主体的权利行使](条文补录13101.lean#L26) · [第 5 条 · 全部条件](条文补录002.lean#L114) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 8 条 · 日数余量](条文补录002.lean#L132) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 10 条 · 阶段禁止](条文补录501.lean#L509) · [第 11 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 12 条 · 同句分段核对义务与义务](条文补录13001.lean#L84) · [第 13 条 · 禁止行为](条文补录002.lean#L145) · [第 14 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [15](南京市旅游市场管理条例.lean#L64) · [第 16 条 · 条件禁止](条文补录401.lean#L1315) · [第 17 条 · 条件义务](条文补录401.lean#L1328) · [第 18 条 · 阶段义务](条文补录501.lean#L522) · [第 19 条 · 并列行为核对](条文补录2301.lean#L334) · [第 20 条 · 分项义务](条文补录301.lean#L1478) · [21](南京市旅游市场管理条例.lean#L11) · [第 22 条 · 义务与禁止](条文补录601.lean#L1054) · [第 23 条 · 加强工作](条文补录1701.lean#L363) · [第 24 条 · 义务](行为规范002.lean#L163) · [第 25 条 · 义务](行为规范002.lean#L167) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [27](南京市旅游市场管理条例.lean#L27) · [第 28 条 · 日数余量](条文补录002.lean#L165) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 30 条 · 罚款区间](数值规则.lean#L534) · [第 31 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 32 条 · 条件许可行为](条文补录901.lean#L532) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 34 条 · 何时开始施行](条文补录14202.lean#L549) |
| [南京市旅游条例](原文/南京市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1502) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 4 条 · 加强工作](条文补录1701.lean#L376) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 7 条 · 义务](行为规范002.lean#L174) · [第 8 条 · 义务](行为规范002.lean#L178) · [第 9 条 · 义务](行为规范002.lean#L182) · [第 10 条 · 明列事项的承办核对](条文补录15001.lean#L12) · [第 11 条 · 政策表述与资格](条文补录1901.lean#L615) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L629) · [13](南京市旅游条例.lean#L11) · [第 14 条 · 会同办理](条文补录1201.lean#L819) · [第 15 条 · 阶段义务](条文补录501.lean#L535) · [第 16 条 · 并列两项任务](条文补录1101.lean#L507) · [第 17 条 · 义务](行为规范002.lean#L186) · [第 18 条 · 并列三项任务](条文补录1101.lean#L520) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 20 条 · 义务](行为规范002.lean#L190) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 22 条 · 义务](行为规范002.lean#L194) · [第 23 条 · 分句条件义务](条文补录601.lean#L1067) · [第 24 条 · 义务](行为规范002.lean#L198) · [第 25 条 · 禁止行为](条文补录002.lean#L180) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 27 条 · 义务](行为规范002.lean#L202) · [第 28 条 · 分句条件义务](条文补录601.lean#L1080) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L832) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 31 条 · 会同办理](条文补录1201.lean#L845) · [第 32 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 33 条 · 义务](行为规范002.lean#L206) · [第 34 条 · 及时办理](条文补录1201.lean#L858) · [第 35 条 · 数量下限](条文补录101.lean#L687) · [第 36 条 · 普遍禁止](条文补录701.lean#L183) · [第 37 条 · 立即办理](条文补录1201.lean#L871) · [第 38 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 39 条 · 并列原则核对](条文补录1401.lean#L364) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [第 41 条 · 层级履行核对](条文补录4701.lean#L148) · [第 42 条 · 义务](行为规范002.lean#L210) · [第 43 条 · 义务](行为规范002.lean#L214) · [第 44 条 · 义务](行为规范002.lean#L218) · [第 45 条 · 阶段义务](条文补录501.lean#L548) · [46](南京市旅游条例.lean#L32) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 48 条 · 逐项分工核对](条文补录4301.lean#L252) · [第 49 条 · 逐项分工核对](条文补录4301.lean#L268) · [第 50 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L318) · [第 51 条 · 义务](行为规范002.lean#L222) · [第 52 条 · 任一情形](条文补录002.lean#L202) · [第 53 条 · 任一情形](条文补录002.lean#L219) · [第 54 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 55 条 · 工作日数余量](条文补录002.lean#L241) · [第 56 条 · 并列两项任务](条文补录1101.lean#L533) · [第 57 条 · 工作日数余量](条文补录002.lean#L261) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 59 条 · 内部条款的不符合或违反条件](条文补录32201.lean#L8) · [第 60 条 · 罚款区间](数值规则.lean#L547) · [第 61 条 · 罚款区间](条文补录002.lean#L275) · [第 62 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 64 条 · 何时开始施行](条文补录14202.lean#L563) |
| [南京市未成年人保护条例](原文/南京市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 未满周岁](条文补录101.lean#L699) · [第 3 条 · 办理程度核对](条文补录2501.lean#L377) · [第 4 条 · 层级职责核对](条文补录4701.lean#L163) · [第 5 条 · 层级履行核对](条文补录4701.lean#L178) · [第 6 条 · 并列两项任务](条文补录1101.lean#L546) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 9 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L1518) · [第 11 条 · 工作日数余量](条文补录002.lean#L288) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [13](南京市未成年人保护条例.lean#L53) · [第 14 条 · 义务](行为规范002.lean#L229) · [第 15 条 · 阶段义务](条文补录501.lean#L561) · [第 16 条 · 加强工作](条文补录1701.lean#L389) · [第 17 条 · 阶段义务](条文补录501.lean#L574) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L190) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 20 条 · 未满周岁](条文补录101.lean#L710) · [第 21 条 · 条件义务](条文补录401.lean#L1341) · [第 22 条 · 当时履责分支核对](条文补录3701.lean#L222) · [第 23 条 · 触发事实下的义务记录](条文补录12301.lean#L47) · [第 24 条 · 未满周岁](条文补录101.lean#L726) · [第 25 条 · 义务](行为规范002.lean#L233) · [第 26 条 · 禁止行为](条文补录002.lean#L302) · [第 27 条 · 义务](行为规范002.lean#L237) · [第 28 条 · 义务](行为规范002.lean#L241) · [第 29 条 · 义务](行为规范002.lean#L245) · [第 30 条 · 义务](行为规范002.lean#L249) · [第 31 条 · 义务](行为规范002.lean#L253) · [第 32 条 · 义务](行为规范002.lean#L257) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 35 条 · 义务](行为规范002.lean#L261) · [第 36 条 · 禁止](行为规范002.lean#L265) · [第 37 条 · 立即办理](条文补录1201.lean#L884) · [38](南京市未成年人保护条例.lean#L11) · [39](南京市未成年人保护条例.lean#L27) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 41 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 42 条 · 并列行为核对](条文补录2301.lean#L348) · [第 43 条 · 条件义务](条文补录401.lean#L1354) · [第 44 条 · 条件义务](条文补录401.lean#L1367) · [第 45 条 · 条件义务](条文补录401.lean#L1380) · [第 46 条 · 条件权利行使](条文补录901.lean#L545) · [第 47 条 · 义务](行为规范002.lean#L269) · [第 48 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L48) · [第 49 条 · 权利行使对象核对](条文补录2901.lean#L96) · [第 50 条 · 期限余量](数值规则.lean#L560) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 52 条 · 任一情形](条文补录002.lean#L322) · [第 53 条 · 条件禁止](条文补录401.lean#L1393) · [第 54 条 · 条件义务](条文补录401.lean#L1406) · [第 55 条 · 未满周岁](条文补录101.lean#L737) · [第 56 条 · 条件义务](条文补录401.lean#L1419) · [第 57 条 · 未满周岁](条文补录101.lean#L749) · [第 58 条 · 条件下的义务与禁止](条文补录601.lean#L1093) · [第 59 条 · 义务](行为规范002.lean#L273) · [第 60 条 · 分句条件义务](条文补录601.lean#L1106) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 65 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 66 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 67 条 · 何时开始施行](条文补录14202.lean#L577) |
| [南京市档案条例](原文/南京市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L162) · [3](南京市档案条例.lean#L61) · [第 4 条 · 义务](行为规范002.lean#L280) · [第 5 条 · 加强工作](条文补录1701.lean#L402) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [7](南京市档案条例.lean#L71) · [第 8 条 · 义务](行为规范002.lean#L284) · [第 9 条 · 日数余量](条文补录002.lean#L338) · [第 10 条 · 及时办理](条文补录1201.lean#L897) · [第 11 条 · 日数余量](条文补录002.lean#L352) · [第 12 条 · 并列行为核对](条文补录2301.lean#L362) · [第 13 条 · 日数余量](条文补录002.lean#L365) · [第 14 条 · 并列三项任务](条文补录1101.lean#L559) · [第 15 条 · 报告报送要求](条文补录2401.lean#L180) · [16](南京市档案条例.lean#L11) · [17](南京市档案条例.lean#L32) · [第 18 条 · 期限余量](数值规则.lean#L575) · [第 19 条 · 阶段义务](条文补录501.lean#L587) · [第 20 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 21 条 · 明示前提的承办核对](条文补录10601.lean#L97) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 23 条 · 各级职责](条文补录701.lean#L196) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 25 条 · 分句条件禁止](条文补录601.lean#L1119) · [第 26 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 27 条 · 罚款区间](条文补录002.lean#L378) · [第 28 条 · 法律法规转致](条文补录1001.lean#L663) · [第 29 条 · 义务](行为规范002.lean#L288) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 31 条 · 何时开始施行](条文补录14202.lean#L591) |
| [南京市森林消防条例](原文/南京市森林消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1539) · [第 3 条 · 各级职责](条文补录701.lean#L209) · [第 4 条 · 义务](行为规范002.lean#L295) · [第 5 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [6](南京市森林消防条例.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L1555) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L597) · [9](南京市森林消防条例.lean#L33) · [第 10 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 11 条 · 义务](行为规范002.lean#L299) · [第 12 条 · 分项义务](条文补录301.lean#L1578) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 14 条 · 单项禁止记录核对](条文补录14803.lean#L12) · [第 15 条 · 日数余量](条文补录002.lean#L391) · [第 16 条 · 无偿办理](条文补录1201.lean#L910) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 19 条 · 禁止](行为规范002.lean#L303) · [第 20 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 22 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L335) · [第 23 条 · 事后履责分支核对](条文补录3701.lean#L236) · [第 24 条 · 及时办理](条文补录1201.lean#L923) · [第 25 条 · 任一情形](条文补录002.lean#L411) · [第 26 条 · 罚款区间](数值规则.lean#L588) · [第 27 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L62) · [第 28 条 · 何时开始施行](条文补录14401.lean#L28) |
| [南京市残疾人保障条例](原文/南京市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8) | 59 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录301.lean#L1598) · [第 3 条 · 两项禁止](条文补录601.lean#L1145) · [第 4 条 · 村居委员会职责](条文补录701.lean#L222) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L390) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L205) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 11 条 · 制度建立和完善分项核对](条文补录7201.lean#L131) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L623) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L936) · [第 15 条 · 未满周岁](条文补录101.lean#L761) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 17 条 · 结合特定情况办理](条文补录1801.lean#L389) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 21 条 · 明示前提的承办核对](条文补录10601.lean#L114) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 24 条 · 加强工作](条文补录1701.lean#L415) · [25](南京市残疾人保障条例.lean#L11) · [第 26 条 · 办理管理主体](条文补录2201.lean#L311) · [第 27 条 · 逐年办理](条文补录1201.lean#L949) · [28](南京市残疾人保障条例.lean#L33) · [第 29 条 · 鼓励事项](条文补录1501.lean#L446) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L460) · [第 31 条 · 义务](行为规范002.lean#L310) · [第 32 条 · 义务与禁止](条文补录601.lean#L1158) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 34 条 · 并列行动分别核对](条文补录6001.lean#L220) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 36 条 · 条件许可行为](条文补录901.lean#L558) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 38 条 · 并列三项任务](条文补录1101.lean#L572) · [第 39 条 · 鼓励事项](条文补录1501.lean#L474) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 41 条 · 清单权利适用](条文补录2001.lean#L153) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 43 条 · 两项措施逐项核对](条文补录10401.lean#L164) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 45 条 · 并列义务](条文补录401.lean#L1432) · [第 46 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 47 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 48 条 · 禁止](行为规范002.lean#L314) · [第 49 条 · 并列义务](条文补录401.lean#L1445) · [第 50 条 · 并列行为核对](条文补录2301.lean#L376) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 52 条 · 同案两步履行核对](条文补录6001.lean#L250) · [第 53 条 · 法律法规转致](条文补录1001.lean#L689) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 55 条 · 罚款区间](数值规则.lean#L605) · [第 56 条 · 罚款区间](条文补录002.lean#L430) · [第 57 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 58 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 59 条 · 何时开始施行](条文补录14202.lean#L605) |
| [南京市民用建筑节能条例](原文/南京市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L1614) · [第 3 条 · 直接负责事项](条文补录801.lean#L431) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L688) · [第 5 条 · 并列义务](条文补录401.lean#L1458) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 7 条 · 义务](行为规范002.lean#L321) · [第 8 条 · 义务](行为规范002.lean#L325) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L230) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1171) · [第 11 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 15 条 · 鼓励事项](条文补录1501.lean#L488) · [第 16 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 17 条 · 标准规范核对](条文补录1401.lean#L377) · [第 18 条 · 明示办理依据核对](条文补录14815.lean#L10) · [第 19 条 · 实际情况和需要核对](条文补录7401.lean#L146) · [第 20 条 · 期限余量](数值规则.lean#L619) · [第 21 条 · 义务](行为规范002.lean#L329) · [第 22 条 · 义务](行为规范002.lean#L333) · [第 23 条 · 义务](行为规范002.lean#L337) · [第 24 条 · 义务](行为规范002.lean#L341) · [第 25 条 · 义务](行为规范002.lean#L345) · [第 26 条 · 条件禁止](条文补录401.lean#L1471) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L265) · [28](南京市民用建筑节能条例.lean#L11) · [第 29 条 · 组织实施主体](条文补录2201.lean#L324) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 32 条 · 条件义务](条文补录401.lean#L1484) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 36 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [37](南京市民用建筑节能条例.lean#L63) · [第 38 条 · 义务](行为规范002.lean#L349) · [第 39 条 · 义务](行为规范002.lean#L353) · [第 40 条 · 义务](行为规范002.lean#L357) · [第 41 条 · 并列三项任务](条文补录1101.lean#L585) · [第 42 条 · 义务](行为规范002.lean#L361) · [第 43 条 · 职责清单中适用项目的记录](条文补录12801.lean#L63) · [第 44 条 · 义务](行为规范002.lean#L365) · [第 45 条 · 罚款区间](条文补录002.lean#L444) · [第 46 条 · 罚款区间](条文补录002.lean#L457) · [第 47 条 · 罚款区间](条文补录002.lean#L470) · [第 48 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L702) · [50](南京市民用建筑节能条例.lean#L30) · [第 51 条 · 独立分句的排除适用与事项核对](条文补录16801.lean#L53) |
| [南京市水库保护条例](原文/南京市水库保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134) | 48 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 并列五项任务](条文补录1101.lean#L598) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L113) · [第 7 条 · 决定审批主体](条文补录2201.lean#L337) · [第 8 条 · 规划方案核对](条文补录1401.lean#L390) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 10 条 · 普遍禁止](条文补录701.lean#L235) · [第 11 条 · 可选行为记录](条文补录9901.lean#L183) · [12](南京市水库保护条例.lean#L11) · [第 13 条 · 前件合读与禁止行为](条文补录15301.lean#L677) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 15 条 · 并列行为核对](条文补录2301.lean#L390) · [第 16 条 · 义务](行为规范002.lean#L372) · [第 17 条 · 义务](行为规范002.lean#L376) · [第 18 条 · 义务与禁止](条文补录601.lean#L1184) · [19](南京市水库保护条例.lean#L35) · [第 20 条 · 并列原则核对](条文补录1401.lean#L403) · [第 21 条 · 符合要求核对](条文补录3801.lean#L152) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 25 条 · 规划方案核对](条文补录1401.lean#L416) · [第 26 条 · 阶段义务](条文补录501.lean#L600) · [第 27 条 · 阶段义务](条文补录501.lean#L613) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 30 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 31 条 · 公示公开要求](条文补录2401.lean#L193) · [第 32 条 · 并列三项任务](条文补录1101.lean#L611) · [第 33 条 · 义务](行为规范002.lean#L380) · [第 34 条 · 义务](行为规范002.lean#L384) · [第 35 条 · 同句分段核对义务与禁止](条文补录15002.lean#L12) · [第 36 条 · 分项义务](条文补录301.lean#L1632) · [第 37 条 · 分项义务](条文补录301.lean#L1653) · [第 38 条 · 分项义务](条文补录301.lean#L1672) · [第 39 条 · 分句条件义务](条文补录601.lean#L1197) · [第 40 条 · 义务](行为规范002.lean#L388) · [第 41 条 · 义务](行为规范002.lean#L392) · [第 42 条 · 法律法规转致](条文补录1001.lean#L715) · [第 43 条 · 任一情形](条文补录002.lean#L483) · [第 44 条 · 罚款区间](数值规则.lean#L633) · [第 45 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 47 条 · 分项释义同一对象核对](条文补录9201.lean#L146) · [第 48 条 · 何时开始施行](条文补录002.lean#L504) |
| [南京市水环境保护条例](原文/南京市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L1692) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 7 条 · 组织开展活动](条文补录1701.lean#L428) · [第 8 条 · 条件义务](条文补录401.lean#L1497) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 10 条 · 制定编制主体](条文补录2201.lean#L350) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 12 条 · 条件禁止](条文补录401.lean#L1510) · [13](南京市水环境保护条例.lean#L11) · [14](南京市水环境保护条例.lean#L26) · [第 15 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 16 条 · 并列三项任务](条文补录1101.lean#L624) · [第 17 条 · 阶段义务](条文补录501.lean#L626) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 20 条 · 条件义务](条文补录401.lean#L1523) · [第 21 条 · 层级履行核对](条文补录4701.lean#L193) · [第 22 条 · 义务](行为规范002.lean#L399) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 24 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L30) · [第 25 条 · 普遍禁止](条文补录701.lean#L248) · [第 26 条 · 条件义务](条文补录401.lean#L1536) · [第 27 条 · 分项禁止](条文补录301.lean#L1708) · [第 28 条 · 分项禁止](条文补录301.lean#L1729) · [第 29 条 · 禁止性分句的行为核对](条文补录30201.lean#L55) · [第 30 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 31 条 · 义务](行为规范002.lean#L403) · [第 32 条 · 分句条件义务](条文补录601.lean#L1210) · [第 33 条 · 并列五项任务](条文补录1101.lean#L637) · [第 34 条 · 层级履行核对](条文补录4701.lean#L208) · [第 35 条 · 分句条件义务](条文补录601.lean#L1223) · [第 36 条 · 分项义务](条文补录301.lean#L1750) · [第 37 条 · 按引导语核对前两项义务](条文补录16301.lean#L300) · [第 38 条 · 义务](行为规范002.lean#L407) · [第 39 条 · 数量下限](条文补录101.lean#L773) · [第 40 条 · 条件许可行为](条文补录901.lean#L571) · [第 41 条 · 义务](行为规范002.lean#L411) · [第 42 条 · 并列义务](条文补录401.lean#L1549) · [第 43 条 · 层级履行核对](条文补录4701.lean#L223) · [第 44 条 · 并列义务](条文补录401.lean#L1562) · [第 45 条 · 罚款区间](数值规则.lean#L646) · [第 46 条 · 前件合读与选择办理](条文补录15301.lean#L713) · [第 47 条 · 何时开始施行](条文补录14202.lean#L619) |
| [南京市汤山旅游资源保护条例](原文/南京市汤山旅游资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 制定编制主体](条文补录2201.lean#L363) · [第 3 条 · 并列原则核对](条文补录1401.lean#L429) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 5 条 · 分项义务](条文补录301.lean#L1770) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 7 条 · 义务](行为规范002.lean#L418) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 9 条 · 义务](行为规范002.lean#L422) · [第 10 条 · 规划方案核对](条文补录1401.lean#L442) · [第 11 条 · 组织活动](条文补录1701.lean#L441) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L1236) · [第 13 条 · 规划方案核对](条文补录1401.lean#L455) · [第 14 条 · 条件义务](条文补录401.lean#L1575) · [第 15 条 · 并列原则核对](条文补录1401.lean#L468) · [第 16 条 · 办理依据核对](条文补录3801.lean#L166) · [第 17 条 · 规划方案核对](条文补录1401.lean#L481) · [第 18 条 · 并列两项任务](条文补录1101.lean#L650) · [第 19 条 · 义务](行为规范002.lean#L426) · [第 20 条 · 义务](行为规范002.lean#L430) · [21](南京市汤山旅游资源保护条例.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L1588) · [第 23 条 · 禁止行为](条文补录002.lean#L517) · [24](南京市汤山旅游资源保护条例.lean#L53) · [第 25 条 · 义务](行为规范002.lean#L434) · [第 26 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L83) · [第 27 条 · 义务](行为规范002.lean#L438) · [第 28 条 · 义务](行为规范002.lean#L442) · [第 29 条 · 加强工作](条文补录1701.lean#L454) · [第 30 条 · 符合要求核对](条文补录3801.lean#L180) · [第 31 条 · 义务](行为规范002.lean#L446) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [第 33 条 · 条件义务](条文补录401.lean#L1601) · [34](南京市汤山旅游资源保护条例.lean#L27) · [第 35 条 · 明示前提的承办核对](条文补录10601.lean#L131) · [第 36 条 · 分项禁止](条文补录301.lean#L1792) · [第 37 条 · 义务](行为规范002.lean#L450) · [第 38 条 · 任一情形](条文补录002.lean#L537) · [第 39 条 · 罚款区间](数值规则.lean#L660) · [第 40 条 · 罚款区间](条文补录002.lean#L552) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 42 条 · 倍数罚款](条文补录101.lean#L791) · [第 43 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 45 条 · 何时开始施行](条文补录14202.lean#L633) |
| [南京市流动人口服务管理条例](原文/南京市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L753) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 7 条 · 直接负责事项](条文补录801.lean#L476) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 10 条 · 日数余量](条文补录002.lean#L566) · [11](南京市流动人口服务管理条例.lean#L11) · [12](南京市流动人口服务管理条例.lean#L31) · [第 13 条 · 条件义务](条文补录401.lean#L1614) · [第 14 条 · 前件和对应事项之同时办理](条文补录19501.lean#L152) · [第 15 条 · 日数余量](条文补录002.lean#L580) · [第 16 条 · 期限余量](数值规则.lean#L675) · [第 17 条 · 日数余量](条文补录002.lean#L595) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 19 条 · 义务与禁止](条文补录601.lean#L1249) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 21 条 · 依法行权事项核对](条文补录5501.lean#L68) · [第 22 条 · 阶段义务](条文补录501.lean#L639) · [第 23 条 · 逐项权限核对](条文补录4301.lean#L284) · [第 24 条 · 逐项权限核对](条文补录4301.lean#L300) · [第 25 条 · 制度建设动作核对](条文补录7201.lean#L161) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 28 条 · 义务](行为规范002.lean#L457) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 30 条 · 逐项履行核对](条文补录4301.lean#L316) · [第 31 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 32 条 · 义务](行为规范002.lean#L461) · [第 33 条 · 义务](行为规范002.lean#L465) · [第 34 条 · 义务](行为规范002.lean#L469) · [第 35 条 · 义务](行为规范002.lean#L473) · [第 36 条 · 义务](行为规范002.lean#L477) · [第 37 条 · 义务](行为规范002.lean#L481) · [第 38 条 · 义务](行为规范002.lean#L485) · [第 39 条 · 法律法规转致](条文补录1001.lean#L754) · [第 40 条 · 罚款区间](条文补录002.lean#L608) · [第 41 条 · 罚款区间](条文补录002.lean#L621) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 44 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 45 条 · 何时开始施行](条文补录14202.lean#L647) |
| [南京市消防条例](原文/南京市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 6 条 · 并列三项任务](条文补录1101.lean#L663) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 8 条 · 首项核对办理要求](条文补录17501.lean#L75) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L332) · [第 12 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L369) · [第 13 条 · 明示公职主体的承办范围](条文补录23601.lean#L32) · [14](南京市消防条例.lean#L65) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 17 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 18 条 · 规定要求核对](条文补录1401.lean#L494) · [第 19 条 · 并列两项任务](条文补录1101.lean#L676) · [第 20 条 · 普遍禁止](条文补录701.lean#L261) · [第 21 条 · 并列三项任务](条文补录1101.lean#L689) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L502) · [第 23 条 · 义务](行为规范002.lean#L492) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 25 条 · 阶段义务](条文补录501.lean#L652) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 27 条 · 分句条件义务](条文补录601.lean#L1262) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L779) · [第 29 条 · 条件义务](条文补录401.lean#L1627) · [第 30 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 31 条 · 规定要求核对](条文补录1401.lean#L507) · [第 32 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L1275) · [第 34 条 · 会同办理](条文补录1201.lean#L962) · [第 35 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 36 条 · 规定要求核对](条文补录1401.lean#L520) · [37](南京市消防条例.lean#L11) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 39 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 41 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L335) · [第 42 条 · 清单义务适用](条文补录2001.lean#L167) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 44 条 · 周期办理](条文补录1201.lean#L975) · [第 45 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 49 条 · 村居委员会职责](条文补录701.lean#L274) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 51 条 · 列举情形之一](条文补录301.lean#L1815) · [第 52 条 · 擅自行为限制](条文补录1301.lean#L507) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 55 条 · 义务](行为规范002.lean#L496) · [第 56 条 · 并列义务](条文补录401.lean#L1640) · [第 57 条 · 阶段义务](条文补录501.lean#L665) · [第 58 条 · 并列三项任务](条文补录1101.lean#L702) · [第 59 条 · 明示选择分句的行使与保留](条文补录30201.lean#L78) · [第 60 条 · 义务](行为规范002.lean#L500) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 62 条 · 日数余量](条文补录002.lean#L634) · [第 63 条 · 期限余量](数值规则.lean#L688) · [第 64 条 · 义务](行为规范002.lean#L504) · [第 65 条 · 义务](行为规范002.lean#L508) · [第 66 条 · 条件义务](条文补录401.lean#L1653) · [第 67 条 · 并列四项任务](条文补录1101.lean#L715) · [第 68 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 69 条 · 法律法规转致](条文补录1001.lean#L780) · [第 70 条 · 罚款区间](条文补录002.lean#L649) · [第 71 条 · 罚款区间](条文补录002.lean#L666) · [第 72 条 · 罚款区间](条文补录002.lean#L679) · [第 73 条 · 罚款区间](条文补录002.lean#L692) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L793) · [75](南京市消防条例.lean#L36) · [第 76 条 · 何时开始施行](条文补录002.lean#L705) |
| [南京市渔业资源保护条例](原文/南京市渔业资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1) | 37 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L1835) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L792) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L116) · [第 6 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [7](南京市渔业资源保护条例.lean#L55) · [第 8 条 · 义务](行为规范002.lean#L515) · [第 9 条 · 条件禁止](条文补录401.lean#L1666) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L248) · [第 11 条 · 条件禁止](条文补录401.lean#L1679) · [第 12 条 · 义务](行为规范002.lean#L519) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L317) · [第 14 条 · 义务](行为规范002.lean#L523) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 16 条 · 义务](行为规范002.lean#L527) · [第 17 条 · 条件禁止](条文补录401.lean#L1692) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 19 条 · 公告发布主体](条文补录2201.lean#L376) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 21 条 · 条件义务](条文补录401.lean#L1705) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 23 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [24](南京市渔业资源保护条例.lean#L11) · [25](南京市渔业资源保护条例.lean#L27) · [第 26 条 · 分句条件义务](条文补录601.lean#L1288) · [第 27 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [第 28 条 · 禁止行为](条文补录002.lean#L718) · [第 29 条 · 分项义务](条文补录301.lean#L1851) · [第 30 条 · 直接负责事项](条文补录801.lean#L491) · [第 31 条 · 义务](行为规范002.lean#L531) · [第 32 条 · 分句条件义务](条文补录601.lean#L1301) · [第 33 条 · 向特定机关报告或申请](条文补录29201.lean#L26) · [第 34 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 35 条 · 罚款区间](数值规则.lean#L702) · [第 36 条 · 倍数罚款](条文补录101.lean#L805) · [第 37 条 · 何时开始施行](条文补录27401.lean#L14) |
| [南京市湿地保护条例](原文/南京市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6) | 47 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [2](南京市湿地保护条例.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 分项义务](条文补录301.lean#L1873) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 8 条 · 并列四项任务](条文补录1101.lean#L728) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L131) · [第 10 条 · 义务](行为规范002.lean#L538) · [第 11 条 · 分项义务](条文补录301.lean#L1896) · [第 12 条 · 义务与禁止](条文补录601.lean#L1314) · [第 13 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 14 条 · 义务](行为规范002.lean#L542) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L911) · [第 18 条 · 普遍禁止](条文补录701.lean#L287) · [19](南京市湿地保护条例.lean#L31) · [第 20 条 · 工作日数余量](条文补录002.lean#L737) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 22 条 · 数量上限](条文补录101.lean#L820) · [第 23 条 · 义务](行为规范002.lean#L546) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L376) · [第 27 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 31 条 · 并列四项任务](条文补录1101.lean#L741) · [第 32 条 · 并列义务](条文补录401.lean#L1718) · [第 33 条 · 鼓励事项](条文补录1501.lean#L516) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 37 条 · 禁止行为明示修饰语核对](条文补录15004.lean#L12) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 39 条 · 并列义务](条文补录401.lean#L1731) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 41 条 · 义务](行为规范002.lean#L550) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 43 条 · 法律法规转致](条文补录1001.lean#L806) · [第 44 条 · 罚款区间](数值规则.lean#L715) · [第 45 条 · 依法履行事项核对](条文补录5501.lean#L82) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 47 条 · 何时开始施行](条文补录002.lean#L751) |
| [南京市燃气管理条例](原文/南京市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 并列原则核对](条文补录1401.lean#L533) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 5 条 · 会同办理](条文补录1201.lean#L1001) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L818) · [第 7 条 · 义务](行为规范002.lean#L557) · [第 8 条 · 义务](行为规范002.lean#L561) · [第 9 条 · 阶段义务](条文补录501.lean#L678) · [第 10 条 · 并列行为核对](条文补录2301.lean#L404) · [第 11 条 · 并列义务](条文补录401.lean#L1744) · [第 12 条 · 阶段义务](条文补录501.lean#L691) · [第 13 条 · 提前量](条文补录101.lean#L833) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L68) · [第 15 条 · 数量上限](条文补录101.lean#L845) · [第 16 条 · 分项义务](条文补录301.lean#L1916) · [第 17 条 · 分项义务](条文补录301.lean#L1935) · [第 18 条 · 任一情形](条文补录002.lean#L764) · [第 19 条 · 条件义务](条文补录401.lean#L1757) · [第 20 条 · 可选申请及提议](条文补录3101.lean#L390) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L831) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 23 条 · 分项义务](条文补录301.lean#L1961) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L1340) · [第 26 条 · 分项义务](条文补录301.lean#L1982) · [第 27 条 · 加强工作](条文补录1701.lean#L467) · [28](南京市燃气管理条例.lean#L11) · [29](南京市燃气管理条例.lean#L27) · [第 30 条 · 期限余量](数值规则.lean#L728) · [第 31 条 · 工作日数余量](条文补录002.lean#L781) · [第 32 条 · 并列义务](条文补录401.lean#L1770) · [第 33 条 · 义务](行为规范002.lean#L565) · [第 34 条 · 条件下的义务与禁止](条文补录601.lean#L1353) · [第 35 条 · 义务](行为规范002.lean#L569) · [第 36 条 · 禁止](行为规范002.lean#L573) · [第 37 条 · 义务](行为规范002.lean#L577) · [第 38 条 · 同句分段核对义务与义务](条文补录14812.lean#L30) · [第 39 条 · 条件义务](条文补录401.lean#L1783) · [第 40 条 · 直接负责事项](条文补录801.lean#L521) · [第 41 条 · 分项义务](条文补录301.lean#L2005) · [第 42 条 · 直接负责事项](条文补录801.lean#L536) · [第 43 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L442) · [第 45 条 · 法律法规转致](条文补录1001.lean#L832) · [第 46 条 · 罚款区间](条文补录002.lean#L796) · [第 47 条 · 罚款上限](条文补录101.lean#L864) · [第 48 条 · 罚款区间](条文补录002.lean#L815) · [第 49 条 · 罚款区间](条文补录002.lean#L832) · [第 50 条 · 罚款区间](条文补录002.lean#L845) · [第 51 条 · 罚款区间](条文补录002.lean#L858) · [第 52 条 · 何时开始施行](条文补录002.lean#L871) |
| [南京市献血条例](原文/南京市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7) | 40 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [2](南京市献血条例.lean#L61) · [第 3 条 · 鼓励事项](条文补录1501.lean#L530) · [4](南京市献血条例.lean#L11) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 7 条 · 鼓励事项](条文补录1501.lean#L544) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L117) · [第 9 条 · 义务](行为规范002.lean#L584) · [第 10 条 · 直接负责事项](条文补录801.lean#L551) · [第 11 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 12 条 · 义务](行为规范002.lean#L588) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 14 条 · 义务](行为规范002.lean#L592) · [第 15 条 · 并列两项任务](条文补录1101.lean#L754) · [第 16 条 · 分项义务](条文补录302.lean#L14) · [17](南京市献血条例.lean#L71) · [18](南京市献血条例.lean#L27) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L559) · [20](南京市献血条例.lean#L81) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L965) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L368) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L857) · [第 24 条 · 阶段义务](条文补录501.lean#L704) · [第 25 条 · 义务](行为规范002.lean#L596) · [第 26 条 · 并列原则核对](条文补录1401.lean#L546) · [27](南京市献血条例.lean#L94) · [28](南京市献血条例.lean#L110) · [29](南京市献血条例.lean#L121) · [第 30 条 · 前件合读与选择办理](条文补录15301.lean#L983) · [31](南京市献血条例.lean#L131) · [第 32 条 · 条件许可行为](条文补录901.lean#L584) · [第 33 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 34 条 · 治安管理处罚转引记录](条文补录19101.lean#L10) · [第 35 条 · 罚款区间](数值规则.lean#L745) · [第 36 条 · 追责前提及认定核对](条文补录13701.lean#L173) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L845) · [38](南京市献血条例.lean#L149) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 40 条 · 何时开始施行](条文补录14202.lean#L661) |
| [南京市玄武湖景区保护条例](原文/南京市玄武湖景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [2](南京市玄武湖景区保护条例.lean#L53) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 5 条 · 职责分工事项](条文补录801.lean#L566) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L146) · [第 7 条 · 义务](行为规范002.lean#L603) · [第 8 条 · 办理依据核对](条文补录3801.lean#L194) · [第 9 条 · 条件义务](条文补录401.lean#L1796) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 12 条 · 并列行为核对](条文补录2301.lean#L418) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 16 条 · 义务](行为规范002.lean#L607) · [第 17 条 · 义务](行为规范002.lean#L611) · [第 18 条 · 义务](行为规范002.lean#L615) · [第 19 条 · 禁止事项正反记录核对](条文补录9701.lean#L572) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 21 条 · 义务](行为规范002.lean#L619) · [22](南京市玄武湖景区保护条例.lean#L11) · [第 23 条 · 规定要求核对](条文补录1401.lean#L559) · [第 24 条 · 禁止行为](条文补录002.lean#L884) · [第 25 条 · 分项义务](条文补录302.lean#L34) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 27 条 · 分项义务](条文补录302.lean#L56) · [第 28 条 · 义务](行为规范002.lean#L623) · [第 29 条 · 期限余量](数值规则.lean#L758) · [第 30 条 · 及时办理](条文补录1201.lean#L1014) · [31](南京市玄武湖景区保护条例.lean#L27) · [第 32 条 · 义务](行为规范002.lean#L627) · [33](南京市玄武湖景区保护条例.lean#L64) · [第 34 条 · 规划方案核对](条文补录1401.lean#L572) · [第 35 条 · 规定要求核对](条文补录1401.lean#L585) · [第 36 条 · 任一情形](条文补录002.lean#L904) · [第 37 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 38 条 · 司法机关追究分支](条文补录1001.lean#L858) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 40 条 · 何时开始施行](条文补录14202.lean#L675) |
| [南京市生活垃圾管理条例](原文/南京市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录302.lean#L78) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L581) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L455) · [第 8 条 · 主体权利行使](条文补录901.lean#L597) · [第 9 条 · 支持事项](条文补录1501.lean#L558) · [第 10 条 · 制定文件](条文补录1601.lean#L883) · [第 11 条 · 义务](行为规范002.lean#L634) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 13 条 · 义务](行为规范002.lean#L638) · [第 14 条 · 分句条件义务](条文补录601.lean#L1366) · [第 15 条 · 并列行为核对](条文补录2301.lean#L432) · [第 16 条 · 普遍禁止](条文补录701.lean#L300) · [第 17 条 · 并列三项任务](条文补录1101.lean#L767) · [第 18 条 · 规定要求核对](条文补录1401.lean#L598) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L1027) · [20](南京市生活垃圾管理条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 23 条 · 义务](行为规范002.lean#L642) · [第 24 条 · 义务](行为规范002.lean#L646) · [第 25 条 · 规定要求核对](条文补录1401.lean#L611) · [第 26 条 · 制定文件](条文补录1601.lean#L896) · [第 27 条 · 主体许可行为](条文补录901.lean#L610) · [第 28 条 · 前件合读与禁止行为](条文补录15301.lean#L1019) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 30 条 · 条件义务](条文补录401.lean#L1809) · [第 31 条 · 并列两项任务](条文补录1101.lean#L780) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 33 条 · 明确事项核对](条文补录3001.lean#L51) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 35 条 · 条件义务](条文补录401.lean#L1822) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 37 条 · 数量上限](条文补录101.lean#L878) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 39 条 · 并列义务](条文补录402.lean#L15) · [40](南京市生活垃圾管理条例.lean#L29) · [第 41 条 · 周期办理](条文补录1201.lean#L1040) · [第 42 条 · 报告报送要求](条文补录2401.lean#L206) · [第 43 条 · 义务](行为规范002.lean#L650) · [第 44 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L266) · [第 46 条 · 法律法规转致](条文补录1001.lean#L884) · [第 47 条 · 罚款区间](条文补录002.lean#L923) · [第 48 条 · 罚款区间](条文补录002.lean#L938) · [第 49 条 · 罚款区间](数值规则.lean#L777) · [第 50 条 · 任一情形](条文补录002.lean#L954) · [第 51 条 · 罚款区间](条文补录002.lean#L969) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 54 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L30) · [第 55 条 · 何时开始施行](条文补录14202.lean#L689) |
| [南京市电梯安全条例](原文/南京市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域和事项](条文补录302.lean#L95) · [第 3 条 · 原则适用核对](条文补录3801.lean#L208) · [第 4 条 · 加强工作](条文补录1701.lean#L480) · [第 5 条 · 直接负责事项](条文补录801.lean#L596) · [第 6 条 · 义务](行为规范002.lean#L657) · [第 7 条 · 义务](行为规范002.lean#L661) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 9 条 · 前件与履行记录](条文补录10701.lean#L284) · [第 10 条 · 义务](行为规范002.lean#L665) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 15 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 16 条 · 立即办理](条文补录1201.lean#L1053) · [17](南京市电梯安全条例.lean#L11) · [第 18 条 · 在字限定与同案行为核对](条文补录8101.lean#L116) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 20 条 · 日数余量](条文补录002.lean#L982) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 22 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 23 条 · 及时办理](条文补录1201.lean#L1066) · [第 24 条 · 条件义务](条文补录402.lean#L28) · [第 25 条 · 义务](行为规范002.lean#L669) · [第 26 条 · 事后履责分支核对](条文补录3701.lean#L250) · [第 27 条 · 日数余量](条文补录002.lean#L996) · [第 28 条 · 任一情形](条文补录002.lean#L1010) · [第 29 条 · 日数余量](条文补录002.lean#L1027) · [第 30 条 · 义务](行为规范002.lean#L673) · [第 31 条 · 条件许可行为](条文补录901.lean#L623) · [第 32 条 · 分项禁止](条文补录302.lean#L112) · [第 33 条 · 日数余量](条文补录002.lean#L1040) · [第 34 条 · 日数余量](条文补录002.lean#L1056) · [第 35 条 · 数量下限](条文补录101.lean#L898) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 39 条 · 工作日数余量](条文补录002.lean#L1070) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 41 条 · 工作日数余量](条文补录002.lean#L1084) · [第 42 条 · 列举情形之一](条文补录302.lean#L139) · [第 43 条 · 期限余量](数值规则.lean#L790) · [第 44 条 · 直接负责事项](条文补录801.lean#L611) · [45](南京市电梯安全条例.lean#L29) · [第 46 条 · 义务](行为规范002.lean#L677) · [第 47 条 · 义务](行为规范002.lean#L681) · [第 48 条 · 义务](行为规范002.lean#L685) · [第 49 条 · 组织实施主体](条文补录2201.lean#L389) · [第 50 条 · 明示途径核对](条文补录14201.lean#L12) · [第 51 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 52 条 · 义务](行为规范002.lean#L689) · [第 53 条 · 义务](行为规范002.lean#L693) · [第 54 条 · 立即办理](条文补录1201.lean#L1079) · [第 55 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 56 条 · 鼓励事项](条文补录1501.lean#L572) · [第 57 条 · 责任转致核对](条文补录3301.lean#L96) · [第 58 条 · 罚款区间](条文补录002.lean#L1098) · [第 59 条 · 罚款区间](条文补录002.lean#L1111) · [第 60 条 · 罚款区间](条文补录002.lean#L1129) · [第 61 条 · 罚款区间](条文补录002.lean#L1142) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 63 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 64 条 · 何时开始施行](条文补录14202.lean#L703) |
| [南京市知识产权促进和保护条例](原文/南京市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录302.lean#L159) · [第 3 条 · 并列原则核对](条文补录1401.lean#L624) · [第 4 条 · 加强工作](条文补录1701.lean#L493) · [第 5 条 · 义务](行为规范002.lean#L700) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L302) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 8 条 · 义务](行为规范002.lean#L704) · [第 9 条 · 主体许可行为](条文补录901.lean#L636) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 11 条 · 并列两项任务](条文补录1101.lean#L793) · [第 12 条 · 义务](行为规范002.lean#L708) · [第 13 条 · 义务](行为规范002.lean#L712) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 15 条 · 并列两项任务](条文补录1101.lean#L806) · [第 16 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 18 条 · 义务](行为规范002.lean#L716) · [第 19 条 · 数量下限](条文补录101.lean#L919) · [第 20 条 · 并列三项任务](条文补录1101.lean#L819) · [第 21 条 · 鼓励事项](条文补录1501.lean#L586) · [第 22 条 · 会同办理](条文补录1201.lean#L1092) · [第 23 条 · 并列两项任务](条文补录1101.lean#L832) · [24](南京市知识产权促进和保护条例.lean#L11) · [第 25 条 · 并列三项任务](条文补录1101.lean#L845) · [第 26 条 · 义务](行为规范002.lean#L720) · [第 27 条 · 并列五项任务](条文补录1101.lean#L858) · [第 28 条 · 并列三项任务](条文补录1101.lean#L871) · [第 29 条 · 并列义务](条文补录402.lean#L41) · [30](南京市知识产权促进和保护条例.lean#L27) · [第 31 条 · 条件许可行为](条文补录901.lean#L649) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 33 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L373) · [第 34 条 · 工作措施与目标分列核对](条文补录15003.lean#L12) · [第 35 条 · 义务](行为规范002.lean#L724) · [第 36 条 · 义务](行为规范002.lean#L728) · [第 37 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 38 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 39 条 · 义务](行为规范002.lean#L732) · [第 40 条 · 会同办理](条文补录1201.lean#L1105) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 42 条 · 支持事项](条文补录1501.lean#L600) · [第 43 条 · 加强工作](条文补录1701.lean#L506) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L614) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 46 条 · 单项政策用词核对](条文补录6401.lean#L143) · [第 47 条 · 并列三项任务](条文补录1101.lean#L884) · [第 48 条 · 义务](行为规范002.lean#L736) · [第 49 条 · 禁止行为](条文补录002.lean#L1159) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [52](南京市知识产权促进和保护条例.lean#L53) · [第 53 条 · 法律法规转致](条文补录1001.lean#L910) · [第 54 条 · 何时开始施行](条文补录002.lean#L1177) |
| [南京市社会信用条例](原文/南京市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424) | 76 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L192) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 3 条 · 地域及另有规定](条文补录302.lean#L175) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 5 条 · 义务](行为规范002.lean#L743) · [第 6 条 · 直接负责事项](条文补录801.lean#L626) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 9 条 · 义务](行为规范002.lean#L747) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L909) · [第 12 条 · 义务](行为规范002.lean#L751) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L922) · [第 14 条 · 并列两项任务](条文补录1101.lean#L897) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 16 条 · 并列义务](条文补录402.lean#L54) · [第 17 条 · 义务](行为规范002.lean#L755) · [第 18 条 · 并列三项任务](条文补录1101.lean#L910) · [第 19 条 · 加强工作](条文补录1701.lean#L519) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 21 条 · 列明范围的单向归入](条文补录19401.lean#L100) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L264) · [26](南京市社会信用条例.lean#L11) · [第 27 条 · 条件义务](条文补录402.lean#L67) · [第 28 条 · 鼓励事项](条文补录1501.lean#L628) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 30 条 · 并列义务](条文补录402.lean#L80) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 33 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 34 条 · 条件义务](条文补录402.lean#L93) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 36 条 · 鼓励事项](条文补录1501.lean#L642) · [第 37 条 · 义务和义务分句分别核对](条文补录10301.lean#L124) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 40 条 · 列举情形之一](条文补录302.lean#L194) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 43 条 · 事项发生阶段核对](条文补录7001.lean#L131) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L471) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1379) · [第 46 条 · 义务限定核对·行为方式](条文补录10001.lean#L54) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 48 条 · 鼓励事项](条文补录1501.lean#L656) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 50 条 · 义务](行为规范002.lean#L759) · [第 51 条 · 义务](行为规范002.lean#L763) · [第 52 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L488) · [第 53 条 · 分项禁止](条文补录302.lean#L216) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L1392) · [第 55 条 · 义务](行为规范002.lean#L767) · [第 56 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 57 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 58 条 · 工作日数余量](条文补录002.lean#L1190) · [第 59 条 · 工作日数余量](条文补录002.lean#L1205) · [第 60 条 · 可选事项正反记录核对](条文补录9701.lean#L632) · [第 61 条 · 工作日数余量](条文补录002.lean#L1218) · [第 62 条 · 条件许可行为](条文补录901.lean#L662) · [第 63 条 · 并列四项任务](条文补录1101.lean#L923) · [第 64 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [65](南京市社会信用条例.lean#L29) · [第 66 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 67 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 68 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 69 条 · 会同办理](条文补录1201.lean#L1118) · [第 70 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 71 条 · 法律法规转致](条文补录1001.lean#L923) · [第 72 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 73 条 · 罚款区间](数值规则.lean#L804) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 75 条 · 可选组织及规划](条文补录3101.lean#L404) · [第 76 条 · 何时开始施行](条文补录14202.lean#L717) |
| [南京市社会治理促进条例](原文/南京市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域和事项](条文补录302.lean#L235) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [4](南京市社会治理促进条例.lean#L57) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 6 条 · 直接负责事项](条文补录801.lean#L641) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L310) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L1131) · [9](南京市社会治理促进条例.lean#L67) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 12 条 · 两项禁止](条文补录601.lean#L1405) · [第 13 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L101) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 17 条 · 义务](行为规范001.lean#L130) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 21 条 · 条件义务](条文补录402.lean#L106) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L670) · [第 23 条 · 适用语境与选择办理](条文补录14601.lean#L11) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L935) · [25](南京市社会治理促进条例.lean#L77) · [第 26 条 · 义务](行为规范001.lean#L134) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 28 条 · 义务](行为规范001.lean#L138) · [第 29 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [30](南京市社会治理促进条例.lean#L87) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 36 条 · 制定编制主体](条文补录2201.lean#L402) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [39](南京市社会治理促进条例.lean#L97) · [第 40 条 · 鼓励事项](条文补录1501.lean#L684) · [第 41 条 · 义务](行为规范001.lean#L142) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L698) · [第 43 条 · 禁止](行为规范001.lean#L146) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L525) · [第 45 条 · 分项义务](条文补录302.lean#L251) · [46](南京市社会治理促进条例.lean#L11) · [第 47 条 · 义务](行为规范001.lean#L150) · [第 48 条 · 纳入或列入事项](条文补录1601.lean#L948) · [第 49 条 · 村居委员会职责](条文补录701.lean#L313) · [第 50 条 · 两类引用要求核对](条文补录5201.lean#L207) · [51](南京市社会治理促进条例.lean#L28) · [第 52 条 · 及时办理](条文补录1201.lean#L1144) · [第 53 条 · 加强工作](条文补录1701.lean#L532) · [第 54 条 · 适用语境与履行义务](条文补录13801.lean#L402) · [第 55 条 · 义务](行为规范001.lean#L154) · [第 56 条 · 村居委员会职责](条文补录701.lean#L326) · [第 57 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L544) · [第 58 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [第 59 条 · 适用语境与履行义务](条文补录13801.lean#L419) · [第 60 条 · 条件禁止](条文补录402.lean#L119) · [第 61 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 62 条 · 分句条件义务](条文补录601.lean#L1418) · [第 63 条 · 及时办理](条文补录1201.lean#L1157) · [第 64 条 · 普遍禁止](条文补录701.lean#L339) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 66 条 · 何时开始施行](条文补录14202.lean#L731) |
| [南京市科学技术协会条例](原文/南京市科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [5](南京市科学技术协会条例.lean#L53) · [6](南京市科学技术协会条例.lean#L63) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 8 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [9](南京市科学技术协会条例.lean#L11) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 11 条 · 义务](行为规范001.lean#L161) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L476) · [14](南京市科学技术协会条例.lean#L27) · [第 15 条 · 列举行为择一核对](条文补录4201.lean#L221) · [第 16 条 · 何时开始施行](条文补录14202.lean#L745) |
| [南京市科学技术普及条例](原文/南京市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 3 条 · 地域和事项](条文补录302.lean#L273) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L75) · [第 5 条 · 禁止](行为规范001.lean#L168) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L961) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 8 条 · 协助办理义务核对](条文补录4401.lean#L44) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L325) · [第 10 条 · 义务](行为规范001.lean#L172) · [第 11 条 · 义务](行为规范001.lean#L176) · [第 12 条 · 义务](行为规范001.lean#L180) · [第 13 条 · 义务](行为规范001.lean#L184) · [第 14 条 · 并列两项任务](条文补录1101.lean#L936) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 16 条 · 鼓励事项](条文补录1501.lean#L712) · [17](南京市科学技术普及条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L188) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 20 条 · 义务](行为规范001.lean#L192) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 22 条 · 义务](行为规范001.lean#L196) · [第 23 条 · 并列两项任务](条文补录1101.lean#L949) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L519) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 26 条 · 并列义务](条文补录402.lean#L132) · [第 27 条 · 普遍禁止](条文补录701.lean#L352) · [第 28 条 · 数量下限](条文补录101.lean#L933) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 30 条 · 义务](行为规范001.lean#L200) · [第 31 条 · 义务](行为规范001.lean#L204) · [第 32 条 · 并列义务](条文补录402.lean#L145) · [33](南京市科学技术普及条例.lean#L37) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L974) · [第 35 条 · 鼓励事项](条文补录1501.lean#L726) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 37 条 · 条件义务](条文补录402.lean#L158) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 43 条 · 逐年活动指定周核对](条文补录11301.lean#L26) · [第 44 条 · 何时开始施行](条文补录14202.lean#L759) |
| [南京市科学技术进步条例](原文/南京市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07) | 74 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录302.lean#L289) · [第 3 条 · 制度建设动作核对](条文补录7201.lean#L191) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 5 条 · 义务](行为规范002.lean#L774) · [第 6 条 · 加强工作](条文补录1701.lean#L545) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [8](南京市科学技术进步条例.lean#L11) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 10 条 · 免费办理](条文补录1201.lean#L1170) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L237) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1049) · [14](南京市科学技术进步条例.lean#L58) · [第 15 条 · 并列四项任务](条文补录1101.lean#L962) · [第 16 条 · 条件许可行为](条文补录901.lean#L675) · [第 17 条 · 触发事实下的可选路径记录](条文补录12301.lean#L64) · [第 18 条 · 比例下限](条文补录101.lean#L944) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 20 条 · 并列两项任务](条文补录1101.lean#L975) · [第 21 条 · 鼓励事项](条文补录1501.lean#L740) · [22](南京市科学技术进步条例.lean#L68) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [第 24 条 · 并列三项任务](条文补录1101.lean#L988) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 26 条 · 并列四项任务](条文补录1101.lean#L1001) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 28 条 · 义务](行为规范002.lean#L778) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 30 条 · 支持事项](条文补录1501.lean#L754) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 34 条 · 义务](行为规范002.lean#L782) · [第 35 条 · 鼓励事项](条文补录1501.lean#L768) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L987) · [第 37 条 · 并列四项任务](条文补录1101.lean#L1014) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 39 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 40 条 · 义务](行为规范002.lean#L786) · [41](南京市科学技术进步条例.lean#L78) · [第 42 条 · 义务](行为规范002.lean#L790) · [第 43 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [44](南京市科学技术进步条例.lean#L32) · [第 45 条 · 义务](行为规范002.lean#L794) · [第 46 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 48 条 · 鼓励事项](条文补录1501.lean#L782) · [第 49 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 50 条 · 义务](行为规范002.lean#L798) · [第 51 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 52 条 · 义务](行为规范002.lean#L802) · [第 53 条 · 义务](行为规范002.lean#L806) · [第 54 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 57 条 · 义务](行为规范002.lean#L810) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 59 条 · 制度建设动作核对](条文补录7201.lean#L206) · [第 60 条 · 义务](行为规范002.lean#L814) · [第 61 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 62 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 63 条 · 会同办理](条文补录1201.lean#L1183) · [第 64 条 · 建立与健全事项](条文补录1601.lean#L1000) · [第 65 条 · 行动优先性核对](条文补录2501.lean#L468) · [第 66 条 · 标准规范核对](条文补录1401.lean#L637) · [第 67 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 68 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 69 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 70 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 74 条 · 何时开始施行](条文补录002.lean#L1231) |
| [南京市管线管理条例](原文/南京市管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地域和事项](条文补录302.lean#L305) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 4 条 · 义务](行为规范002.lean#L821) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L162) · [第 8 条 · 禁止](行为规范002.lean#L825) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L129) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1431) · [11](南京市管线管理条例.lean#L64) · [第 12 条 · 结合因素核对](条文补录3801.lean#L222) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 14 条 · 分句条件义务](条文补录601.lean#L1444) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 16 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 17 条 · 阶段义务](条文补录501.lean#L717) · [第 18 条 · 条件义务](条文补录402.lean#L171) · [第 19 条 · 分项义务](条文补录302.lean#L321) · [第 20 条 · 阶段义务](条文补录501.lean#L730) · [第 21 条 · 阶段义务](条文补录501.lean#L743) · [第 22 条 · 条件禁止](条文补录402.lean#L184) · [第 23 条 · 主体许可行为](条文补录901.lean#L688) · [第 24 条 · 分项义务](条文补录302.lean#L341) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 26 条 · 分项义务](条文补录302.lean#L363) · [第 27 条 · 分项义务](条文补录302.lean#L385) · [第 28 条 · 分句条件义务](条文补录601.lean#L1457) · [29](南京市管线管理条例.lean#L11) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 31 条 · 义务](行为规范002.lean#L829) · [第 32 条 · 期限余量](数值规则.lean#L817) · [第 33 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 34 条 · 条件与行为同案核对](条文补录8201.lean#L56) · [第 35 条 · 义务](行为规范002.lean#L833) · [第 36 条 · 义务](行为规范002.lean#L837) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 38 条 · 义务](行为规范002.lean#L841) · [第 39 条 · 规定要求核对](条文补录1401.lean#L650) · [第 40 条 · 工作日数余量](条文补录002.lean#L1244) · [第 41 条 · 报告报送要求](条文补录2401.lean#L219) · [第 42 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L532) · [44](南京市管线管理条例.lean#L30) · [第 45 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 46 条 · 分项义务](条文补录302.lean#L406) · [第 47 条 · 并列义务](条文补录402.lean#L197) · [第 48 条 · 前件合读与选择办理](条文补录15301.lean#L1163) · [第 49 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 50 条 · 禁止行为](条文补录002.lean#L1258) · [第 51 条 · 罚款区间](条文补录002.lean#L1276) · [第 52 条 · 罚款区间](条文补录002.lean#L1289) · [第 53 条 · 罚款区间](条文补录002.lean#L1302) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 55 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 56 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 57 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L79) · [第 58 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 59 条 · 独立分句的排除适用与事项核对](条文补录16801.lean#L67) · [第 60 条 · 何时开始施行](条文补录14202.lean#L773) |
| [南京市红色文化资源保护利用条例](原文/南京市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域和事项](条文补录302.lean#L428) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 5 条 · 加强工作](条文补录1701.lean#L558) · [第 6 条 · 直接负责事项](条文补录801.lean#L671) · [第 7 条 · 工作措施与目标分列核对](条文补录15003.lean#L31) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L161) · [第 10 条 · 义务](行为规范002.lean#L848) · [第 11 条 · 鼓励事项](条文补录1501.lean#L796) · [第 12 条 · 义务](行为规范002.lean#L852) · [13](南京市红色文化资源保护利用条例.lean#L11) · [第 14 条 · 义务](行为规范002.lean#L856) · [第 15 条 · 义务](行为规范002.lean#L860) · [第 16 条 · 登记备案要求](条文补录2401.lean#L232) · [第 17 条 · 组织实施主体](条文补录2201.lean#L415) · [第 18 条 · 并列行为核对](条文补录2301.lean#L446) · [第 19 条 · 分项义务](条文补录302.lean#L444) · [第 20 条 · 条件许可行为](条文补录901.lean#L701) · [第 21 条 · 条件义务](条文补录402.lean#L210) · [第 22 条 · 禁止行为](条文补录002.lean#L1315) · [第 23 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 24 条 · 义务](行为规范002.lean#L864) · [第 25 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 26 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 27 条 · 受保护事项及适用前提](条文补录23201.lean#L29) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 29 条 · 义务](行为规范002.lean#L868) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L810) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L824) · [第 33 条 · 义务](行为规范002.lean#L872) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L838) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L1013) · [第 37 条 · 义务](行为规范002.lean#L876) · [第 38 条 · 会同办理](条文补录1201.lean#L1196) · [第 39 条 · 法律法规转致](条文补录1001.lean#L1066) · [第 40 条 · 罚款区间](数值规则.lean#L831) · [第 41 条 · 任一情形](条文补录002.lean#L1334) · [42](南京市红色文化资源保护利用条例.lean#L28) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 45 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 46 条 · 何时开始施行](条文补录14202.lean#L787) |
| [南京市老山景区保护条例](原文/南京市老山景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 4 条 · 并列原则核对](条文补录1401.lean#L663) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L176) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L142) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1470) · [第 11 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 12 条 · 规划方案核对](条文补录1401.lean#L676) · [第 13 条 · 组织实施主体](条文补录2201.lean#L428) · [第 14 条 · 及时办理](条文补录1201.lean#L1209) · [第 15 条 · 义务](行为规范002.lean#L883) · [第 16 条 · 义务](行为规范002.lean#L887) · [17](南京市老山景区保护条例.lean#L11) · [第 18 条 · 经指定机关办理的程序前提](条文补录29201.lean#L44) · [第 19 条 · 义务](行为规范002.lean#L891) · [第 20 条 · 义务](行为规范002.lean#L895) · [第 21 条 · 义务](行为规范002.lean#L899) · [第 22 条 · 禁止](行为规范002.lean#L903) · [第 23 条 · 禁止行为](条文补录002.lean#L1351) · [第 24 条 · 规划方案核对](条文补录1401.lean#L689) · [第 25 条 · 义务](行为规范002.lean#L907) · [第 26 条 · 义务](行为规范002.lean#L911) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L558) · [第 28 条 · 组织实施主体](条文补录2201.lean#L441) · [第 29 条 · 清单义务适用](条文补录2001.lean#L181) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 31 条 · 条件义务](条文补录402.lean#L223) · [32](南京市老山景区保护条例.lean#L28) · [第 33 条 · 分项义务](条文补录302.lean#L465) · [第 34 条 · 分项义务](条文补录302.lean#L485) · [第 35 条 · 义务](行为规范002.lean#L915) · [第 36 条 · 义务](行为规范002.lean#L919) · [第 37 条 · 任一情形](条文补录002.lean#L1375) · [第 38 条 · 任一情形](条文补录002.lean#L1394) · [第 39 条 · 罚款区间](数值规则.lean#L844) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 41 条 · 何时开始施行](条文补录002.lean#L1413) |
| [南京市航道管理条例](原文/南京市航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [2](南京市航道管理条例.lean#L70) · [第 3 条 · 直接负责事项](条文补录801.lean#L686) · [第 4 条 · 加强工作](条文补录1701.lean#L571) · [第 5 条 · 原则适用核对](条文补录3801.lean#L236) · [第 6 条 · 主体权利行使](条文补录901.lean#L714) · [第 7 条 · 条件义务](条文补录402.lean#L236) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L1483) · [9](南京市航道管理条例.lean#L11) · [第 10 条 · 决定审批主体](条文补录2201.lean#L454) · [第 11 条 · 行动优先性核对](条文补录2501.lean#L481) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1105) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 14 条 · 义务](行为规范002.lean#L926) · [第 15 条 · 条件义务](条文补录402.lean#L249) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1496) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L494) · [第 18 条 · 义务](行为规范002.lean#L930) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L689) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 21 条 · 分项义务](条文补录302.lean#L507) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 23 条 · 规划方案核对](条文补录1401.lean#L702) · [24](南京市航道管理条例.lean#L33) · [第 25 条 · 分项义务](条文补录302.lean#L526) · [第 26 条 · 条件禁止](条文补录402.lean#L262) · [第 27 条 · 数量上限](条文补录101.lean#L959) · [第 28 条 · 并列行动分别核对](条文补录6001.lean#L340) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L507) · [第 31 条 · 分句条件义务](条文补录601.lean#L1509) · [第 32 条 · 分项义务](条文补录302.lean#L544) · [第 33 条 · 分句条件义务](条文补录601.lean#L1522) · [第 34 条 · 标准规范核对](条文补录1401.lean#L715) · [第 35 条 · 规定要求核对](条文补录1401.lean#L728) · [第 36 条 · 条件义务](条文补录402.lean#L275) · [第 37 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1217) · [第 39 条 · 禁止行为](条文补录002.lean#L1426) · [第 40 条 · 义务](行为规范002.lean#L934) · [第 41 条 · 分项义务](条文补录302.lean#L563) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L1535) · [第 43 条 · 义务](行为规范002.lean#L938) · [第 44 条 · 罚款区间](条文补录002.lean#L1444) · [第 45 条 · 罚款区间](条文补录002.lean#L1457) · [第 46 条 · 罚款区间](条文补录002.lean#L1470) · [第 47 条 · 罚款区间](数值规则.lean#L859) · [第 48 条 · 罚款区间](条文补录002.lean#L1484) · [第 49 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L209) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 51 条 · 分项释义同一对象核对](条文补录9201.lean#L176) · [第 52 条 · 何时开始施行](条文补录14202.lean#L801) |
| [南京市轨道交通条例](原文/南京市轨道交通条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202504/t20250407_1191870.shtml) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L48) · [第 2 条 · 地域和事项](条文补录48101.lean#L76) · [第 3 条 · 多项原则分项复核](条文补录48101.lean#L103) · [第 4 条 · 加强工作](条文补录48101.lean#L129) · [第 5 条 · 主体许可行为](条文补录48101.lean#L153) · [第 6 条 · 与字限定与同案行为核对](条文补录48101.lean#L176) · [第 7 条 · 职责分工事项](条文补录48101.lean#L201) · [第 8 条 · 政策表述与事项](条文补录48101.lean#L228) · [第 9 条 · 行动优先性核对](条文补录48101.lean#L254) · [第 10 条 · 规划方案核对](条文补录48101.lean#L279) · [第 11 条 · 组织实施主体](条文补录48101.lean#L303) · [第 12 条 · 依明示要求办理](条文补录48101.lean#L327) · [第 13 条 · 决定审批主体](条文补录48101.lean#L364) · [第 14 条 · 正向行为及其限定核对](条文补录48101.lean#L388) · [第 15 条 · 可选行为记录](条文补录48101.lean#L415) · [第 16 条 · 分句条件义务](条文补录48101.lean#L447) · [第 17 条 · 工作日数余量](条文补录48101.lean#L472) · [第 18 条 · 规定要求核对](条文补录48101.lean#L500) · [第 19 条 · 提前量](条文补录48101.lean#L525) · [第 20 条 · 统筹协调职责核对](条文补录48101.lean#L563) · [第 21 条 · 阶段义务](条文补录48101.lean#L590) · [第 22 条 · 明示途径核对](条文补录48101.lean#L614) · [第 23 条 · 鼓励事项](条文补录48101.lean#L638) · [第 24 条 · 并列行为核对](条文补录48101.lean#L663) · [第 25 条 · 并列原则分项复核](条文补录48101.lean#L701) · [第 26 条 · 可选办理方式](条文补录48101.lean#L727) · [第 27 条 · 配套多阶段核对](条文补录48101.lean#L751) · [第 28 条 · 义务事项明示除外核对](条文补录48101.lean#L774) · [第 29 条 · 条件许可行为](条文补录48101.lean#L803) · [第 30 条 · 首项核对办理要求](条文补录48101.lean#L827) · [第 31 条 · 条件义务](条文补录48101.lean#L862) · [第 32 条 · 前件合读与禁止行为](条文补录48101.lean#L911) · [第 33 条 · 条件义务](条文补录48101.lean#L875) · [第 34 条 · 统筹职责核对](条文补录48101.lean#L941) · [第 35 条 · 分项义务](条文补录48101.lean#L967) · [第 36 条 · 制定文件](条文补录48101.lean#L1001) · [第 37 条 · 两项义务分句核对](条文补录48101.lean#L1038) · [第 38 条 · 行动与明示依据核对](条文补录48101.lean#L1067) · [第 39 条 · 明示依据与义务适用事项](条文补录48101.lean#L1088) · [第 40 条 · 并列公开核对](条文补录48101.lean#L1115) · [41](南京市轨道交通条例.lean#L15) · [第 42 条 · 直接负责事项](条文补录48101.lean#L1139) · [43](南京市轨道交通条例.lean#L31) · [第 44 条 · 按引导语核对前两项禁止事项](条文补录48101.lean#L1164) · [第 45 条 · 日数余量](条文补录48101.lean#L1193) · [第 46 条 · 纳入或列入事项](条文补录48101.lean#L1217) · [第 47 条 · 纳入或列入事项](条文补录48101.lean#L1230) · [第 48 条 · 制定文件](条文补录48101.lean#L1014) · [第 49 条 · 分项核对（整改分工）](条文补录48101.lean#L1249) · [第 50 条 · 分项核对（自行车例外）](条文补录48101.lean#L1276) · [第 51 条 · 分项核对（公安机关职责）](条文补录48101.lean#L1301) · [第 52 条 · 禁止行为](条文补录48101.lean#L1332) · [第 53 条 · 禁止行为](条文补录48101.lean#L1350) · [第 54 条 · 条件义务](条文补录48101.lean#L888) · [第 55 条 · 提前量](条文补录48101.lean#L537) · [第 56 条 · 依明示要求办理](条文补录48101.lean#L340) · [第 57 条 · 并列行为核对](条文补录48101.lean#L677) · [第 58 条 · 立即办理](条文补录48101.lean#L1385) · [第 59 条 · 适用语境与履行义务](条文补录48101.lean#L1408) · [第 60 条 · 法律法规转致](条文补录48101.lean#L1437) · [第 61 条 · 罚款区间](条文补录48101.lean#L1462) · [第 62 条 · 任一情形](条文补录48101.lean#L1503) · [63](南京市轨道交通条例.lean#L46) · [第 64 条 · 罚款区间](条文补录48101.lean#L1478) · [第 65 条 · 完整前件与行权分支](条文补录48101.lean#L1529) · [第 66 条 · 明示条件分句·处罚条件及认定核对](条文补录48101.lean#L1556) · [第 67 条 · 履职行为处分核对](条文补录48101.lean#L1585) · [第 68 条 · 条款中的公民权益与法定事项](条文补录48101.lean#L1605) · [第 69 条 · 何时开始施行](条文补录48101.lean#L1634) |
| [南京市道路交通安全条例](原文/南京市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L207) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 并列五项任务](条文补录1101.lean#L1118) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 6 条 · 直接负责事项](条文补录801.lean#L701) · [第 7 条 · 阶段义务](条文补录501.lean#L756) · [第 8 条 · 并列义务](条文补录402.lean#L288) · [第 9 条 · 义务](行为规范002.lean#L945) · [第 10 条 · 标准规范核对](条文补录1401.lean#L741) · [第 11 条 · 条件义务](条文补录402.lean#L301) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 13 条 · 加强工作](条文补录1701.lean#L584) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L571) · [第 15 条 · 义务](行为规范002.lean#L949) · [第 16 条 · 分项义务](条文补录302.lean#L584) · [第 17 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L66) · [第 18 条 · 阶段禁止](条文补录501.lean#L769) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L1235) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 23 条 · 鼓励事项](条文补录1501.lean#L852) · [第 24 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 26 条 · 转引依据与办理记录](条文补录14808.lean#L26) · [第 27 条 · 全部条件](条文补录002.lean#L1497) · [第 28 条 · 分句条件义务](条文补录601.lean#L1548) · [第 29 条 · 规定要求核对](条文补录1401.lean#L754) · [第 30 条 · 阶段义务](条文补录501.lean#L782) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 32 条 · 条件许可行为](条文补录901.lean#L727) · [33](南京市道路交通安全条例.lean#L11) · [第 34 条 · 数量下限](条文补录101.lean#L971) · [第 35 条 · 条件义务](条文补录402.lean#L314) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 37 条 · 前件合读与选择办理](条文补录15301.lean#L1253) · [第 38 条 · 并列行为核对](条文补录2301.lean#L460) · [第 39 条 · 分项义务](条文补录302.lean#L605) · [第 40 条 · 分项义务](条文补录302.lean#L632) · [第 41 条 · 条件下的义务与禁止](条文补录601.lean#L1561) · [42](南京市道路交通安全条例.lean#L35) · [第 43 条 · 分项义务](条文补录302.lean#L660) · [第 44 条 · 禁止行为](条文补录002.lean#L1512) · [第 45 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 46 条 · 义务](行为规范002.lean#L953) · [第 47 条 · 条件义务](条文补录402.lean#L327) · [第 48 条 · 任一情形](条文补录002.lean#L1530) · [第 49 条 · 义务与禁止](条文补录601.lean#L1574) · [第 50 条 · 明示主体的整句选择办理](条文补录14901.lean#L113) · [第 51 条 · 并列原则核对](条文补录1401.lean#L767) · [第 52 条 · 义务](行为规范002.lean#L957) · [第 53 条 · 两类引用要求核对](条文补录5201.lean#L267) · [第 54 条 · 义务](行为规范002.lean#L961) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 56 条 · 及时办理](条文补录1201.lean#L1222) · [第 57 条 · 义务](行为规范002.lean#L965) · [第 58 条 · 并列分句核对禁止与可选行为](条文补录16501.lean#L48) · [第 59 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L45) · [第 60 条 · 鼓励事项](条文补录1501.lean#L866) · [第 61 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 63 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 64 条 · 主体许可行为](条文补录901.lean#L740) · [第 65 条 · 前件合读与选择办理](条文补录15301.lean#L1271) · [第 66 条 · 列举情形之一](条文补录302.lean#L678) · [第 67 条 · 条件义务](条文补录402.lean#L340) · [第 68 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 70 条 · 罚款区间](条文补录002.lean#L1551) · [第 71 条 · 罚款区间](条文补录002.lean#L1564) · [第 72 条 · 罚款区间](数值规则.lean#L872) · [第 73 条 · 罚款区间](条文补录002.lean#L1578) · [第 74 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 75 条 · 条件许可行为](条文补录901.lean#L753) · [第 76 条 · 按参照援引核对办理](条文补录9401.lean#L183) · [第 77 条 · 何时开始施行](条文补录14202.lean#L815) |
| [南京市遗体和器官捐献条例](原文/南京市遗体和器官捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 地域和事项](条文补录302.lean#L697) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 4 条 · 普遍禁止](条文补录701.lean#L365) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 6 条 · 直接负责事项](条文补录801.lean#L716) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [9](南京市遗体和器官捐献条例.lean#L11) · [第 10 条 · 公示公开要求](条文补录2401.lean#L245) · [第 11 条 · 条件义务](条文补录402.lean#L353) · [第 12 条 · 义务](行为规范002.lean#L972) · [第 13 条 · 阶段义务](条文补录501.lean#L795) · [第 14 条 · 义务与禁止](条文补录601.lean#L1587) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L470) · [第 17 条 · 条件许可行为](条文补录901.lean#L766) · [第 18 条 · 阶段义务](条文补录501.lean#L808) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 20 条 · 事项发生阶段核对](条文补录7001.lean#L161) · [第 21 条 · 义务](行为规范002.lean#L976) · [第 22 条 · 条件许可行为](条文补录901.lean#L779) · [第 23 条 · 清单义务适用](条文补录2001.lean#L195) · [24](南京市遗体和器官捐献条例.lean#L28) · [第 25 条 · 可选办理方式](条文补录3101.lean#L418) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1289) · [第 27 条 · 义务](行为规范002.lean#L980) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 29 条 · 阶段义务](条文补录501.lean#L821) · [第 30 条 · 工作日数余量](条文补录002.lean#L1595) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 32 条 · 罚款区间](数值规则.lean#L885) · [第 33 条 · 倍数罚款](条文补录101.lean#L986) · [第 34 条 · 任一情形](条文补录002.lean#L1609) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1157) · [第 36 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [37](南京市遗体和器官捐献条例.lean#L55) · [第 38 条 · 何时开始施行](条文补录14202.lean#L829) |
| [南京市邮政条例](原文/南京市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和事项](条文补录302.lean#L713) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 4 条 · 加强工作](条文补录1701.lean#L597) · [第 5 条 · 禁止行为与对象同案核对](条文补录7601.lean#L524) · [第 6 条 · 义务](行为规范002.lean#L987) · [第 7 条 · 义务](行为规范002.lean#L991) · [第 8 条 · 义务](行为规范002.lean#L995) · [第 9 条 · 条件禁止](条文补录402.lean#L366) · [第 10 条 · 政策表述与资格](条文补录1901.lean#L1147) · [第 11 条 · 标准规范核对](条文补录1401.lean#L780) · [第 12 条 · 分句条件义务](条文补录601.lean#L1600) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 14 条 · 规定要求核对](条文补录1401.lean#L793) · [第 15 条 · 提前量](条文补录101.lean#L1001) · [第 16 条 · 并列义务](条文补录402.lean#L379) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 18 条 · 及时办理](条文补录1201.lean#L1235) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L834) · [第 20 条 · 并列行动分别核对](条文补录6001.lean#L355) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1613) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 23 条 · 同句分段核对义务与义务](条文补录13001.lean#L102) · [第 24 条 · 事后授权分支核对](条文补录3701.lean#L320) · [25](南京市邮政条例.lean#L11) · [26](南京市邮政条例.lean#L28) · [第 27 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 29 条 · 提前量](条文补录101.lean#L1013) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 32 条 · 分项义务](条文补录302.lean#L729) · [第 33 条 · 期限余量](数值规则.lean#L898) · [第 34 条 · 条件义务](条文补录402.lean#L392) · [第 35 条 · 并列义务](条文补录402.lean#L405) · [第 36 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 37 条 · 义务与禁止](条文补录601.lean#L1626) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 39 条 · 按引导语核对前两项义务](条文补录16301.lean#L470) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L1639) · [第 41 条 · 分项义务](条文补录302.lean#L749) · [第 42 条 · 义务](行为规范002.lean#L999) · [第 43 条 · 义务](行为规范002.lean#L1003) · [第 44 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 45 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L28) · [第 46 条 · 日数余量](条文补录002.lean#L1626) · [第 47 条 · 罚款区间](条文补录002.lean#L1641) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 50 条 · 何时开始施行](条文补录14202.lean#L843) |
| [南京市长江岸线保护条例](原文/南京市长江岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 地域和事项](条文补录302.lean#L770) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 5 条 · 两项义务分句核对](条文补录4901.lean#L131) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L221) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L639) · [第 9 条 · 义务](行为规范002.lean#L1010) · [第 10 条 · 规划方案核对](条文补录1401.lean#L806) · [第 11 条 · 规定要求核对](条文补录1401.lean#L819) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 13 条 · 禁止行为](条文补录002.lean#L1654) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 15 条 · 首项核对明列禁止](条文补录17501.lean#L138) · [第 16 条 · 并列行为核对](条文补录2301.lean#L474) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 18 条 · 禁止行为](条文补录002.lean#L1672) · [19](南京市长江岸线保护条例.lean#L11) · [20](南京市长江岸线保护条例.lean#L27) · [第 21 条 · 分句条件义务](条文补录601.lean#L1652) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 24 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 26 条 · 普遍禁止](条文补录701.lean#L378) · [第 27 条 · 加强工作](条文补录1701.lean#L610) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 30 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L539) · [第 31 条 · 并列义务](条文补录402.lean#L418) · [第 32 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 33 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 37 条 · 依规办理核对](条文补录3801.lean#L250) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L677) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 40 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 41 条 · 单独分句中的禁止行为](条文补录16401.lean#L137) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 43 条 · 所据情况和办理记录](条文补录10901.lean#L97) · [第 44 条 · 两类引用要求核对](条文补录5201.lean#L282) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L715) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L734) · [第 47 条 · 分项义务](条文补录302.lean#L786) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L597) · [50](南京市长江岸线保护条例.lean#L61) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1039) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 53 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 55 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 56 条 · 何时开始施行](条文补录14202.lean#L857) |
| [南京市长江桥梁隧道条例](原文/南京市长江桥梁隧道条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 3 条 · 地域和事项](条文补录302.lean#L807) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L370) · [第 5 条 · 义务](行为规范002.lean#L1017) · [第 6 条 · 职责分工事项](条文补录801.lean#L731) · [第 7 条 · 禁止](行为规范002.lean#L1021) · [第 8 条 · 义务](行为规范002.lean#L1025) · [第 9 条 · 分句条件义务](条文补录601.lean#L1665) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 11 条 · 及时办理](条文补录1201.lean#L1248) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L546) · [第 13 条 · 阶段义务](条文补录501.lean#L847) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 15 条 · 并列行为核对](条文补录2301.lean#L488) · [第 16 条 · 条件禁止](条文补录402.lean#L431) · [17](南京市长江桥梁隧道条例.lean#L11) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L233) · [第 19 条 · 分项义务](条文补录302.lean#L823) · [第 20 条 · 义务](行为规范002.lean#L1029) · [第 21 条 · 规定要求核对](条文补录1401.lean#L832) · [第 22 条 · 义务](行为规范002.lean#L1033) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 24 条 · 分句条件义务](条文补录601.lean#L1678) · [第 25 条 · 前件和对应事项之事后办理](条文补录19501.lean#L242) · [第 26 条 · 义务](行为规范002.lean#L1037) · [第 27 条 · 条件义务](条文补录402.lean#L444) · [第 28 条 · 及时办理](条文补录1201.lean#L1261) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [第 30 条 · 条件义务](条文补录402.lean#L457) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1691) · [第 32 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L52) · [第 33 条 · 当时履责分支核对](条文补录3701.lean#L348) · [第 34 条 · 义务](行为规范002.lean#L1041) · [第 35 条 · 禁止行为](条文补录002.lean#L1691) · [第 36 条 · 禁止行为](条文补录002.lean#L1715) · [第 37 条 · 条件义务](条文补录402.lean#L470) · [第 38 条 · 首项核对办理要求](条文补录17501.lean#L159) · [第 39 条 · 条件义务](条文补录402.lean#L483) · [第 40 条 · 周期办理](条文补录1201.lean#L1274) · [第 41 条 · 条件义务](条文补录402.lean#L496) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 43 条 · 义务](行为规范002.lean#L1045) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L1287) · [第 45 条 · 分项义务](条文补录302.lean#L846) · [第 46 条 · 分项义务](条文补录302.lean#L869) · [第 47 条 · 义务](行为规范002.lean#L1049) · [第 48 条 · 义务](行为规范002.lean#L1053) · [第 49 条 · 条件下的义务与禁止](条文补录601.lean#L1704) · [50](南京市长江桥梁隧道条例.lean#L29) · [第 51 条 · 罚款区间](条文补录002.lean#L1731) · [第 52 条 · 罚款区间](条文补录002.lean#L1744) · [第 53 条 · 罚款区间](条文补录002.lean#L1757) · [第 54 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L45) · [第 55 条 · 任一情形](条文补录002.lean#L1770) · [第 56 条 · 罚款区间](条文补录002.lean#L1785) · [第 57 条 · 罚款区间](条文补录002.lean#L1798) · [第 58 条 · 罚款区间](数值规则.lean#L914) · [第 59 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 61 条 · 何时开始施行](条文补录14202.lean#L871) |
| [南京市防洪堤保护管理条例](原文/南京市防洪堤保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465) | 29 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 地域和事项](条文补录302.lean#L888) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 4 条 · 转引依据与办理记录](条文补录14808.lean#L42) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L559) · [6](南京市防洪堤保护管理条例.lean#L11) · [第 7 条 · 分句条件义务](条文补录601.lean#L1717) · [第 8 条 · 办理管理主体](条文补录2201.lean#L467) · [第 9 条 · 实际情况和需要核对](条文补录7401.lean#L206) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 11 条 · 事后履责分支核对](条文补录3701.lean#L362) · [12](南京市防洪堤保护管理条例.lean#L50) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 14 条 · 未经批准等前提的核验](条文补录29201.lean#L62) · [15](南京市防洪堤保护管理条例.lean#L81) · [第 16 条 · 条件下的义务与禁止](条文补录601.lean#L1730) · [第 17 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L164) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1743) · [第 19 条 · 必经手续要求](条文补录3501.lean#L13) · [第 20 条 · 分句条件义务](条文补录601.lean#L1756) · [第 21 条 · 未经批准等前提的核验](条文补录29201.lean#L80) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 23 条 · 条件义务](条文补录402.lean#L509) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 25 条 · 周期办理](条文补录1201.lean#L1300) · [第 26 条 · 罚款区间](数值规则.lean#L927) · [第 27 条 · 罚款上限](条文补录101.lean#L1026) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 29 条 · 何时开始施行](条文补录14202.lean#L885) |
| [南京市院前医疗急救条例](原文/南京市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd) | 51 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 4 条 · 加强工作](条文补录1701.lean#L623) · [第 5 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 6 条 · 义务](行为规范002.lean#L1060) · [第 7 条 · 义务](行为规范002.lean#L1064) · [第 8 条 · 公示公开要求](条文补录2401.lean#L258) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 11 条 · 义务](行为规范002.lean#L1068) · [第 12 条 · 制定编制主体](条文补录2201.lean#L480) · [第 13 条 · 分项义务](条文补录302.lean#L904) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 16 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L222) · [第 18 条 · 分句条件义务](条文补录601.lean#L1769) · [第 19 条 · 首项核对办理要求](条文补录17501.lean#L243) · [第 20 条 · 义务](行为规范002.lean#L1072) · [第 21 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L119) · [第 22 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L102) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 24 条 · 义务](行为规范002.lean#L1076) · [25](南京市院前医疗急救条例.lean#L11) · [第 26 条 · 义务](行为规范002.lean#L1080) · [第 27 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 28 条 · 任一情形](条文补录002.lean#L1811) · [第 29 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L1782) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L1313) · [第 32 条 · 义务](行为规范002.lean#L1084) · [第 33 条 · 首项核对办理要求](条文补录17501.lean#L264) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 36 条 · 首项核对权利行使](条文补录17501.lean#L285) · [第 37 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L96) · [38](南京市院前医疗急救条例.lean#L35) · [第 39 条 · 罚款区间](条文补录002.lean#L1831) · [第 40 条 · 罚款区间](条文补录002.lean#L1849) · [第 41 条 · 倍数罚款](条文补录101.lean#L1040) · [第 42 条 · 罚款区间](数值规则.lean#L940) · [第 43 条 · 罚款区间](条文补录002.lean#L1862) · [第 44 条 · 罚款区间](条文补录002.lean#L1875) · [第 45 条 · 罚款区间](条文补录002.lean#L1888) · [第 46 条 · 罚款区间](条文补录002.lean#L1901) · [第 47 条 · 首项核对列明范围](条文补录17501.lean#L306) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1235) · [第 50 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L62) · [第 51 条 · 何时开始施行](条文补录14401.lean#L42) |
| [南京市雨花台烈士陵园保护条例](原文/南京市雨花台烈士陵园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 5 条 · 义务](行为规范002.lean#L1091) · [第 6 条 · 直接负责事项](条文补录801.lean#L746) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L131) · [第 8 条 · 主体权利行使](条文补录901.lean#L792) · [第 9 条 · 义务](行为规范002.lean#L1095) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 11 条 · 制定文件](条文补录1601.lean#L1052) · [第 12 条 · 与字限定与同案行为核对](条文补录8101.lean#L146) · [第 13 条 · 阶段义务](条文补录501.lean#L860) · [14](南京市雨花台烈士陵园保护条例.lean#L11) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 16 条 · 适用语境与禁止行为](条文补录13801.lean#L487) · [第 17 条 · 禁止事项正反记录核对](条文补录9701.lean#L732) · [第 18 条 · 禁止](行为规范002.lean#L1099) · [第 19 条 · 分句条件义务](条文补录601.lean#L1795) · [20](南京市雨花台烈士陵园保护条例.lean#L26) · [第 21 条 · 分项禁止](条文补录302.lean#L926) · [22](南京市雨花台烈士陵园保护条例.lean#L51) · [第 23 条 · 鼓励事项](条文补录1501.lean#L880) · [第 24 条 · 义务](行为规范002.lean#L1103) · [第 25 条 · 义务](行为规范002.lean#L1107) · [第 26 条 · 义务](行为规范002.lean#L1111) · [第 27 条 · 义务](行为规范002.lean#L1115) · [第 28 条 · 鼓励事项](条文补录1501.lean#L894) · [第 29 条 · 鼓励事项](条文补录1501.lean#L908) · [第 30 条 · 义务](行为规范002.lean#L1119) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 32 条 · 义务](行为规范002.lean#L1123) · [第 33 条 · 将字限定与同案行为核对](条文补录8101.lean#L161) · [第 34 条 · 义务](行为规范002.lean#L1127) · [第 35 条 · 制定编制主体](条文补录2201.lean#L493) · [第 36 条 · 义务](行为规范002.lean#L1131) · [第 37 条 · 法律法规转致](条文补录1001.lean#L1248) · [第 38 条 · 同版引条前件](条文补录10201.lean#L30) · [第 39 条 · 罚款区间](数值规则.lean#L953) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L263) · [第 41 条 · 罚款区间](条文补录002.lean#L1914) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1261) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 44 条 · 何时开始施行](条文补录14202.lean#L899) |
| [南京市非物质文化遗产保护条例](原文/南京市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域和事项](条文补录302.lean#L951) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L29) · [第 4 条 · 加强工作](条文补录1701.lean#L636) · [第 5 条 · 分项义务](条文补录302.lean#L967) · [第 6 条 · 办理管理主体](条文补录2201.lean#L506) · [第 7 条 · 分项义务](条文补录302.lean#L988) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 10 条 · 义务](行为规范002.lean#L1138) · [第 11 条 · 主体许可行为](条文补录901.lean#L805) · [第 12 条 · 主体许可行为](条文补录901.lean#L818) · [第 13 条 · 条件禁止](条文补录402.lean#L522) · [第 14 条 · 编制文件](条文补录1601.lean#L1065) · [第 15 条 · 义务](行为规范002.lean#L1142) · [第 16 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 17 条 · 清单义务适用](条文补录2001.lean#L209) · [18](南京市非物质文化遗产保护条例.lean#L11) · [第 19 条 · 会同办理](条文补录1201.lean#L1326) · [第 20 条 · 义务](行为规范002.lean#L1146) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L572) · [第 22 条 · 全部条件](条文补录002.lean#L1930) · [第 23 条 · 义务](行为规范002.lean#L1150) · [第 24 条 · 义务](行为规范002.lean#L1154) · [第 25 条 · 组织活动](条文补录1701.lean#L649) · [第 26 条 · 义务](行为规范002.lean#L1158) · [27](南京市非物质文化遗产保护条例.lean#L28) · [第 28 条 · 条件禁止](条文补录402.lean#L535) · [第 29 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [第 30 条 · 分句条件义务](条文补录601.lean#L1808) · [第 31 条 · 罚款区间](数值规则.lean#L968) · [第 32 条 · 列举行为处分核对](条文补录3401.lean#L110) · [第 33 条 · 何时开始施行](条文补录14202.lean#L913) |
| [南京市预防职务犯罪条例](原文/南京市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L156) · [3](南京市预防职务犯罪条例.lean#L55) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L385) · [第 5 条 · 同案两步履行核对](条文补录6001.lean#L400) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L556) · [第 9 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [10](南京市预防职务犯罪条例.lean#L11) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L432) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L446) · [第 13 条 · 阶段义务](条文补录501.lean#L873) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 15 条 · 阶段义务](条文补录501.lean#L886) · [第 16 条 · 适用语境与履行义务](条文补录14601.lean#L28) · [第 17 条 · 义务](行为规范003.lean#L12) · [18](南京市预防职务犯罪条例.lean#L28) · [第 19 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [21](南京市预防职务犯罪条例.lean#L65) · [第 22 条 · 期限余量](数值规则.lean#L981) · [第 23 条 · 义务](行为规范003.lean#L16) · [第 24 条 · 普遍禁止](条文补录701.lean#L391) · [第 25 条 · 层级履行核对](条文补录4701.lean#L238) · [第 26 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 30 条 · 何时开始施行](条文补录14202.lean#L927) |
| [南京市鼓励和保护台湾同胞投资条例](原文/南京市鼓励和保护台湾同胞投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L174) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 4 条 · 义务](行为规范003.lean#L23) · [第 5 条 · 决定审批主体](条文补录2201.lean#L519) · [第 6 条 · 可选委托、授权及邀请](条文补录3101.lean#L460) · [第 7 条 · 逐项权限核对](条文补录4301.lean#L348) · [第 8 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L267) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 11 条 · 期限余量](数值规则.lean#L994) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L88) · [第 13 条 · 可选行为记录](条文补录9901.lean#L202) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [15](南京市鼓励和保护台湾同胞投资条例.lean#L11) · [第 16 条 · 条件义务](条文补录402.lean#L548) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 18 条 · 数量下限](条文补录101.lean#L1054) · [第 19 条 · 数量上限](条文补录101.lean#L1065) · [第 20 条 · 本地法规内部条款定位及引用条件](条文补录32202.lean#L8) · [第 21 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 22 条 · 数量上限](条文补录101.lean#L1076) · [第 23 条 · 条件许可行为](条文补录901.lean#L831) · [第 24 条 · 可选办理方式](条文补录3101.lean#L474) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 26 条 · 并列行为核对](条文补录2301.lean#L502) · [第 27 条 · 完整引文语境下的选择办理](条文补录17801.lean#L137) · [第 28 条 · 可选行为记录](条文补录9901.lean#L221) · [第 29 条 · 前件和对应事项之事后办理](条文补录19501.lean#L260) · [第 30 条 · 禁止](行为规范003.lean#L27) · [第 31 条 · 受保护事项及适用前提](条文补录23201.lean#L50) · [第 32 条 · 直接负责事项](条文补录801.lean#L761) · [33](南京市鼓励和保护台湾同胞投资条例.lean#L31) · [第 34 条 · 司法机关追究分支](条文补录1001.lean#L1326) · [第 35 条 · 前件合读与选择办理](条文补录15301.lean#L1523) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L488) · [第 37 条 · 条件许可行为](条文补录901.lean#L844) · [第 38 条 · 可选办理方式](条文补录3101.lean#L502) · [第 39 条 · 可选申请及提议](条文补录3101.lean#L516) · [第 40 条 · 可选办理依据核对](条文补录6301.lean#L138) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L1541) · [第 42 条 · 单独分句中的选择办理](条文补录16401.lean#L155) · [第 43 条 · 主体许可行为](条文补录901.lean#L857) · [第 44 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 45 条 · 何时开始施行](条文补录14202.lean#L941) |
| [南京市人民代表大会常务委员会关于南京江北新区行政管理事项的决定](原文/南京市人民代表大会常务委员会关于南京江北新区行政管理事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282997936c71) | 待核 | [原文第 25 行](原文/南京市人民代表大会常务委员会关于南京江北新区行政管理事项的决定.md?plain=1#L25) · [节选 · 管委会第一项职责中的协调事项](条文节选.lean#L8) |
