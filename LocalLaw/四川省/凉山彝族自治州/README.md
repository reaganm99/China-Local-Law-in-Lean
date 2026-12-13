# 凉山彝族自治州地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **468 条**，0 件条数待核。已开始 11 件，含 278 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [凉山彝族自治州中医药保护条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38)

索引公布日 2022-12-07，施行日 2023-02-01。

> 第四条　自治州、县（市）人民政府应当为中医药保护发展提供政策支持和条件保障，将中医药保护发展纳入国民经济和社会发展规划，完善中医药保护发展领导机制，协调解决中医药保护发展中的问题。设立中医药发展专项资金，用于中医药事业传承、创新、发展。

[第 4 条 · 专项资金用途 · 查看 Lean 形式化](凉山彝族自治州中医药保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金用途。以枚举表示支出用途，传承、创新、发展皆属专项资金所列用途。 -/
inductive FundPurpose where
  | preservation | innovation | development | unrelated
  deriving DecidableEq

def coveredFundPurpose : FundPurpose → Bool
  | .preservation | .innovation | .development => true
  | .unrelated => false

theorem preservationIsCovered : coveredFundPurpose .preservation = true := rfl

example : coveredFundPurpose .innovation = true := rfl
example : coveredFundPurpose .unrelated = false := rfl
```

</details>

> 第十九条　合并、撤销政府举办的中医医疗机构或者改变其性质的，应当征求上一级人民政府中医药主管部门意见，并向省人民政府中医药主管部门报告。

[第 19 条 · 政府举办机构调整手续 · 查看 Lean 形式化](凉山彝族自治州中医药保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府举办机构调整手续。政府举办的中医医疗机构发生合并、撤销或性质改变时，核对是否已征求上一级主管部门意见并向省级主管部门报告。 -/
inductive InstitutionChange where
  | merge | close | changeNature | other

def changeProceduresMet (governmentRun : Bool) (change : InstitutionChange)
    (consultedNextLevel reportedToProvince : Bool) : Bool :=
  match change with
  | .merge | .close | .changeNature =>
    !governmentRun || (consultedNextLevel && reportedToProvince)
  | .other => true

theorem reportAloneInsufficientForClosure :
    changeProceduresMet true .close false true = false := rfl

example : changeProceduresMet true .merge true true = true := rfl
example : changeProceduresMet true .changeNature true false = false := rfl
```

</details>

### [凉山彝族自治州优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51)

索引公布日 2025-09-30，施行日 2025-11-01。

> 第十四条　自治州、县（市）人民政府及其有关部门不得向市场主体作出违法违规的优惠政策承诺。
> 向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。

[第 14 条 · 依法作出的承诺和依法订立的合同因公共利益需要变更的程序 · 查看 Lean 形式化](凉山彝族自治州优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法作出的承诺和依法订立的合同因公共利益需要变更的程序。国家利益或社会公共利益所需变更须遵循法定权限和程序，并补偿由此造成的损失。 -/
def publicInterestChangeCompliant (nationalInterest socialPublicInterest lawfulAuthority lawfulProcedure sufferedLoss compensated : Bool) : Bool :=
  (nationalInterest || socialPublicInterest) && lawfulAuthority && lawfulProcedure &&
    (!sufferedLoss || compensated)

theorem lossRequiresCompensation (n s a p c : Bool)
    (h : publicInterestChangeCompliant n s a p true c = true) : c = true := by
  cases c <;> simp [publicInterestChangeCompliant] at h ⊢

example : publicInterestChangeCompliant false true true true true true = true := by decide
example : publicInterestChangeCompliant true false true true true false = false := by decide
```

</details>

> 第二十八条　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
> 在优化营商环境探索创新中出现失误偏差或者未能实现预期目标，但未违反法律、法规的强制性规定，符合国家、省、自治州发展改革方向，且勤勉尽责、未谋取私利的，可以予以免责或者减轻责任。

[第 28 条 · 优化营商环境探索创新失误偏差或未能实现预期目标的免责或减责条件 · 查看 Lean 形式化](凉山彝族自治州优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优化营商环境探索创新失误偏差或未能实现预期目标的免责或减责条件。同时满足未违反强制性规定、符合发展改革方向、勤勉尽责且未谋取私利时，可以免责或减轻责任。 -/
def explorationReliefAvailable (errorDeviation missedGoal violatedMandatoryRule
    meetsReformDirection diligent soughtPrivateGain : Bool) : Bool :=
  (errorDeviation || missedGoal) && !violatedMandatoryRule &&
    meetsReformDirection && diligent && !soughtPrivateGain

theorem privateGainDisqualifiesRelief (e m v r d : Bool) :
    explorationReliefAvailable e m v r d true = false := by
  simp [explorationReliefAvailable]

example : explorationReliefAvailable false true false true true false = true := by decide
example : explorationReliefAvailable true false true true true false = false := by decide
```

</details>

### [凉山彝族自治州城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二十二条　经县（市）人民政府批准，街道办事处、镇人民政府可以在相关主管部门指导下设置早市、夜市、摊区、临时农副产品市场和便民服务点等。
> 临时摊点经营者应当在规定的地点、时间内经营，保持摊点场地整洁、有序，收市时应当将垃圾、污渍清理干净。
> 临时饮食摊点应当配置垃圾收集容器，采取铺设防渗漏垫等有效措施，防止油污、污水和垃圾污染地面。

[第 22 条 · 临时摊点与临时饮食摊点 · 查看 Lean 形式化](凉山彝族自治州城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时摊点与临时饮食摊点。临时摊点须按指定地点和时间经营、保持整洁有序，收市时清理垃圾污渍；饮食摊点另须设置垃圾容器并采取有效防污染措施。 -/
def stallComplies (place time orderly closing cleaned food container protection : Bool) : Bool :=
  place && time && orderly && (!closing || cleaned) && (!food || (container && protection))

theorem foodStallRequiresBothSafeguards (container protection : Bool) :
    stallComplies true true true true true true container protection =
      (container && protection) := by
  rfl

example : stallComplies true true true false false false false false = true := by decide
example : stallComplies true true true true true true true false = false := by decide
example : stallComplies true true true true false false false false = false := by decide
```

</details>

> 第四十五条　从事城市生活垃圾经营性清扫、收集、运输、处置的企业需停业、歇业的，应当提前半年向所在地县（市）住房城乡建设或者其他城市市容和环境卫生主管部门报告，经同意后方可停业或者歇业。

[第 45 条 · 城市生活垃圾经营性服务企业停业或歇业 · 查看 Lean 形式化](凉山彝族自治州城市市容和环境卫生管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市生活垃圾经营性服务企业停业或歇业。按向所在地主管部门报告的提前月数核查半年门槛，并核查主管部门是否同意。 -/
def suspensionConditions (monthsInAdvance : Nat) (localReport approved : Bool) : Prop :=
  6 ≤ monthsInAdvance ∧ localReport = true ∧ approved = true

theorem approvalRequiredAfterTimelyReport {months : Nat} (timely : 6 ≤ months) (approved : Bool) :
    suspensionConditions months true approved ↔ approved = true := by
  constructor
  · intro conditions
    exact conditions.2.2
  · intro consent
    exact ⟨timely, rfl, consent⟩

example : suspensionConditions 6 true true := by unfold suspensionConditions; decide
example : ¬ suspensionConditions 5 true true := by unfold suspensionConditions; decide
example : ¬ suspensionConditions 8 true false := by unfold suspensionConditions; decide
```

</details>

### [凉山彝族自治州安宁河流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75)

索引公布日 2023-09-28，施行日 2023-11-01。

> 第十九条　河道采砂应当依法取得安宁河流域县级以上地方人民政府水行政主管部门的许可。
> 安宁河流域县级以上地方人民政府依法划定禁止采砂区和禁止采砂期并由同级人民政府水行政主管部门定期公告，禁止在安宁河流域禁止采砂区和禁止采砂期从事采砂活动。

[第 19 条 · 安宁河流域河道采砂 · 查看 Lean 形式化](凉山彝族自治州安宁河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安宁河流域河道采砂。抽象许可、禁采区和禁采期三项限制。 -/
def satisfiesExtractionRestrictions
    (licensed inClosedArea inClosedSeason : Bool) : Bool :=
  licensed && !inClosedArea && !inClosedSeason

theorem closedSeasonBarsLicensedExtraction (inClosedArea : Bool) :
    satisfiesExtractionRestrictions true inClosedArea true = false := by
  cases inClosedArea <;> rfl

example : satisfiesExtractionRestrictions true false false = true := rfl
example : satisfiesExtractionRestrictions true true false = false := rfl
example : satisfiesExtractionRestrictions false false false = false := rfl
```

</details>

> 第三十七条　安宁河流域县级以上地方人民政府应当将地质灾害防治工作纳入国民经济和社会发展规划，保障地质灾害防治经费。
> 在安宁河流域地质灾害易发区内进行工程建设，应当在可行性研究阶段进行地质灾害危险性评估，并将评估结果作为可行性研究报告的组成部分；可行性研究报告未包含地质灾害危险性评估结果的，不得批准其可行性研究报告。

[第 37 条 · 安宁河流域地质灾害易发区的工程建设可行性研究报告 · 查看 Lean 形式化](凉山彝族自治州安宁河流域保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安宁河流域地质灾害易发区的工程建设可行性研究报告。报告审批受易发区内工程报告是否包含地质灾害危险性评估结果的限制。 -/
def approvalBarredByMissingAssessment
    (inHazardProneArea includesAssessmentResults : Bool) : Bool :=
  inHazardProneArea && !includesAssessmentResults

theorem missingAssessmentBarsApproval (includesAssessmentResults : Bool) :
    approvalBarredByMissingAssessment true includesAssessmentResults =
      !includesAssessmentResults := by
  cases includesAssessmentResults <;> rfl

example : approvalBarredByMissingAssessment true false = true := rfl
example : approvalBarredByMissingAssessment true true = false := rfl
example : approvalBarredByMissingAssessment false false = false := rfl
```

</details>

### [凉山彝族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十八条　弘扬见义勇为精神，鼓励和支持公民参与与自身能力相适应的见义勇为。按照相关规定表彰和奖励见义勇为人员，保护其合法权益，为其提供法律援助。
> 因见义勇为受到人身伤害，确有困难需要救助的，应当按照有关规定给予救助。

[第 18 条 · 第二款见义勇为救助 · 查看 Lean 形式化](凉山彝族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款见义勇为救助。见义勇为导致人身伤害且确有困难需要救助时，按有关规定给予救助 -/
def braveActAid (injuredFromBraveAct needsAidDueToHardship : Bool) : Bool :=
  injuredFromBraveAct && needsAidDueToHardship

theorem aid_requires_injury_from_brave_act (hardship : Bool) :
    braveActAid false hardship = false := rfl

example : braveActAid true true = true := rfl
example : braveActAid true false = false := rfl
```

</details>

> 第十九条　自治州、县（市）人民政府有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为。对举报人、投诉人的身份信息等应当予以保密。
> 任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻，对不履行文明行为促进工作职责或者不听劝阻的情况可以向有关部门投诉、举报。

[第 19 条 · 第二款投诉举报 · 查看 Lean 形式化](凉山彝族自治州文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款投诉举报。未履行文明行为促进工作职责或不听劝阻时，可以向有关部门投诉、举报 -/
def mayComplain (failedDuty ignoredDiscouragement : Bool) : Bool :=
  failedDuty || ignoredDiscouragement

theorem duty_failure_suffices_for_complaint (ignoredDiscouragement : Bool) :
    mayComplain true ignoredDiscouragement = true := rfl

example : mayComplain false true = true := rfl
example : mayComplain false false = false := rfl
```

</details>

### [凉山彝族自治州森林草原防灭火条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b3408dbb24b3)

索引公布日 2021-01-28，施行日 2021-02-01。

> 第五条　自治州、县（市）人民政府应当将森林草原防灭火基础设施建设纳入国民经济和社会发展规划及年度工作计划，将森林草原火灾预防、扑救、装备和队伍建设等防灭火经费列入本级预算。
> 自治州、县（市）人民政府应当利用地理信息技术、大数据、智能识别监控等现代科技手段，加强森林草原防灭火实用技术推广应用，实现人防、物防和技防相结合。结合实际，建立森林草原防灭火社会投入机制。

[第 5 条 · 自治州、县（市）人民政府的规划和预算义务 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府的规划和预算义务。防灭火基础设施建设须同时纳入发展规划和年度工作计划，所列经费须列入本级预算。 -/
def article5PlanningAndBudget (developmentPlan annualPlan localBudget : Bool) : Prop :=
  developmentPlan = true ∧ annualPlan = true ∧ localBudget = true

theorem article5_planning_and_budget (developmentPlan annualPlan localBudget : Bool) :
    article5PlanningAndBudget developmentPlan annualPlan localBudget ↔
      (developmentPlan && annualPlan && localBudget) = true := by
  cases developmentPlan <;> cases annualPlan <;> cases localBudget <;>
    simp [article5PlanningAndBudget]

example : article5PlanningAndBudget true true true := by
  unfold article5PlanningAndBudget
  decide

example : ¬ article5PlanningAndBudget true false true := by
  unfold article5PlanningAndBudget
  decide
```

</details>

> 第七条　任何单位和个人有预防森林草原火灾、报告火情、提供火灾案件线索的义务。
> 县（市）人民政府应当建立有奖举报制度。
> 自治州、县（市）人民政府应当按照国家有关规定，对森林草原防灭火工作有突出贡献的单位和个人给予表彰或者奖励。

[第 7 条 · 自治州、县（市）人民政府对突出贡献的单位和个人的激励 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府对突出贡献的单位和个人的激励。存在突出贡献时，按国家有关规定以表彰或者奖励落实激励义务。 -/
def article7Recognition (outstandingContribution commended rewarded : Bool) : Prop :=
  outstandingContribution = true → commended = true ∨ rewarded = true

theorem article7_outstanding_contribution_requires_recognition (commended rewarded : Bool) :
    ¬ article7Recognition true commended rewarded ↔
      commended = false ∧ rewarded = false := by
  cases commended <;> cases rewarded <;>
    simp [article7Recognition]

example : article7Recognition true false true := by
  simp [article7Recognition]

example : ¬ article7Recognition true false false := by
  simp [article7Recognition]
```

</details>

### [凉山彝族自治州电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8)

索引公布日 2026-09-29，施行日 2026-12-01。

> 第六条　鼓励单位和个人投诉和举报与电动自行车有关的违法违规行为；有关部门应当向社会公布接受投诉举报的方式，对受理的投诉举报及时调查处理。

[第 6 条 · 投诉举报办理 · 查看 Lean 形式化](凉山彝族自治州电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报办理。公众投诉举报受理后，有关部门应当及时调查处理，同时应向社会公布受理方式。 -/
def complaintDutiesMet (channelsPublished accepted timelyHandling : Bool) : Bool :=
  channelsPublished && (!accepted || timelyHandling)

theorem acceptedComplaintNeedsTimelyHandling (channelsPublished : Bool) :
    complaintDutiesMet channelsPublished true false = false := by
  cases channelsPublished <;> decide

example : complaintDutiesMet true true true = true := by decide
example : complaintDutiesMet false false false = false := by decide
```

</details>

> 第十三条　自治州、县（市）人民政府应当统筹推进非机动车道建设。
> 新建、改建、扩建城市道路应当结合道路条件、通行需要，按照规范要求同步规划、配套建设非机动车道，完善标志标线和信号灯。

[第 13 条 · 城市道路配套建设 · 查看 Lean 形式化](凉山彝族自治州电动自行车管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路配套建设。新建、改建、扩建城市道路时，结合道路条件和通行需要，按规范同步规划和配套建设非机动车道，并完善标志标线和信号灯。 -/
def roadProjectLaneDutiesMet
    (coveredUrbanRoadProject plannedToStandard consideringRoadAndTravelNeeds
      laneBuilt signsAndMarkingsImproved signalsImproved : Bool) : Bool :=
  !coveredUrbanRoadProject ||
    (plannedToStandard && consideringRoadAndTravelNeeds && laneBuilt &&
      signsAndMarkingsImproved && signalsImproved)

theorem planningWithoutLaneConstructionInsufficient :
    roadProjectLaneDutiesMet true true true false true true = false := by decide

example : roadProjectLaneDutiesMet true true true true true true = true := by decide
example : roadProjectLaneDutiesMet true true true true false true = false := by decide
```

</details>

> 第三十二条　本条例自2026年12月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [凉山彝族自治州立法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa)

按索引 2017-06-16 公布版本，2017-06-16 施行。

> 第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会法制工作委员会应当将法规草案发送相关领域的人大代表、县市人民代表大会常务委员会以及有关部门、组织和专家征求意见。

[第 35 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](凉山彝族自治州立法条例.lean#L13)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [凉山彝族自治州中医药保护条例](原文/凉山彝族自治州中医药保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38) | 29 | [4](凉山彝族自治州中医药保护条例.lean#L11) · [19](凉山彝族自治州中医药保护条例.lean#L29) |
| [凉山彝族自治州优化营商环境条例](原文/凉山彝族自治州优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14028.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 5 条 · 转引依据与办理记录](条文补录14016.lean#L10) · [第 6 条 · 限定方式与履行义务](条文补录14028.lean#L28) · [第 7 条 · 同句分段核对义务与义务](条文补录14020.lean#L12) · [第 8 条 · 触发事实下的义务记录](条文补录14011.lean#L13) · [第 9 条 · 指定主体实际经办的核对](条文补录14017.lean#L10) · [第 10 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 12 条 · 转引依据与办理记录](条文补录14016.lean#L26) · [第 13 条 · 适用语境与履行义务](条文补录14028.lean#L45) · [14](凉山彝族自治州优化营商环境条例.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14028.lean#L62) · [第 16 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [第 17 条 · 正向行为及其限定核对](条文补录14025.lean#L12) · [第 18 条 · 机构身份与禁止事项记录](条文补录14019.lean#L10) · [第 19 条 · 同句分段核对义务与义务](条文补录14020.lean#L30) · [第 20 条 · 机构身份与应办事项记录](条文补录14019.lean#L28) · [第 21 条 · 按项核对办理要求](条文补录14013.lean#L12) · [第 23 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 24 条 · 同一义务下的连续要求记录](条文补录14001.lean#L79) · [第 25 条 · 主语或事项与履行记录](条文补录14008.lean#L12) · [第 26 条 · 适用语境与履行义务](条文补录14028.lean#L79) · [第 27 条 · 同句分段核对义务与可选行为](条文补录14020.lean#L48) · [28](凉山彝族自治州优化营商环境条例.lean#L28) · [第 29 条 · 施行日](条文补录14201.lean#L14) |
| [凉山彝族自治州城市市容和环境卫生管理条例](原文/凉山彝族自治州城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L29) · [第 2 条 · 适用语境与选择办理](条文补录14028.lean#L96) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14015.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录14017.lean#L27) · [第 6 条 · 适用语境与履行义务](条文补录14028.lean#L113) · [第 7 条 · 适用语境与履行义务](条文补录14028.lean#L130) · [第 8 条 · 机构身份与应办事项记录](条文补录14019.lean#L46) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L64) · [第 10 条 · 指定主体实际经办的核对](条文补录14017.lean#L44) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L82) · [第 14 条 · 同句分段核对可选行为与可选行为](条文补录14020.lean#L66) · [第 15 条 · 同句分段核对义务与可选行为](条文补录14020.lean#L84) · [第 16 条 · 适用语境与禁止行为](条文补录14028.lean#L147) · [第 17 条 · 主语或事项与履行记录](条文补录14008.lean#L30) · [第 18 条 · 同一义务下的连续要求记录](条文补录14001.lean#L96) · [第 19 条 · 指定事件之后的办理记录](条文补录14012.lean#L10) · [第 20 条 · 同句分段核对义务与禁止](条文补录14020.lean#L102) · [第 21 条 · 机构身份与应办事项记录](条文补录14019.lean#L100) · [22](凉山彝族自治州城市市容和环境卫生管理条例.lean#L11) · [第 23 条 · 同句分段核对义务与禁止](条文补录14020.lean#L120) · [第 24 条 · 同句分段核对可选行为与禁止](条文补录14020.lean#L138) · [第 25 条 · 主语或事项与履行记录](条文补录14008.lean#L48) · [第 26 条 · 机构身份与应办事项记录](条文补录14019.lean#L118) · [第 27 条 · 适用语境与履行义务](条文补录14028.lean#L164) · [第 28 条 · 同句分段核对义务与禁止](条文补录14020.lean#L156) · [第 29 条 · 适用语境与履行义务](条文补录14028.lean#L181) · [第 30 条 · 条件与行为同案核对](条文补录14018.lean#L11) · [第 31 条 · 选项中的两项关联记录](条文补录14014.lean#L12) · [第 32 条 · 适用语境与履行义务](条文补录14028.lean#L198) · [第 33 条 · 义务和禁令分句分别核对](条文补录14029.lean#L12) · [第 35 条 · 触发事实下的义务记录](条文补录14011.lean#L30) · [第 36 条 · 同句分段核对义务与义务](条文补录14020.lean#L174) · [第 37 条 · 完整前件与禁止分支](条文补录14005.lean#L11) · [第 38 条 · 适用语境与禁止行为](条文补录14028.lean#L215) · [第 39 条 · 指定主体实际经办的核对](条文补录14017.lean#L61) · [第 40 条 · 指定主体实际经办的核对](条文补录14017.lean#L78) · [第 41 条 · 指定主体实际经办的核对](条文补录14017.lean#L95) · [第 42 条 · 机构身份与应办事项记录](条文补录14019.lean#L136) · [第 44 条 · 义务和禁令分句分别核对](条文补录14029.lean#L28) · [45](凉山彝族自治州城市市容和环境卫生管理条例.lean#L30) · [第 46 条 · 机构身份与应办事项记录](条文补录14019.lean#L154) · [第 47 条 · 机构身份与应办事项记录](条文补录14019.lean#L172) · [第 48 条 · 机构身份与应办事项记录](条文补录14019.lean#L190) · [第 49 条 · 同一义务下的连续要求记录](条文补录14001.lean#L113) · [第 50 条 · 按项核对可选方式](条文补录14013.lean#L29) · [第 53 条 · 适用语境与选择办理](条文补录14028.lean#L232) · [第 54 条 · 两处明示条件及对应事项核对](条文补录14004.lean#L12) · [第 55 条 · 完整前件与适用依据分支](条文补录14005.lean#L28) · [第 57 条 · 责令事项及前提核对](条文补录14006.lean#L11) · [第 58 条 · 责令事项及前提核对](条文补录14006.lean#L29) · [第 59 条 · 转引依据与办理记录](条文补录14016.lean#L42) · [第 60 条 · 施行日](条文补录14201.lean#L28) |
| [凉山彝族自治州安宁河流域保护条例](原文/凉山彝族自治州安宁河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75) | 70 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L47) · [第 2 条 · 完整前件与适用依据分支](条文补录14005.lean#L45) · [第 3 条 · 主语或事项与履行记录](条文补录14008.lean#L66) · [第 4 条 · 同一义务下的连续要求记录](条文补录14001.lean#L130) · [第 5 条 · 指定主体实际经办的核对](条文补录14017.lean#L112) · [第 7 条 · 机构身份与应办事项记录](条文补录14019.lean#L208) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L226) · [第 10 条 · 转引依据与办理记录](条文补录14016.lean#L58) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L244) · [第 12 条 · 机构身份与应办事项记录](条文补录14019.lean#L262) · [第 13 条 · 适用语境与履行义务](条文补录14028.lean#L249) · [第 14 条 · 机构身份与应办事项记录](条文补录14019.lean#L280) · [第 15 条 · 机构身份与应办事项记录](条文补录14019.lean#L298) · [第 16 条 · 适用语境与履行义务](条文补录14028.lean#L266) · [第 17 条 · 机构身份与应办事项记录](条文补录14019.lean#L316) · [第 18 条 · 应为事项正反记录核对](条文补录14003.lean#L12) · [19](凉山彝族自治州安宁河流域保护条例.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14019.lean#L334) · [第 22 条 · 适用语境与履行义务](条文补录14028.lean#L283) · [第 23 条 · 机构身份与应办事项记录](条文补录14019.lean#L352) · [第 24 条 · 机构身份与应办事项记录](条文补录14019.lean#L370) · [第 25 条 · 机构身份与应办事项记录](条文补录14019.lean#L388) · [第 27 条 · 指定主体实际经办的核对](条文补录14017.lean#L129) · [第 28 条 · 同句分段核对义务与义务](条文补录14020.lean#L192) · [第 29 条 · 机构身份与应办事项记录](条文补录14019.lean#L406) · [第 30 条 · 机构身份与应办事项记录](条文补录14019.lean#L424) · [第 32 条 · 机构身份与应办事项记录](条文补录14019.lean#L442) · [第 33 条 · 同一义务下的连续要求记录](条文补录14001.lean#L147) · [第 36 条 · 机构身份与应办事项记录](条文补录14019.lean#L460) · [37](凉山彝族自治州安宁河流域保护条例.lean#L29) · [第 38 条 · 加强工作力度核对](条文补录14022.lean#L13) · [第 40 条 · 机构身份与应办事项记录](条文补录14019.lean#L478) · [第 41 条 · 机构身份与应办事项记录](条文补录14019.lean#L496) · [第 42 条 · 完整前件与指定办理分支](条文补录14005.lean#L62) · [第 43 条 · 机构身份与应办事项记录](条文补录14019.lean#L514) · [第 44 条 · 义务履行逐份记录核对](条文补录14026.lean#L12) · [第 45 条 · 机构身份与应办事项记录](条文补录14019.lean#L532) · [第 46 条 · 机构身份与应办事项记录](条文补录14019.lean#L550) · [第 47 条 · 机构身份与应办事项记录](条文补录14019.lean#L568) · [第 48 条 · 机构身份与应办事项记录](条文补录14019.lean#L586) · [第 49 条 · 机构身份与应办事项记录](条文补录14019.lean#L604) · [第 51 条 · 指定主体实际经办的核对](条文补录14017.lean#L146) · [第 52 条 · 适用语境与履行义务](条文补录14028.lean#L300) · [第 53 条 · 机构身份与应办事项记录](条文补录14019.lean#L622) · [第 54 条 · 机构身份与应办事项记录](条文补录14019.lean#L640) · [第 55 条 · 机构身份与应办事项记录](条文补录14019.lean#L658) · [第 56 条 · 适用语境与履行义务](条文补录14028.lean#L317) · [第 57 条 · 机构身份与应办事项记录](条文补录14019.lean#L676) · [第 58 条 · 两项政策用词核对](条文补录14024.lean#L10) · [第 59 条 · 机构身份与应办事项记录](条文补录14019.lean#L694) · [第 60 条 · 适用语境与履行义务](条文补录14028.lean#L334) · [第 61 条 · 工作措施与目标分列核对](条文补录14023.lean#L12) · [第 62 条 · 适用语境与履行义务](条文补录14028.lean#L351) · [第 63 条 · 适用语境与履行义务](条文补录14028.lean#L368) · [第 67 条 · 处理依据转引核对](条文补录14006.lean#L47) · [第 68 条 · 责令事项及前提核对](条文补录14006.lean#L65) · [第 69 条 · 责令事项及前提核对](条文补录14006.lean#L83) · [第 70 条 · 施行日](条文补录14201.lean#L42) |
| [凉山彝族自治州文明行为促进条例](原文/凉山彝族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L26) · [第 3 条 · 协同原则与两端核对](条文补录14021.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录14019.lean#L712) · [第 5 条 · 机构身份与应办事项记录](条文补录14019.lean#L730) · [第 6 条 · 适用语境与履行义务](条文补录14028.lean#L385) · [第 7 条 · 同一义务下的连续要求记录](条文补录14001.lean#L164) · [第 13 条 · 逐项要求的履行记录](条文补录14010.lean#L12) · [第 16 条 · 逐项要求的履行记录](条文补录14010.lean#L29) · [18](凉山彝族自治州文明行为促进条例.lean#L11) · [19](凉山彝族自治州文明行为促进条例.lean#L26) · [第 22 条 · 指定主体实际经办的核对](条文补录14017.lean#L163) · [第 24 条 · 工作措施与目标分列核对](条文补录14023.lean#L31) · [第 25 条 · 同一义务下的连续要求记录](条文补录14001.lean#L181) · [第 29 条 · 适用语境与履行义务](条文补录14028.lean#L402) · [第 30 条 · 机构身份与应办事项记录](条文补录14019.lean#L748) · [第 31 条 · 工作措施与目标分列核对](条文补录14023.lean#L50) · [第 32 条 · 机构身份与应办事项记录](条文补录14019.lean#L766) · [第 33 条 · 适用语境与履行义务](条文补录14028.lean#L419) · [第 34 条 · 适用语境与履行义务](条文补录14028.lean#L436) · [第 35 条 · 处理依据转引核对](条文补录14006.lean#L101) · [第 36 条 · 处分对象与直接责任核对](条文补录14007.lean#L11) · [第 37 条 · 施行日](条文补录14201.lean#L56) |
| [凉山彝族自治州森林草原防灭火条例](原文/凉山彝族自治州森林草原防灭火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b3408dbb24b3) | 52 | [5](凉山彝族自治州森林草原防灭火条例.lean#L11) · [7](凉山彝族自治州森林草原防灭火条例.lean#L34) |
| [凉山彝族自治州电动自行车管理条例](原文/凉山彝族自治州电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8) | 32 | [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L41) · [第 3 条 · 同一义务下的连续要求记录](条文补录14001.lean#L198) · [第 4 条 · 指定主体实际经办的核对](条文补录14017.lean#L180) · [第 5 条 · 同一义务下的连续要求记录](条文补录14001.lean#L215) · [6](凉山彝族自治州电动自行车管理条例.lean#L11) · [第 7 条 · 逐项要求的履行记录](条文补录14010.lean#L46) · [第 8 条 · 完整前件与应办分支](条文补录14005.lean#L79) · [第 9 条 · 列举禁令的行为命中](条文补录14010.lean#L63) · [第 10 条 · 同一义务下的连续要求记录](条文补录14001.lean#L232) · [第 11 条 · 义务履行逐份记录核对](条文补录14026.lean#L30) · [13](凉山彝族自治州电动自行车管理条例.lean#L26) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L249) · [第 16 条 · 按项核对办理要求](条文补录14013.lean#L46) · [第 17 条 · 列举禁令的行为命中](条文补录14010.lean#L80) · [第 19 条 · 分句条件义务](条文补录14002.lean#L14) · [第 21 条 · 机构身份与应办事项记录](条文补录14019.lean#L784) · [第 22 条 · 同句分段核对禁止与禁止](条文补录14020.lean#L210) · [第 23 条 · 正向行为及其限定核对](条文补录14025.lean#L28) · [第 26 条 · 处理依据转引核对](条文补录14006.lean#L119) · [第 27 条 · 处罚条件及认定核对](条文补录14006.lean#L137) · [32](施行日期.lean#L1) |
| [凉山彝族自治州立法条例](原文/凉山彝族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 主体许可行为](条文补录901.lean#L12) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L54) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 9 条 · 直接负责事项](条文补录801.lean#L26) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 办理管理主体](条文补录2201.lean#L12) · [第 12 条 · 报告报送要求](条文补录2401.lean#L11) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 15 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 分句条件义务](条文补录601.lean#L14) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 21 条 · 并列行为核对](条文补录2301.lean#L40) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 23 条 · 过半数](条文补录101.lean#L25) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 26 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 31 条 · 条件义务](条文补录401.lean#L54) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 33 条 · 阶段义务](条文补录501.lean#L28) · [第 34 条 · 报告报送要求](条文补录2401.lean#L24) · [35](凉山彝族自治州立法条例.lean#L13) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 37 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 38 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 39 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 40 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 41 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 43 条 · 条件义务](条文补录401.lean#L67) · [第 44 条 · 日数余量](条文补录001.lean#L27) · [第 45 条 · 分句条件义务](条文补录601.lean#L27) · [第 46 条 · 任一情形](条文补录001.lean#L44) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 48 条 · 条件许可行为](条文补录901.lean#L25) · [第 49 条 · 阶段义务](条文补录501.lean#L41) · [第 50 条 · 办理管理主体](条文补录2201.lean#L25) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 52 条 · 施行日](条文补录14201.lean#L70) |
| [凉山彝族自治州民族团结进步条例](原文/凉山彝族自治州民族团结进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L24) · [第 20 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 22 条 · 并列行为核对](条文补录2301.lean#L12) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 29 条 · 法律法规转致](条文补录1001.lean#L13) · [第 31 条 · 施行日](条文补录001.lean#L14) |
| [凉山彝族自治州禁毒条例](原文/凉山彝族自治州禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a) | 43 | [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L31) · [第 10 条 · 义务](行为规范001.lean#L35) · [第 13 条 · 开展活动](条文补录1701.lean#L12) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 办理程度核对](条文补录2501.lean#L13) · [第 27 条 · 未满周岁](条文补录101.lean#L13) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 职责分工事项](条文补录801.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L39) · [第 36 条 · 义务](行为规范001.lean#L43) · [第 39 条 · 并列三项任务](条文补录1101.lean#L13) · [第 40 条 · 义务](行为规范001.lean#L47) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L26) |
| [凉山彝族自治州艾滋病防治条例](原文/凉山彝族自治州艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3) | 33 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 14 条 · 并列两项任务](条文补录1101.lean#L26) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 21 条 · 直接负责事项](条文补录801.lean#L56) · [第 30 条 · 逐年办理](条文补录1201.lean#L13) |
