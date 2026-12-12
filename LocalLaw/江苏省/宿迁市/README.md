# 宿迁市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **29 件**。其中 29 件合计 **1,272 条**，0 件条数待核。已开始 29 件，含 780 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宿迁市机动车停车场管理条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191554.shtml)

2020年8月28日通过，2020年9月25日江苏省人大常委会批准。

> 第三十四条　市、县公安机关交通管理部门根据道路临时停车泊位施划方案，依照路内停车设置标准，经公示后统一设置或者撤除道路临时停车泊位。公示期不少于七日，情况紧急需要即时撤除的除外。
> 市、县公安机关交通管理部门应当自设置或者撤除道路临时停车泊位之日起七日内，将设置或者撤除情况书面告知同级城市管理主管部门、住房和城乡建设主管部门。
> 设置道路临时停车泊位，应当设置残疾人专用停车泊位，其数量不得少于停车泊位总数的百分之二。
> 其他任何单位和个人不得擅自设置、毁损、停用、撤除道路临时停车泊位和标志标线，或者在道路临时停车泊位内设置影响机动车停放的障碍物。

[第 34 条 · 第三款 · 查看 Lean 形式化](宿迁市机动车停车场管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meets (total reserved : Nat) : Prop :=
  reserved ≤ total ∧ 2 * total ≤ 100 * reserved

theorem upper_bound (total k : Nat) (h : meets total k) : total ≤ 50 * k := by
  unfold meets at h
  omega

theorem next_space (k : Nat) :
    meets (50 * k) k ∧ ¬ meets (50 * k + 1) k ∧ meets (50 * k + 1) (k + 1) ∧
    (∀ n, meets (50 * k) n → k ≤ n) ∧ (∀ n, meets (50 * k + 1) n → k + 1 ≤ n) := by
  unfold meets
  refine ⟨by omega, by omega, by omega, ?_, ?_⟩ <;> intro n h <;> omega

example : meets 50 1 ∧ ¬ meets 51 1 ∧ meets 51 2 := by unfold meets; decide
```

</details>

### [宿迁市电子商务产业发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71)

索引公布日 2024-10-08，施行日 2025-01-01。

> 第二十二条　市、县（区）人民政府及其有关部门应当根据产业特色和资源禀赋，引导各类电子商务业态集聚发展，明确电子商务产业核心区和电子商务特色辐射区，推动电子商务产业跨区域合作，实现资源共享、优势互补、共同发展。

[第 22 条 · 政府及有关部门推动电子商务集聚发展 · 查看 Lean 形式化](宿迁市电子商务产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府及有关部门推动电子商务集聚发展。依据产业特色和资源禀赋，分别开展业态集聚引导、核心区和特色辐射区明确、跨区域合作推动 -/
def clusteringMeasuresMet
    (guidedClustering definedCoreArea definedRadiationArea promotedCrossRegionalCooperation : Bool) :
    Bool :=
  guidedClustering && definedCoreArea && definedRadiationArea && promotedCrossRegionalCooperation

theorem crossRegionalCooperationRequired
    (guidedClustering definedCoreArea definedRadiationArea : Bool)
    (met : clusteringMeasuresMet guidedClustering definedCoreArea definedRadiationArea false = true) :
    False := by
  simp [clusteringMeasuresMet] at met

example : clusteringMeasuresMet true true true true = true := by decide
example : clusteringMeasuresMet true true true false = false := by decide
example : clusteringMeasuresMet true true false true = false := by decide
```

</details>

> 第三十七条　电子商务经营者、快递物流企业应当落实生态环境保护责任，优化物品包装，减少包装物的使用，优先采用可重复使用、易回收利用的包装物，积极回收利用包装物。

[第 37 条 · 电子商务经营者和快递物流企业的包装措施 · 查看 Lean 形式化](宿迁市电子商务产业发展条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子商务经营者和快递物流企业的包装措施。本条列出优化包装、减少包装物使用、优先采用可重复使用且易回收利用的包装物、积极回收利用等措施 -/
def packagingMeasuresMet
    (optimizedPackaging reducedPackaging prioritizedReusableRecyclable activelyRecycled : Bool) :
    Bool :=
  optimizedPackaging && reducedPackaging && prioritizedReusableRecyclable && activelyRecycled

theorem packagingReductionRequired
    (optimizedPackaging prioritizedReusableRecyclable activelyRecycled : Bool)
    (met : packagingMeasuresMet optimizedPackaging false prioritizedReusableRecyclable activelyRecycled = true) :
    False := by
  simp [packagingMeasuresMet] at met

example : packagingMeasuresMet true true true true = true := by decide
example : packagingMeasuresMet true false true true = false := by decide
example : packagingMeasuresMet true true true false = false := by decide
```

</details>

### [宿迁市社会信用条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad)

索引公布日 2021-12-13，施行日 2022-01-01。

> 第二十三条　依法公开的公共信用信息，由公共信用信息工作机构通过公共信用信息共享平台、政府门户网站等向社会公开。
> 公共信用信息提供单位可以通过自身的信息系统向社会公示应当依法公开的本行业、本领域公共信用信息。
> 依法公开自然人的个人信息，应当进行脱敏处理，并采取安全保护措施。法律、行政法规和司法解释另有规定的除外。

[第 23 条 · 公开自然人个人信息的保护措施 · 查看 Lean 形式化](宿迁市社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开自然人个人信息的保护措施。本条通常要求脱敏和安全保护，法律、行政法规或司法解释另有规定时转由其规定处理。 -/
def meetsDefaultPublicDisclosureSafeguards (lawfullyPublic naturalPersonInfo
    contraryProvision desensitized hasSafetyMeasures : Bool) : Bool :=
  !(lawfullyPublic && naturalPersonInfo && !contraryProvision) || (desensitized && hasSafetyMeasures)

theorem ordinaryDisclosureRequiresBothSafeguards (desensitized hasSafetyMeasures : Bool)
    (meets : meetsDefaultPublicDisclosureSafeguards true true false desensitized hasSafetyMeasures = true) :
    desensitized = true ∧ hasSafetyMeasures = true := by
  simpa [meetsDefaultPublicDisclosureSafeguards] using meets

example : meetsDefaultPublicDisclosureSafeguards true true false true true = true := by decide
example : meetsDefaultPublicDisclosureSafeguards true true false true false = false := by decide
```

</details>

> 第五十三条　经社会信用主体和公共信用信息提供单位授权，公共信用信息工作机构可以向符合规定条件的社会信用服务机构提供公共信用信息。

[第 53 条 · 向信用服务机构提供公共信用信息 · 查看 Lean 形式化](宿迁市社会信用条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向信用服务机构提供公共信用信息。工作机构提供信息须有信用主体与信息提供单位的授权，接收机构须符合规定条件。 -/
def mayProvidePublicCreditInformation (subjectAuthorization providerAuthorization
    recipientEligible : Bool) : Bool :=
  subjectAuthorization && providerAuthorization && recipientEligible

theorem provisionRequiresBothAuthorizationsAndEligibility
    (subject provider recipient : Bool)
    (allowed : mayProvidePublicCreditInformation subject provider recipient = true) :
    subject = true ∧ provider = true ∧ recipient = true := by
  simp [mayProvidePublicCreditInformation] at allowed
  exact ⟨allowed.1.1, allowed.1.2, allowed.2⟩

example : mayProvidePublicCreditInformation true true true = true := by decide
example : mayProvidePublicCreditInformation true false true = false := by decide
```

</details>

### [宿迁市窨井盖安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287)

索引公布日 2025-10-13，施行日 2026-01-01。

> 第十条　窨井盖设置应当符合科学设计、合理布设的原则。新建、改建、扩建管线工程的窨井盖设施应当与管线工程同步设计、同步施工、同步验收。

[第 10 条 · 管线工程的窨井盖设施同步要求 · 查看 Lean 形式化](宿迁市窨井盖安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管线工程的窨井盖设施同步要求。新建、改建、扩建管线工程须在设计、施工、验收三个环节同步 -/
inductive PipelineProject where
  | newConstruction | reconstruction | expansion | other

def manholeCoverTimingSatisfied (project : PipelineProject)
    (designTogether constructionTogether acceptanceTogether : Bool) : Bool :=
  match project with
  | .newConstruction | .reconstruction | .expansion =>
    designTogether && constructionTogether && acceptanceTogether
  | .other => true

theorem acceptanceRequiredForPipelineProject (project : PipelineProject)
    (h : project ≠ .other) (designTogether constructionTogether : Bool) :
    manholeCoverTimingSatisfied project designTogether constructionTogether false = false := by
  cases project <;> simp_all [manholeCoverTimingSatisfied]

example : manholeCoverTimingSatisfied .expansion true true true = true := by decide
example : manholeCoverTimingSatisfied .reconstruction true false true = false := by decide
```

</details>

> 第十九条　当出现直接危及人身安全的紧急情况时，窨井盖维护管理责任主体未能按照本条例第十八条的规定进行处置的，窨井盖所在地镇人民政府、街道办事处应当先行应急处置，所需费用由窨井盖维护管理责任主体承担。
> 应急抢修涉及占用或者挖掘城市道路的，窨井盖维护管理责任主体向住房和城乡建设部门、公安交通管理部门报告后可以先行施工，再依法补办批准手续。

[第 19 条 · 第一款先行应急处置及费用承担 · 查看 Lean 形式化](宿迁市窨井盖安全管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款先行应急处置及费用承担。直接危及人身安全的紧急情况中，维护管理责任主体未按第十八条处置时，属地镇政府或街道办先行处置，维护管理责任主体承担费用 -/
def localEmergencyResponseRequired (directThreatEmergency article18ResponseMissing : Prop) :
    Prop :=
  directThreatEmergency ∧ article18ResponseMissing

def responsiblePartyBearsEmergencyCosts
    (directThreatEmergency article18ResponseMissing : Prop) : Prop :=
  localEmergencyResponseRequired directThreatEmergency article18ResponseMissing

theorem emergencyResponseAndCosts (directThreatEmergency article18ResponseMissing : Prop)
    (hEmergency : directThreatEmergency) (hMissing : article18ResponseMissing) :
    localEmergencyResponseRequired directThreatEmergency article18ResponseMissing ∧
      responsiblePartyBearsEmergencyCosts directThreatEmergency article18ResponseMissing :=
  ⟨⟨hEmergency, hMissing⟩, ⟨hEmergency, hMissing⟩⟩

example : localEmergencyResponseRequired True True := by
  unfold localEmergencyResponseRequired
  decide

example : ¬ responsiblePartyBearsEmergencyCosts True False := by
  unfold responsiblePartyBearsEmergencyCosts localEmergencyResponseRequired
  decide
```

</details>

### [宿迁市骆马湖水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第二条　本条例适用于本市骆马湖水环境保护区域内的水污染防治、水生态修复以及水环境监督管理等活动。
> 前款所称骆马湖水环境保护区域（以下简称骆马湖区域），包括骆马湖水体、湖中岛、湖滩地、堤防及护堤地、中运河宿迁船闸至皂河船闸段南堤与骆马湖南岸的围合区（以下简称骆马湖湖区）及其东岸汇水区。骆马湖保护区域的界桩和标识牌由市人民政府设置，并向社会公布。
> 法律、法规对骆马湖水环境保护另有规定的，适用其规定。

[第 2 条 · 保护区域内的条例适用 · 查看 Lean 形式化](宿迁市骆马湖水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域内的条例适用。对保护区域内的水污染防治、水生态修复和水环境监督管理，法律、法规另有规定的适用其规定 -/
inductive LakeLocation where
  | waterBody | island | lakeBeach | embankmentAndProtectionLand | enclosedArea | easternCatchment
  | outside
  deriving DecidableEq

inductive LakeActivity where
  | pollutionControl | ecologicalRestoration | environmentalSupervision | other
  deriving DecidableEq

inductive LakeRuleScope where
  | ordinance | specialProvision | unclassified
  deriving DecidableEq

def lakeRuleScope (location : LakeLocation) (activity : LakeActivity)
    (hasSpecialProvision : Bool) : LakeRuleScope :=
  if location = .outside ∨ activity = .other then .unclassified
  else if hasSpecialProvision then .specialProvision
  else .ordinance

theorem restorationSpecialRule {location : LakeLocation}
    (inside : location ≠ .outside) :
    lakeRuleScope location .ecologicalRestoration true = .specialProvision := by
  simp [lakeRuleScope, inside]

example : lakeRuleScope .easternCatchment .pollutionControl false = .ordinance := by decide
example : lakeRuleScope .island .environmentalSupervision true = .specialProvision := by decide
example : lakeRuleScope .outside .pollutionControl false = .unclassified := by decide
```

</details>

> 第十条　骆马湖区域内的产业布局应当符合水环境质量改善目标，不得超过生态系统和资源环境的承载能力。
> 市人民政府组织生态环境等部门根据省下达的重点水污染物排放总量控制指标，结合骆马湖区域水环境质量改善目标，制定并组织实施重点水污染物排放总量控制指标的分解方案和削减计划，督促相关企业事业单位遵守分解落实到本单位的重点污染物排放总量控制指标。

[第 10 条 · 骆马湖区域产业布局 · 查看 Lean 形式化](宿迁市骆马湖水环境保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骆马湖区域产业布局。布局须符合水环境质量改善目标并且不超过生态系统和资源环境各自的承载能力 -/
def lakeIndustrialLayoutComplies
    (meetsWaterQualityGoal withinEcosystemCapacity withinResourceEnvironmentCapacity : Bool) :
    Bool :=
  meetsWaterQualityGoal && withinEcosystemCapacity && withinResourceEnvironmentCapacity

theorem industrialLayoutRequirements (goal ecosystem resources : Bool) :
    lakeIndustrialLayoutComplies goal ecosystem resources = true ↔
      goal = true ∧ ecosystem = true ∧ resources = true := by
  simp [lakeIndustrialLayoutComplies, Bool.and_eq_true, and_assoc]

example : lakeIndustrialLayoutComplies true true true = true := by decide
example : lakeIndustrialLayoutComplies true false true = false := by decide
example : lakeIndustrialLayoutComplies true true false = false := by decide
```

</details>

### [宿迁市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3)

索引公布日 2026-06-03。

> 第三十三条　本条例自2026年7月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [宿迁市机动车停车场管理条例](原文/宿迁市机动车停车场管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191554.shtml) | 51 | [34](宿迁市机动车停车场管理条例.lean#L15) |
| [宿迁市电子商务产业发展条例](原文/宿迁市电子商务产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L790) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 7 条 · 义务](行为规范001.lean#L560) · [第 8 条 · 义务](行为规范001.lean#L564) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 10 条 · 并列三项任务](条文补录1101.lean#L403) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 12 条 · 并列两项任务](条文补录1101.lean#L416) · [第 13 条 · 义务](行为规范001.lean#L568) · [第 14 条 · 并列两项任务](条文补录1101.lean#L429) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 16 条 · 并列两项任务](条文补录1101.lean#L442) · [第 17 条 · 鼓励事项](条文补录1501.lean#L320) · [第 18 条 · 并列两项任务](条文补录1101.lean#L455) · [第 19 条 · 支持事项](条文补录1501.lean#L334) · [第 20 条 · 并列三项任务](条文补录1101.lean#L468) · [第 21 条 · 义务](行为规范001.lean#L572) · [22](宿迁市电子商务产业发展条例.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L576) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 27 条 · 各级职责](条文补录701.lean#L131) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 29 条 · 并列四项任务](条文补录1101.lean#L481) · [第 30 条 · 并列三项任务](条文补录1101.lean#L494) · [第 31 条 · 义务](行为规范001.lean#L580) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 33 条 · 义务](行为规范001.lean#L584) · [第 34 条 · 义务](行为规范001.lean#L588) · [第 35 条 · 分句条件义务](条文补录601.lean#L300) · [第 36 条 · 义务](行为规范001.lean#L592) · [37](宿迁市电子商务产业发展条例.lean#L31) · [第 38 条 · 并列两项任务](条文补录1101.lean#L507) · [第 39 条 · 义务](行为规范001.lean#L596) · [第 40 条 · 义务](行为规范001.lean#L600) · [第 41 条 · 推动职责核对](条文补录2801.lean#L156) · [第 42 条 · 并列三项任务](条文补录1101.lean#L520) · [第 43 条 · 施行日](条文补录001.lean#L1580) |
| [宿迁市社会信用条例](原文/宿迁市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad) | 58 | [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L607) · [第 6 条 · 加强工作](条文补录1701.lean#L207) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 14 条 · 条件义务](条文补录401.lean#L496) · [第 16 条 · 义务](行为规范001.lean#L611) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 18 条 · 义务](行为规范001.lean#L615) · [第 21 条 · 鼓励事项](条文补录1501.lean#L348) · [23](宿迁市社会信用条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L619) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 28 条 · 主体许可行为](条文补录901.lean#L155) · [第 30 条 · 分句条件义务](条文补录601.lean#L313) · [第 31 条 · 条件义务](条文补录401.lean#L509) · [第 32 条 · 义务](行为规范001.lean#L623) · [第 34 条 · 征求职责核对](条文补录2801.lean#L169) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 37 条 · 鼓励事项](条文补录1501.lean#L362) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 39 条 · 禁止行为](条文补录001.lean#L1593) · [第 42 条 · 条件义务](条文补录401.lean#L522) · [第 44 条 · 条件义务](条文补录401.lean#L535) · [第 45 条 · 期限余量](数值规则.lean#L272) · [第 46 条 · 条件义务](条文补录401.lean#L548) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 48 条 · 条件义务](条文补录401.lean#L561) · [第 49 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 52 条 · 义务](行为规范001.lean#L627) · [53](宿迁市社会信用条例.lean#L30) · [第 54 条 · 义务](行为规范001.lean#L631) |
| [宿迁市窨井盖安全管理条例](原文/宿迁市窨井盖安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287) | 25 | [第 4 条 · 并列三项任务](条文补录1101.lean#L533) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 7 条 · 义务](行为规范001.lean#L638) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L182) · [10](宿迁市窨井盖安全管理条例.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L574) · [第 12 条 · 阶段义务](条文补录501.lean#L210) · [第 13 条 · 阶段义务](条文补录501.lean#L223) · [第 14 条 · 义务](行为规范001.lean#L642) · [第 15 条 · 分项义务](条文补录301.lean#L807) · [第 16 条 · 禁止行为](条文补录001.lean#L1611) · [第 18 条 · 日数余量](条文补录001.lean#L1630) · [19](宿迁市窨井盖安全管理条例.lean#L34) · [第 20 条 · 期限余量](数值规则.lean#L285) · [第 21 条 · 罚款上限](条文补录101.lean#L295) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 25 条 · 施行日](条文补录001.lean#L1646) |
| [宿迁市骆马湖水环境保护条例](原文/宿迁市骆马湖水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab) | 42 | [2](宿迁市骆马湖水环境保护条例.lean#L11) · [第 4 条 · 鼓励事项](条文补录1501.lean#L376) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 7 条 · 义务](行为规范001.lean#L649) · [第 8 条 · 并列两项任务](条文补录1101.lean#L546) · [10](宿迁市骆马湖水环境保护条例.lean#L46) · [第 11 条 · 规划方案核对](条文补录1401.lean#L130) · [第 12 条 · 及时办理](条文补录1201.lean#L208) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 14 条 · 义务](行为规范001.lean#L653) · [第 15 条 · 义务](行为规范001.lean#L657) · [第 16 条 · 分项禁止](条文补录301.lean#L829) · [第 17 条 · 义务](行为规范001.lean#L661) · [第 18 条 · 义务](行为规范001.lean#L665) · [第 19 条 · 义务](行为规范001.lean#L669) · [第 20 条 · 义务](行为规范001.lean#L673) · [第 21 条 · 义务](行为规范001.lean#L677) · [第 22 条 · 义务](行为规范001.lean#L681) · [第 23 条 · 义务](行为规范001.lean#L685) · [第 24 条 · 义务](行为规范001.lean#L689) · [第 25 条 · 义务](行为规范001.lean#L693) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 27 条 · 规定要求核对](条文补录1401.lean#L143) · [第 28 条 · 会同办理](条文补录1201.lean#L221) · [第 30 条 · 义务](行为规范001.lean#L697) · [第 32 条 · 义务](行为规范001.lean#L701) · [第 33 条 · 义务](行为规范001.lean#L705) · [第 38 条 · 罚款区间](条文补录001.lean#L1659) · [第 39 条 · 罚款区间](数值规则.lean#L298) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L455) |
| [宿迁市产业工人服务条例](原文/宿迁市产业工人服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L86) · [第 7 条 · 义务](行为规范001.lean#L90) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 加强工作](条文补录1701.lean#L12) · [第 10 条 · 比例下限](条文补录101.lean#L13) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L94) · [第 15 条 · 主体许可行为](条文补录901.lean#L12) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 义务](行为规范001.lean#L98) · [第 20 条 · 义务](行为规范001.lean#L102) · [第 21 条 · 义务](行为规范001.lean#L106) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 24 条 · 并列义务](条文补录401.lean#L41) · [第 25 条 · 鼓励事项](条文补录1501.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L54) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 28 条 · 听取职责核对](条文补录2801.lean#L13) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 31 条 · 义务与禁止](条文补录601.lean#L14) · [第 32 条 · 义务](行为规范001.lean#L110) · [第 33 条 · 义务](行为规范001.lean#L114) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 38 条 · 义务](行为规范001.lean#L118) · [第 39 条 · 义务](行为规范001.lean#L122) · [第 40 条 · 施行日](条文补录001.lean#L14) |
| [宿迁市优化涉企行政检查条例](原文/宿迁市优化涉企行政检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4) | 20 | [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 7 条 · 制定文件](条文补录1601.lean#L12) · [第 8 条 · 分句条件义务](条文补录601.lean#L27) · [第 10 条 · 分项义务](条文补录301.lean#L31) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 20 条 · 施行日](条文补录001.lean#L27) |
| [宿迁市住宅物业管理条例](原文/宿迁市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266) | 87 | [第 2 条 · 地域和事项](条文补录301.lean#L51) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [第 5 条 · 义务](行为规范001.lean#L129) · [第 8 条 · 条件许可行为](条文补录901.lean#L25) · [第 9 条 · 数量下限](条文补录101.lean#L27) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 公示公开要求](条文补录2401.lean#L11) · [第 13 条 · 分项义务](条文补录301.lean#L68) · [第 14 条 · 列举情形之一](条文补录301.lean#L89) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 19 条 · 日数余量](条文补录001.lean#L40) · [第 20 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 日数余量](条文补录001.lean#L54) · [第 23 条 · 义务](行为规范001.lean#L133) · [第 24 条 · 任一情形](条文补录001.lean#L69) · [第 25 条 · 比例下限](条文补录101.lean#L38) · [第 26 条 · 日数余量](条文补录001.lean#L85) · [第 28 条 · 义务](行为规范001.lean#L137) · [第 29 条 · 任一情形](条文补录001.lean#L99) · [第 30 条 · 日数余量](条文补录001.lean#L116) · [第 34 条 · 清单职责适用](条文补录2001.lean#L13) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 37 条 · 日数余量](条文补录001.lean#L134) · [第 38 条 · 办理程度核对](条文补录2501.lean#L13) · [第 39 条 · 日数余量](条文补录001.lean#L148) · [第 42 条 · 条件义务](条文补录401.lean#L80) · [第 43 条 · 并列两项任务](条文补录1101.lean#L26) · [第 44 条 · 义务](行为规范001.lean#L141) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 49 条 · 禁止行为](条文补录001.lean#L161) · [第 51 条 · 义务](行为规范001.lean#L145) · [第 52 条 · 期限余量](数值规则.lean#L11) · [第 53 条 · 主体许可行为](条文补录901.lean#L38) · [第 54 条 · 及时办理](条文补录1201.lean#L13) · [第 55 条 · 提前量](条文补录101.lean#L53) · [第 58 条 · 义务](行为规范001.lean#L149) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 60 条 · 义务](行为规范001.lean#L153) · [第 62 条 · 制定编制主体](条文补录2201.lean#L12) · [第 63 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 64 条 · 分项禁止](条文补录301.lean#L110) · [第 65 条 · 数量上限](条文补录101.lean#L66) · [第 66 条 · 并列两项任务](条文补录1101.lean#L39) · [第 67 条 · 义务](行为规范001.lean#L157) · [第 70 条 · 工作日数余量](条文补录001.lean#L183) · [第 71 条 · 阶段义务](条文补录501.lean#L28) · [第 72 条 · 罚款区间](条文补录001.lean#L204) · [第 73 条 · 罚款区间](条文补录001.lean#L217) · [第 74 条 · 罚款区间](条文补录001.lean#L230) · [第 76 条 · 罚款区间](条文补录001.lean#L243) · [第 77 条 · 罚款区间](条文补录001.lean#L256) · [第 78 条 · 罚款区间](条文补录001.lean#L271) · [第 80 条 · 限期指令核对](条文补录2601.lean#L12) · [第 82 条 · 列举情形之一](条文补录301.lean#L142) · [第 83 条 · 列举情形之一](条文补录301.lean#L161) · [第 84 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [宿迁市养犬管理条例](原文/宿迁市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea) | 36 | [第 5 条 · 鼓励事项](条文补录1501.lean#L40) · [第 6 条 · 并列义务](条文补录401.lean#L93) · [第 7 条 · 开展活动](条文补录1701.lean#L51) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 9 条 · 日数余量](条文补录001.lean#L284) · [第 11 条 · 日数余量](条文补录001.lean#L298) · [第 12 条 · 日数余量](条文补录001.lean#L315) · [第 13 条 · 分项义务](条文补录301.lean#L180) · [第 14 条 · 分项义务](条文补录301.lean#L201) · [第 15 条 · 期限余量](数值规则.lean#L25) · [第 16 条 · 日数余量](条文补录001.lean#L329) · [第 17 条 · 数量上限](条文补录101.lean#L80) · [第 19 条 · 数量上限](条文补录101.lean#L92) · [第 25 条 · 罚款区间](条文补录001.lean#L344) · [第 27 条 · 罚款区间](条文补录001.lean#L357) · [第 28 条 · 罚款区间](条文补录001.lean#L373) · [第 29 条 · 罚款区间](条文补录001.lean#L386) · [第 30 条 · 罚款区间](条文补录001.lean#L402) · [第 31 条 · 罚款区间](条文补录001.lean#L415) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 34 条 · 法律法规转致](条文补录1001.lean#L39) · [第 36 条 · 施行日](条文补录001.lean#L429) |
| [宿迁市农村公路条例](原文/宿迁市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L223) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 征求职责核对](条文补录2801.lean#L26) · [第 11 条 · 并列行为核对](条文补录2301.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 主体许可行为](条文补录901.lean#L51) · [第 14 条 · 组织实施主体](条文补录2201.lean#L25) · [第 15 条 · 鼓励事项](条文补录1501.lean#L54) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 21 条 · 直接负责事项](条文补录801.lean#L41) · [第 25 条 · 并列行为核对](条文补录2301.lean#L26) · [第 27 条 · 鼓励事项](条文补录1501.lean#L68) · [第 28 条 · 及时办理](条文补录1201.lean#L26) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 31 条 · 分句条件义务](条文补录601.lean#L105) · [第 32 条 · 义务](行为规范001.lean#L20) · [第 34 条 · 条件义务](条文补录401.lean#L106) · [第 35 条 · 义务](行为规范001.lean#L24) · [第 36 条 · 及时办理](条文补录1201.lean#L39) · [第 37 条 · 并列两项任务](条文补录1101.lean#L52) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 39 条 · 义务](行为规范001.lean#L28) · [第 40 条 · 义务](行为规范001.lean#L32) · [第 41 条 · 义务](行为规范001.lean#L36) · [第 42 条 · 义务](行为规范001.lean#L40) · [第 45 条 · 并列义务](条文补录401.lean#L119) |
| [宿迁市农村水体管护条例](原文/宿迁市农村水体管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L240) · [第 5 条 · 并列三项任务](条文补录1101.lean#L65) · [第 6 条 · 职责分工事项](条文补录801.lean#L56) · [第 7 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 鼓励事项](条文补录1501.lean#L82) · [第 9 条 · 加强工作](条文补录1701.lean#L64) · [第 10 条 · 组织活动](条文补录1701.lean#L77) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 听取职责核对](条文补录2801.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L164) · [第 16 条 · 分句条件义务](条文补录601.lean#L118) · [第 17 条 · 义务](行为规范001.lean#L168) · [第 18 条 · 义务](行为规范001.lean#L172) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 20 条 · 并列两项任务](条文补录1101.lean#L91) · [第 21 条 · 义务](行为规范001.lean#L176) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 法律法规转致](条文补录1001.lean#L52) · [第 25 条 · 罚款区间](数值规则.lean#L39) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 27 条 · 施行日](条文补录001.lean#L442) |
| [宿迁市农贸市场管理条例](原文/宿迁市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L256) · [第 5 条 · 并列两项任务](条文补录1101.lean#L104) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 9 条 · 义务](行为规范001.lean#L183) · [第 12 条 · 会同职责核对](条文补录2801.lean#L52) · [第 14 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 并列原则核对](条文补录1401.lean#L39) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L187) · [第 22 条 · 数量下限](条文补录101.lean#L109) · [第 27 条 · 主体许可行为](条文补录901.lean#L64) · [第 28 条 · 义务](行为规范001.lean#L191) · [第 29 条 · 罚款区间](条文补录001.lean#L455) · [第 30 条 · 罚款区间](数值规则.lean#L52) · [第 31 条 · 罚款区间](条文补录001.lean#L469) · [第 32 条 · 罚款区间](条文补录001.lean#L485) · [第 33 条 · 罚款区间](条文补录001.lean#L501) · [第 34 条 · 罚款区间](条文补录001.lean#L517) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L78) |
| [宿迁市制定地方性法规条例](原文/宿迁市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9) | 77 | [第 13 条 · 办理程度核对](条文补录2501.lean#L26) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 15 条 · 日数余量](条文补录001.lean#L530) · [第 16 条 · 分句条件义务](条文补录601.lean#L131) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 数量下限](条文补录101.lean#L129) · [第 26 条 · 办理程度核对](条文补录2501.lean#L52) · [第 27 条 · 派员职责核对](条文补录2801.lean#L65) · [第 31 条 · 书面方式](条文补录1201.lean#L52) · [第 33 条 · 过半数](条文补录101.lean#L142) · [第 35 条 · 条件许可行为](条文补录901.lean#L77) · [第 36 条 · 条件义务](条文补录401.lean#L145) · [第 37 条 · 决定审批主体](条文补录2201.lean#L38) · [第 39 条 · 阶段义务](条文补录501.lean#L41) · [第 41 条 · 制定编制主体](条文补录2201.lean#L51) · [第 43 条 · 派员职责核对](条文补录2801.lean#L78) · [第 45 条 · 条件义务](条文补录401.lean#L158) · [第 47 条 · 报告报送要求](条文补录2401.lean#L24) · [第 48 条 · 报告报送要求](条文补录2401.lean#L37) · [第 49 条 · 数量下限](条文补录101.lean#L155) · [第 53 条 · 过半数](条文补录101.lean#L168) · [第 58 条 · 期限余量](数值规则.lean#L65) · [第 61 条 · 工作日数余量](条文补录001.lean#L544) · [第 64 条 · 过半数](条文补录101.lean#L181) · [第 65 条 · 日数余量](条文补录001.lean#L559) · [第 66 条 · 数量下限](条文补录101.lean#L196) · [第 68 条 · 加强工作](条文补录1701.lean#L90) · [第 71 条 · 加强工作](条文补录1701.lean#L103) · [第 72 条 · 条件义务](条文补录401.lean#L171) · [第 73 条 · 报告报送要求](条文补录2401.lean#L50) · [第 75 条 · 主体许可行为](条文补录901.lean#L90) · [第 76 条 · 及时办理](条文补录1201.lean#L65) |
| [宿迁市古黄河马陵河西民便河水环境保护条例](原文/宿迁市古黄河马陵河西民便河水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121) | 33 | [第 6 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 11 条 · 标准规范核对](条文补录1401.lean#L52) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 17 条 · 义务](行为规范001.lean#L198) · [第 18 条 · 组织开展活动](条文补录1701.lean#L116) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 20 条 · 分项义务](条文补录301.lean#L272) · [第 22 条 · 分项义务](条文补录301.lean#L292) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 25 条 · 并列两项任务](条文补录1101.lean#L117) · [第 27 条 · 义务](行为规范001.lean#L202) · [第 28 条 · 法律法规转致](条文补录1001.lean#L91) · [第 29 条 · 罚款区间](条文补录001.lean#L572) · [第 30 条 · 罚款区间](数值规则.lean#L79) · [第 31 条 · 罚款区间](条文补录001.lean#L585) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L104) |
| [宿迁市城市快速路管理条例](原文/宿迁市城市快速路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad) | 21 | [第 2 条 · 地域和事项](条文补录301.lean#L316) · [第 5 条 · 义务](行为规范001.lean#L209) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 协调关系核对](条文补录2701.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L213) · [第 10 条 · 禁止行为](条文补录001.lean#L603) · [第 11 条 · 义务](行为规范001.lean#L217) · [第 13 条 · 分项禁止](条文补录301.lean#L332) · [第 15 条 · 义务](行为规范001.lean#L221) · [第 16 条 · 法律法规转致](条文补录1001.lean#L117) · [第 17 条 · 罚款区间](条文补录001.lean#L622) · [第 19 条 · 罚款区间](数值规则.lean#L92) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 21 条 · 施行日](条文补录001.lean#L639) |
| [宿迁市城市管线管理条例](原文/宿迁市城市管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb) | 55 | [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列三项任务](条文补录1101.lean#L130) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列两项任务](条文补录1101.lean#L143) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 普遍禁止](条文补录701.lean#L53) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 16 条 · 分项义务](条文补录301.lean#L355) · [第 17 条 · 阶段义务](条文补录501.lean#L54) · [第 19 条 · 阶段义务](条文补录501.lean#L67) · [第 20 条 · 阶段义务](条文补录501.lean#L80) · [第 23 条 · 条件义务](条文补录401.lean#L210) · [第 24 条 · 阶段义务](条文补录501.lean#L93) · [第 25 条 · 义务](行为规范001.lean#L228) · [第 26 条 · 分项义务](条文补录301.lean#L377) · [第 28 条 · 分项义务](条文补录301.lean#L399) · [第 29 条 · 分项义务](条文补录301.lean#L420) · [第 30 条 · 期限余量](数值规则.lean#L106) · [第 31 条 · 禁止](行为规范001.lean#L232) · [第 32 条 · 并列两项任务](条文补录1101.lean#L156) · [第 35 条 · 分项义务](条文补录301.lean#L440) · [第 36 条 · 制定编制主体](条文补录2201.lean#L64) · [第 37 条 · 并列两项任务](条文补录1101.lean#L169) · [第 40 条 · 禁止行为](条文补录001.lean#L652) · [第 42 条 · 并列两项任务](条文补录1101.lean#L182) · [第 43 条 · 义务](行为规范001.lean#L236) · [第 44 条 · 工作日数余量](条文补录001.lean#L671) · [第 46 条 · 规定要求核对](条文补录1401.lean#L78) · [第 48 条 · 罚款区间](条文补录001.lean#L684) · [第 50 条 · 罚款区间](条文补录001.lean#L697) · [第 51 条 · 罚款区间](条文补录001.lean#L710) |
| [宿迁市城市绿地保护条例](原文/宿迁市城市绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593) | 58 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 义务](行为规范001.lean#L243) · [第 9 条 · 登记备案要求](条文补录2401.lean#L63) · [第 13 条 · 并列义务](条文补录401.lean#L223) · [第 17 条 · 条件义务](条文补录401.lean#L236) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 20 条 · 条件义务](条文补录401.lean#L249) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 23 条 · 日数余量](条文补录001.lean#L723) · [第 25 条 · 禁止行为](条文补录001.lean#L737) · [第 26 条 · 周期办理](条文补录1201.lean#L91) · [第 27 条 · 义务](行为规范001.lean#L247) · [第 28 条 · 日数余量](条文补录001.lean#L762) · [第 29 条 · 期限余量](数值规则.lean#L120) · [第 30 条 · 数量上限](条文补录101.lean#L209) · [第 32 条 · 分句条件义务](条文补录601.lean#L144) · [第 33 条 · 工作日数余量](条文补录001.lean#L777) · [第 34 条 · 制定编制主体](条文补录2201.lean#L77) · [第 35 条 · 条件义务](条文补录401.lean#L262) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 37 条 · 数量下限](条文补录101.lean#L222) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 39 条 · 加强工作](条文补录1701.lean#L129) · [第 40 条 · 义务](行为规范001.lean#L251) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 42 条 · 义务](行为规范001.lean#L255) · [第 43 条 · 工作日数余量](条文补录001.lean#L796) · [第 44 条 · 义务](行为规范001.lean#L259) · [第 46 条 · 罚款区间](条文补录001.lean#L809) · [第 47 条 · 罚款区间](条文补录001.lean#L822) · [第 48 条 · 罚款区间](条文补录001.lean#L835) · [第 49 条 · 罚款区间](条文补录001.lean#L852) · [第 50 条 · 罚款区间](条文补录001.lean#L868) · [第 51 条 · 罚款区间](条文补录001.lean#L883) · [第 52 条 · 倍数罚款](条文补录101.lean#L234) · [第 53 条 · 罚款区间](条文补录001.lean#L896) · [第 54 条 · 罚款区间](条文补录001.lean#L909) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L143) |
| [宿迁市大运河文化遗产保护条例](原文/宿迁市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L464) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 义务](行为规范001.lean#L266) · [第 11 条 · 指导职责核对](条文补录2801.lean#L91) · [第 13 条 · 期限余量](数值规则.lean#L138) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 15 条 · 规划方案核对](条文补录1401.lean#L91) · [第 16 条 · 条件义务](条文补录401.lean#L275) · [第 19 条 · 并列三项任务](条文补录1101.lean#L195) · [第 20 条 · 禁止行为](条文补录001.lean#L922) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 25 条 · 义务](行为规范001.lean#L270) · [第 26 条 · 义务](行为规范001.lean#L274) · [第 27 条 · 义务](行为规范001.lean#L278) · [第 28 条 · 义务](行为规范001.lean#L282) · [第 29 条 · 加强工作](条文补录1701.lean#L142) · [第 30 条 · 并列四项任务](条文补录1101.lean#L208) · [第 32 条 · 法律法规转致](条文补录1001.lean#L156) · [第 33 条 · 罚款区间](条文补录001.lean#L942) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 35 条 · 施行日](条文补录001.lean#L955) |
| [宿迁市安全生产条例](原文/宿迁市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318) | 59 | [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 7 条 · 加强工作](条文补录1701.lean#L155) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 9 条 · 义务](行为规范001.lean#L289) · [第 10 条 · 义务](行为规范001.lean#L293) · [第 11 条 · 鼓励事项](条文补录1501.lean#L110) · [第 14 条 · 义务](行为规范001.lean#L297) · [第 15 条 · 分项义务](条文补录301.lean#L481) · [第 16 条 · 清单义务适用](条文补录2001.lean#L41) · [第 17 条 · 条件义务](条文补录401.lean#L288) · [第 22 条 · 义务](行为规范001.lean#L301) · [第 24 条 · 并列三项任务](条文补录1101.lean#L221) · [第 25 条 · 并列义务](条文补录401.lean#L301) · [第 30 条 · 义务](行为规范001.lean#L305) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 35 条 · 制定文件](条文补录1601.lean#L77) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 37 条 · 清单义务适用](条文补录2001.lean#L55) · [第 38 条 · 清单义务适用](条文补录2001.lean#L69) · [第 41 条 · 义务](行为规范001.lean#L309) · [第 42 条 · 周期办理](条文补录1201.lean#L104) · [第 43 条 · 并列三项任务](条文补录1101.lean#L234) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 45 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 47 条 · 并列四项任务](条文补录1101.lean#L247) · [第 48 条 · 义务](行为规范001.lean#L313) · [第 49 条 · 义务](行为规范001.lean#L317) · [第 51 条 · 阶段义务](条文补录501.lean#L106) · [第 52 条 · 条件禁止](条文补录401.lean#L314) · [第 53 条 · 条件许可行为](条文补录901.lean#L103) · [第 54 条 · 法律法规转致](条文补录1001.lean#L182) · [第 55 条 · 罚款区间](数值规则.lean#L153) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 59 条 · 施行日](条文补录001.lean#L968) |
| [宿迁市工业固体废物污染环境防治条例](原文/宿迁市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5) | 36 | [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 8 条 · 义务](行为规范001.lean#L324) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 12 条 · 分项义务](条文补录301.lean#L500) · [第 13 条 · 并列依据核对](条文补录2301.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L328) · [第 15 条 · 条件义务](条文补录401.lean#L327) · [第 21 条 · 义务](行为规范001.lean#L332) · [第 22 条 · 清单义务适用](条文补录2001.lean#L83) · [第 24 条 · 义务](行为规范001.lean#L336) · [第 25 条 · 义务](行为规范001.lean#L340) · [第 28 条 · 义务](行为规范001.lean#L344) · [第 29 条 · 义务](行为规范001.lean#L348) · [第 30 条 · 并列两项任务](条文补录1101.lean#L260) · [第 31 条 · 阶段义务](条文补录501.lean#L119) · [第 32 条 · 法律法规转致](条文补录1001.lean#L208) · [第 33 条 · 罚款区间](数值规则.lean#L166) · [第 34 条 · 罚款区间](条文补录001.lean#L981) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L221) |
| [宿迁市户外广告设施和店招标牌管理条例](原文/宿迁市户外广告设施和店招标牌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30) | 46 | [第 3 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 规划方案核对](条文补录1401.lean#L104) · [第 7 条 · 分句条件义务](条文补录601.lean#L157) · [第 9 条 · 公示公开要求](条文补录2401.lean#L76) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 11 条 · 数量下限](条文补录101.lean#L248) · [第 12 条 · 任一情形](条文补录001.lean#L994) · [第 13 条 · 分项义务](条文补录301.lean#L520) · [第 14 条 · 分句条件禁止](条文补录601.lean#L170) · [第 17 条 · 工作日数余量](条文补录001.lean#L1018) · [第 18 条 · 工作日数余量](条文补录001.lean#L1034) · [第 20 条 · 日数余量](条文补录001.lean#L1049) · [第 21 条 · 分句条件义务](条文补录601.lean#L183) · [第 23 条 · 工作日数余量](条文补录001.lean#L1063) · [第 24 条 · 明示途径核对](条文补录2701.lean#L90) · [第 25 条 · 期限余量](数值规则.lean#L179) · [第 27 条 · 周期办理](条文补录1201.lean#L130) · [第 28 条 · 阶段义务](条文补录501.lean#L132) · [第 29 条 · 日数余量](条文补录001.lean#L1078) · [第 30 条 · 数量下限](条文补录101.lean#L260) · [第 31 条 · 日数余量](条文补录001.lean#L1092) · [第 33 条 · 分句条件义务](条文补录601.lean#L196) · [第 34 条 · 及时办理](条文补录1201.lean#L143) · [第 35 条 · 罚款区间](条文补录001.lean#L1106) · [第 36 条 · 罚款区间](条文补录001.lean#L1119) · [第 37 条 · 罚款区间](条文补录001.lean#L1132) · [第 38 条 · 罚款区间](条文补录001.lean#L1145) · [第 39 条 · 罚款区间](条文补录001.lean#L1158) · [第 40 条 · 罚款区间](条文补录001.lean#L1171) · [第 41 条 · 罚款区间](条文补录001.lean#L1184) · [第 42 条 · 罚款区间](条文补录001.lean#L1197) · [第 43 条 · 罚款区间](条文补录001.lean#L1210) |
| [宿迁市扬尘污染防治条例](原文/宿迁市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L541) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 11 条 · 分项义务](条文补录301.lean#L557) · [第 12 条 · 分项义务](条文补录301.lean#L575) · [第 17 条 · 分项义务](条文补录301.lean#L594) · [第 19 条 · 分项义务](条文补录301.lean#L614) · [第 21 条 · 直接负责事项](条文补录801.lean#L161) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 23 条 · 并列两项任务](条文补录1101.lean#L273) · [第 24 条 · 义务](行为规范001.lean#L355) · [第 25 条 · 阶段义务](条文补录501.lean#L145) · [第 26 条 · 义务](行为规范001.lean#L359) · [第 27 条 · 义务](行为规范001.lean#L363) · [第 28 条 · 法律法规转致](条文补录1001.lean#L234) · [第 29 条 · 罚款区间](条文补录001.lean#L1223) · [第 30 条 · 罚款区间](数值规则.lean#L193) · [第 31 条 · 罚款区间](条文补录001.lean#L1236) · [第 32 条 · 罚款区间](条文补录001.lean#L1255) · [第 33 条 · 罚款区间](条文补录001.lean#L1268) · [第 34 条 · 罚款区间](条文补录001.lean#L1281) · [第 35 条 · 罚款区间](条文补录001.lean#L1294) · [第 36 条 · 罚款区间](条文补录001.lean#L1307) |
| [宿迁市文明行为促进条例](原文/宿迁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L632) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L370) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 13 条 · 禁止行为](条文补录001.lean#L1320) · [第 14 条 · 禁止行为](条文补录001.lean#L1341) · [第 15 条 · 禁止行为](条文补录001.lean#L1364) · [第 17 条 · 禁止行为](条文补录001.lean#L1384) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 19 条 · 义务](行为规范001.lean#L374) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 23 条 · 义务](行为规范001.lean#L378) · [第 24 条 · 义务](行为规范001.lean#L382) · [第 25 条 · 办理程度核对](条文补录2501.lean#L104) · [第 26 条 · 义务](行为规范001.lean#L386) · [第 27 条 · 义务](行为规范001.lean#L390) · [第 28 条 · 义务](行为规范001.lean#L394) · [第 29 条 · 义务](行为规范001.lean#L398) · [第 30 条 · 义务](行为规范001.lean#L402) · [第 31 条 · 义务](行为规范001.lean#L406) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 36 条 · 及时办理](条文补录1201.lean#L156) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 38 条 · 罚款区间](条文补录001.lean#L1402) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 40 条 · 罚款区间](条文补录001.lean#L1416) · [第 41 条 · 罚款区间](数值规则.lean#L206) · [第 43 条 · 法律法规转致](条文补录1001.lean#L273) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L299) |
| [宿迁市旅游促进条例](原文/宿迁市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L648) · [第 4 条 · 并列两项任务](条文补录1101.lean#L286) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 加强工作](条文补录1701.lean#L168) · [第 8 条 · 会同办理](条文补录1201.lean#L169) · [第 9 条 · 义务](行为规范001.lean#L413) · [第 10 条 · 义务](行为规范001.lean#L417) · [第 11 条 · 义务](行为规范001.lean#L421) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L103) · [第 13 条 · 办理程度核对](条文补录2501.lean#L117) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 并列四项任务](条文补录1101.lean#L299) · [第 18 条 · 鼓励事项](条文补录1501.lean#L166) · [第 19 条 · 鼓励事项](条文补录1501.lean#L180) · [第 20 条 · 鼓励事项](条文补录1501.lean#L194) · [第 21 条 · 分句条件义务](条文补录601.lean#L209) · [第 22 条 · 并列三项任务](条文补录1101.lean#L312) · [第 23 条 · 鼓励事项](条文补录1501.lean#L208) · [第 24 条 · 并列两项任务](条文补录1101.lean#L325) · [第 25 条 · 并列义务](条文补录401.lean#L353) · [第 26 条 · 会同办理](条文补录1201.lean#L182) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 28 条 · 鼓励事项](条文补录1501.lean#L222) · [第 30 条 · 义务](行为规范001.lean#L425) · [第 31 条 · 并列三项任务](条文补录1101.lean#L338) · [第 32 条 · 分句条件义务](条文补录601.lean#L222) · [第 33 条 · 义务](行为规范001.lean#L429) · [第 34 条 · 并列三项任务](条文补录1101.lean#L351) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 36 条 · 义务](行为规范001.lean#L433) · [第 37 条 · 会同办理](条文补录1201.lean#L195) · [第 38 条 · 义务](行为规范001.lean#L437) · [第 40 条 · 义务](行为规范001.lean#L441) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 44 条 · 并列三项任务](条文补录1101.lean#L364) · [第 45 条 · 法律法规转致](条文补录1001.lean#L312) · [第 46 条 · 罚款区间](条文补录001.lean#L1432) · [第 47 条 · 罚款区间](条文补录001.lean#L1447) · [第 48 条 · 罚款区间](数值规则.lean#L220) |
| [宿迁市洋河双沟酒产区地下水保护条例](原文/宿迁市洋河双沟酒产区地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103) | 35 | [第 4 条 · 义务](行为规范001.lean#L448) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 7 条 · 加强工作](条文补录1701.lean#L181) · [第 9 条 · 条件义务](条文补录401.lean#L366) · [第 11 条 · 阶段义务](条文补录501.lean#L171) · [第 12 条 · 条件义务](条文补录401.lean#L379) · [第 15 条 · 条件禁止](条文补录401.lean#L392) · [第 17 条 · 义务](行为规范001.lean#L452) · [第 18 条 · 鼓励事项](条文补录1501.lean#L236) · [第 20 条 · 义务](行为规范001.lean#L456) · [第 22 条 · 明示途径核对](条文补录2701.lean#L116) · [第 23 条 · 义务](行为规范001.lean#L460) · [第 24 条 · 义务](行为规范001.lean#L464) · [第 29 条 · 罚款区间](条文补录001.lean#L1460) · [第 30 条 · 罚款区间](条文补录001.lean#L1473) · [第 31 条 · 罚款区间](数值规则.lean#L233) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 33 条 · 法律法规转致](条文补录1001.lean#L338) |
| [宿迁市海绵城市条例](原文/宿迁市海绵城市条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979) | 37 | [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L129) · [第 11 条 · 清单义务适用](条文补录2001.lean#L97) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 15 条 · 并列义务](条文补录401.lean#L405) · [第 17 条 · 义务](行为规范001.lean#L47) · [第 18 条 · 义务](行为规范001.lean#L51) · [第 19 条 · 条件禁止](条文补录401.lean#L418) · [第 21 条 · 义务](行为规范001.lean#L55) · [第 22 条 · 办理管理主体](条文补录2201.lean#L90) · [第 23 条 · 分项义务](条文补录301.lean#L664) · [第 24 条 · 义务](行为规范001.lean#L59) · [第 25 条 · 禁止](行为规范001.lean#L63) · [第 26 条 · 清单职责适用](条文补录2001.lean#L111) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 28 条 · 义务](行为规范001.lean#L67) · [第 29 条 · 义务](行为规范001.lean#L71) · [第 30 条 · 义务](行为规范001.lean#L75) · [第 31 条 · 义务](行为规范001.lean#L79) · [第 34 条 · 法律法规转致](条文补录1001.lean#L351) |
| [宿迁市消防条例](原文/宿迁市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456) | 52 | [第 4 条 · 分项义务](条文补录301.lean#L685) · [第 8 条 · 义务](行为规范001.lean#L471) · [第 9 条 · 普遍义务](条文补录701.lean#L105) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 13 条 · 并列义务](条文补录401.lean#L431) · [第 14 条 · 阶段义务](条文补录501.lean#L184) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 23 条 · 清单义务适用](条文补录2001.lean#L125) · [第 29 条 · 清单义务适用](条文补录2001.lean#L139) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 33 条 · 数量下限](条文补录101.lean#L271) · [第 34 条 · 并列两项任务](条文补录1101.lean#L377) · [第 35 条 · 义务](行为规范001.lean#L475) · [第 36 条 · 鼓励事项](条文补录1501.lean#L250) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 38 条 · 分项禁止](条文补录301.lean#L706) · [第 39 条 · 义务](行为规范001.lean#L479) · [第 40 条 · 条件义务](条文补录401.lean#L444) · [第 43 条 · 条件义务](条文补录401.lean#L457) · [第 45 条 · 分句条件义务](条文补录601.lean#L261) · [第 46 条 · 义务](行为规范001.lean#L483) · [第 48 条 · 法律法规转致](条文补录1001.lean#L364) · [第 49 条 · 罚款区间](数值规则.lean#L246) · [第 50 条 · 罚款区间](条文补录001.lean#L1486) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 52 条 · 施行日](条文补录001.lean#L1499) |
| [宿迁市湿地保护条例](原文/宿迁市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3) | 33 | [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 义务](行为规范001.lean#L490) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 11 条 · 义务](行为规范001.lean#L494) · [第 14 条 · 普遍禁止](条文补录701.lean#L118) · [第 15 条 · 工作日数余量](条文补录001.lean#L1512) · [第 16 条 · 数量上限](条文补录101.lean#L283) · [第 17 条 · 主体许可行为](条文补录901.lean#L116) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 19 条 · 义务](行为规范001.lean#L498) · [第 20 条 · 义务](行为规范001.lean#L502) · [第 21 条 · 义务](行为规范001.lean#L506) · [第 22 条 · 阶段义务](条文补录501.lean#L197) · [第 23 条 · 制定编制主体](条文补录2201.lean#L103) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 26 条 · 义务](行为规范001.lean#L510) · [第 27 条 · 义务](行为规范001.lean#L514) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 30 条 · 法律法规转致](条文补录1001.lean#L390) · [第 31 条 · 罚款区间](条文补录001.lean#L1528) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L403) · [33](施行日期.lean#L1) |
| [宿迁市生活垃圾分类管理条例](原文/宿迁市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L730) · [第 4 条 · 主体许可行为](条文补录901.lean#L129) · [第 6 条 · 鼓励事项](条文补录1501.lean#L278) · [第 7 条 · 直接负责事项](条文补录801.lean#L236) · [第 8 条 · 义务](行为规范001.lean#L521) · [第 9 条 · 支持事项](条文补录1501.lean#L292) · [第 10 条 · 义务](行为规范001.lean#L525) · [第 12 条 · 义务](行为规范001.lean#L529) · [第 13 条 · 并列义务](条文补录401.lean#L470) · [第 14 条 · 分句条件义务](条文补录601.lean#L287) · [第 15 条 · 禁止](行为规范001.lean#L533) · [第 16 条 · 并列两项任务](条文补录1101.lean#L390) · [第 18 条 · 适应关系核对](条文补录2701.lean#L142) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 21 条 · 义务](行为规范001.lean#L537) · [第 22 条 · 义务](行为规范001.lean#L541) · [第 25 条 · 分项义务](条文补录301.lean#L746) · [第 29 条 · 分项义务](条文补录301.lean#L769) · [第 30 条 · 条件义务](条文补录401.lean#L483) · [第 31 条 · 义务](行为规范001.lean#L545) · [第 32 条 · 鼓励事项](条文补录1501.lean#L306) · [第 33 条 · 加强工作](条文补录1701.lean#L194) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 35 条 · 义务](行为规范001.lean#L549) · [第 36 条 · 义务](行为规范001.lean#L553) · [第 38 条 · 主体权利行使](条文补录901.lean#L142) · [第 40 条 · 罚款区间](条文补录001.lean#L1541) · [第 41 条 · 罚款区间](条文补录001.lean#L1554) · [第 42 条 · 罚款区间](条文补录001.lean#L1567) · [第 43 条 · 罚款区间](数值规则.lean#L259) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L416) |
