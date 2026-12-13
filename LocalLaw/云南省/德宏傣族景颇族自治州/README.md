# 德宏傣族景颇族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **319 条**，0 件条数待核。已开始 10 件，含 70 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [德宏傣族景颇族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce)

索引公布日 2019-12-23，施行日 2020-01-01。

> 第十条　村（居）民委员会、村（居）民小组等村（居）民自治组织通过村规民约（居民公约）、“一事一议”约定和收取保洁、生活垃圾和污水处理费，确定违反乡村清洁约定的处理措施，报乡（镇）人民政府备案。
> 保洁、生活垃圾和污水处理费应当专门用于乡村清洁工作，每年定期公布收支使用情况，接受群众监督。

[第 10 条 · 乡村清洁收费管理 · 查看 Lean 形式化](德宏傣族景颇族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁收费管理。处理费专用、每年定期公开收支使用情况并接受群众监督 -/
def feeCompliance (dedicated annualDisclosure publicOversight : Bool) : Bool :=
  dedicated && annualDisclosure && publicOversight

theorem feeComplianceRequiresDisclosure {dedicated disclosure oversight : Bool}
    (h : feeCompliance dedicated disclosure oversight = true) : disclosure = true := by
  cases disclosure <;> simp_all [feeCompliance]

example : feeCompliance true true true = true := by decide
example : feeCompliance true false true = false := by decide
```

</details>

> 第十七条　自然村应当集中或者分散处理生产生活污水，防止任意排放。已经建成公共排污管网的，应当将污水接入排污管网。

[第 17 条 · 自然村生产生活污水处理 · 查看 Lean 形式化](德宏傣族景颇族自治州乡村清洁条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然村生产生活污水处理。集中或分散处理并避免随意排放，公共管网已建成时应接入 -/
def villageWastewaterCompliance (central decentralized arbitraryDischarge network connected : Bool) : Bool :=
  (central || decentralized) && !arbitraryDischarge && (!network || connected)

theorem builtNetworkRequiresConnection (central decentralized arbitraryDischarge : Bool) :
    villageWastewaterCompliance central decentralized arbitraryDischarge true false = false := by
  simp [villageWastewaterCompliance]

example : villageWastewaterCompliance false true false false false = true := by decide
example : villageWastewaterCompliance true false false true false = false := by decide
```

</details>

### [德宏傣族景颇族自治州乡村绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d)

索引公布日 2023-09-28，施行日 2024-01-01。

> 第八条　自治州、县（市）林业和草原主管部门应当按照国土空间总体规划的要求，会同有关部门编制乡村绿化规划。
> 规划报批前应当将规划草案予以公示，并采取论证会、听证会或者其他形式征求有关部门、公众和专家的意见。
> 规划报同级人民政府批准后组织实施。经批准的规划应当向社会公布。
> 经批准的规划不得擅自修改。因保护与建设确需修改的，应当按照批准权限和程序办理。

[第 8 条 · 乡村绿化规划报批前的程序 · 查看 Lean 形式化](德宏傣族景颇族自治州乡村绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村绿化规划报批前的程序。拟报批的规划草案须公示，并征求有关部门、公众和专家的意见，征求形式可为论证会、听证会或其他形式。 -/
def greenPlanReview (published hearing deliberation other departments publicInput experts : Bool) : Bool :=
  published && (hearing || deliberation || other) && departments && publicInput && experts

theorem hearingSatisfiesGreenPlanReview (deliberation other : Bool) :
    greenPlanReview true true deliberation other true true true = true := by
  rfl

example : greenPlanReview true false true false true true true = true := by decide
example : greenPlanReview true true false false true false true = false := by decide
```

</details>

> 第十四条　绿化建设应当先进行绿化设计，按照绿化方案设计内容和绿化技术规程实施，实行规范化种植、精细化管理。
> 乡村范围内的建设工程项目的配套绿化工程绿化设计方案，应当经县（市）林业和草原主管部门会同自然资源、住房和城乡建设主管部门审查备案。
> 新建、扩建、改建的建设工程项目，其配套的绿化工程应当与主体工程同步规划、同步设计、同步验收。

[第 14 条 · 新建、扩建、改建项目的配套绿化工程 · 查看 Lean 形式化](德宏傣族景颇族自治州乡村绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、扩建、改建项目的配套绿化工程。配套绿化工程与主体工程须分别做到同步规划、同步设计、同步验收。 -/
def greenCoordination (planning design acceptance : Bool) : Bool :=
  planning && design && acceptance

theorem missingAcceptanceFailsGreenCoordination (planning design : Bool) :
    greenCoordination planning design false = false := by
  cases planning <;> cases design <;> rfl

example : greenCoordination true true true = true := by decide
example : greenCoordination true false true = false := by decide
```

</details>

### [德宏傣族景颇族自治州养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9)

索引公布日 2024-09-28，施行日 2025-05-01。

> 第八条　严格管理区内单位和个人养犬的，应当符合下列条件：
> （一）养犬单位为依法成立的法人或者非法人组织；
> （二）养犬个人有完全民事行为能力；
> （三）有固定的场所或者居所；
> （四）符合法律、法规规定的其他条件。

[第 8 条 · 严格管理区内单位和个人养犬条件 · 查看 Lean 形式化](德宏傣族景颇族自治州养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严格管理区内单位和个人养犬条件。按养犬主体分别核验主体资格，并核验固定场所或居所及其他法定条件。 -/
inductive KeeperKind where
  | organization
  | individual

def article8Eligible (kind : KeeperKind) (lawfullyEstablished fullCapacity fixedPlace otherConditions : Bool) : Bool :=
  (match kind with
   | .organization => lawfullyEstablished
   | .individual => fullCapacity) && fixedPlace && otherConditions

theorem article8_without_fixed_place_ineligible (kind : KeeperKind) (established capacity other : Bool) :
    article8Eligible kind established capacity false other = false := by
  cases kind <;> simp [article8Eligible]

example : article8Eligible .organization true false true true = true := by decide
example : article8Eligible .individual true false true true = false := by decide
```

</details>

> 第十一条　养犬地点变更或者饲养的犬只死亡、失踪、转让、赠与他人的，养犬人应当自养犬地点变更或者饲养的犬只死亡、失踪、转让、赠与他人之日起15日内办理养犬变更登记或者注销登记。
> 养犬人放弃饲养犬只的，应当将犬只送交犬只留检收容场所，并到公安机关办理注销登记。

[第 11 条 · 养犬登记变更或注销的十五日办理期限 · 查看 Lean 形式化](德宏傣族景颇族自治州养犬管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记变更或注销的十五日办理期限。养犬地点变更或犬只死亡、失踪、转让、赠与时，以事件发生后的日数核对办理期限。 -/
inductive RegistrationEvent where
  | relocation
  | death
  | disappearance
  | transfer
  | gift
  | other
  deriving DecidableEq

def article11OnTime (event : RegistrationEvent) (elapsedDays : Nat) : Prop :=
  event ≠ .other ∧ elapsedDays ≤ 15

theorem article11_late_after_fifteen_days (event : RegistrationEvent) (elapsedDays : Nat)
    (late : 15 < elapsedDays) : ¬ article11OnTime event elapsedDays := by
  intro timely
  exact Nat.not_lt_of_ge timely.2 late

example : article11OnTime .gift 15 := by unfold article11OnTime; decide
example : ¬ article11OnTime .relocation 16 := by unfold article11OnTime; decide
```

</details>

### [德宏傣族景颇族自治州城乡网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143)

索引公布日 2025-11-29，施行日 2026-01-01。

> 第十九条　网格服务管理事项实行准入和退出的动态调整机制。
> 对需要调整的网格服务管理事项，自治州、县（市）网格化工作机构应当组织相关专家、部门调研论证、评估审核。自治州、县（市）网格化工作机构应当根据评估审核的意见，对网格服务管理事项进行调整，报经批准并向社会公布后实施。
> 任何单位和个人不得要求网格员办理超出事项清单范围的工作事项，法律、法规另有规定的除外。

[第 19 条 · 事项调整实施程序 · 查看 Lean 形式化](德宏傣族景颇族自治州城乡网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事项调整实施程序。按论证评估、批准和公布要求核对调整 -/
def adjustmentReady (reviewed followsReview approved published : Bool) : Bool :=
  reviewed && followsReview && approved && published

theorem adjustment_requires_approval_and_publication (r f a p : Bool)
    (h : adjustmentReady r f a p = true) : a = true ∧ p = true := by
  cases r <;> cases f <;> cases a <;> cases p <;> simp_all [adjustmentReady]

example : adjustmentReady true true true true = true := by decide
example : adjustmentReady true true true false = false := by decide
```

</details>

> 第二十四条　自治州、县（市）人民政府应当将网格化服务管理工作经费列入同级财政预算。
> 县（市）网格化工作机构应当为网格化服务管理人员配备必要的装备、设备，提供相应的工作条件。
> 村（社区）按照相关规定，可以将集体经济收益用于补助网格化服务管理工作经费。

[第 24 条 · 自治州及县市工作经费预算 · 查看 Lean 形式化](德宏傣族景颇族自治州城乡网格化服务管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州及县市工作经费预算。分别核对自治州和县市是否在同级预算中安排工作经费 -/
def gridBudgetsCovered (prefectureBudget countyBudget : Bool) : Bool :=
  prefectureBudget && countyBudget

theorem grid_budget_required_at_both_levels (prefecture county : Bool) :
    gridBudgetsCovered prefecture county = true ↔
      prefecture = true ∧ county = true := by
  cases prefecture <;> cases county <;> decide

example : gridBudgetsCovered true true = true := by decide
example : gridBudgetsCovered true false = false := by decide
```

</details>

### [德宏傣族景颇族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510)

索引公布日 2025-03-31，施行日 2025-05-01。

> 第十八条　国家机关、企业事业单位和社会组织应当将文明行为规范纳入本单位职业规范要求，并将文明行为纳入本单位入职培训、岗位培训内容。
> 各窗口服务行业、单位应当根据本行业、本单位的特点，制定文明行为规范引导措施，打造文明服务品牌。

[第 18 条 · 第一款 · 查看 Lean 形式化](德宏傣族景颇族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。国家机关、企业事业单位和社会组织应将文明行为纳入职业规范与两种培训。 -/
def workplaceCivilConductRequirementsMet (covered occupationCode
    onboarding roleTraining : Bool) : Bool :=
  !covered || (occupationCode && onboarding && roleTraining)

theorem roleTrainingRequired (occupationCode onboarding : Bool) :
    workplaceCivilConductRequirementsMet true occupationCode onboarding false = false := by
  simp [workplaceCivilConductRequirementsMet]

example : workplaceCivilConductRequirementsMet true true true true = true := by decide
example : workplaceCivilConductRequirementsMet true true true false = false := by decide
```

</details>

> 第二十一条　任何单位和个人都有权劝阻、制止、投诉、举报不文明行为，对文明行为促进工作进行监督，提出批评建议。
> 受理投诉、举报的部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限，并向举报人、投诉人反馈处理结果，对举报人、投诉人的身份信息予以保密。

[第 21 条 · 第二款 · 查看 Lean 形式化](德宏傣族景颇族自治州文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。受理部门应公开投诉举报方式、受理程序及办结时限，向投诉人、举报人反馈处理结果并保密其身份信息。 -/
def complaintHandlingRequirementsMet (receivingDepartment channelsPublished processPublished
    deadlinePublished resultGiven identityProtected : Bool) : Bool :=
  !receivingDepartment ||
    (channelsPublished && processPublished && deadlinePublished && resultGiven && identityProtected)

theorem complaintIdentityConfidentialityRequired
    (channelsPublished processPublished deadlinePublished resultGiven : Bool) :
    complaintHandlingRequirementsMet true channelsPublished processPublished
      deadlinePublished resultGiven false = false := by
  simp [complaintHandlingRequirementsMet]

example : complaintHandlingRequirementsMet true true true true true true = true := by decide
example : complaintHandlingRequirementsMet true true true true true false = false := by decide
```

</details>

### [德宏傣族景颇族自治州法治乡村条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d)

索引公布日 2025-11-29，施行日 2026-01-01。

> 第十一条　村规民约应当在通过后10日内报乡（镇）人民政府备案。村规民约不符合本条例第九条规定的，乡（镇）人民政府应当在其备案后的30日内责令改正。
> 村民委员会应当及时以张榜、印发、微信、短信等方式公布村规民约，开展经常性宣传教育，促进村规民约的遵守和落实。

[第 11 条 · 第一款备案及责令改正期限 · 查看 Lean 形式化](德宏傣族景颇族自治州法治乡村条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款备案及责令改正期限。通过后十日内报乡镇政府备案，不符合第九条的在备案后三十日内责令改正。 -/
def villageRulesDeadlinesMet (conformsToArticleNine : Bool)
    (daysToFiling : Nat) (daysFromFilingToCorrectionOrder : Option Nat) : Prop :=
  daysToFiling ≤ 10 ∧
    (conformsToArticleNine = true ∨
      match daysFromFilingToCorrectionOrder with
      | some days => days ≤ 30
      | none => False)

theorem nonconformingVillageRulesDeadlines (filingDays orderDays : Nat) :
    villageRulesDeadlinesMet false filingDays (some orderDays) ↔
      filingDays ≤ 10 ∧ orderDays ≤ 30 := by
  simp [villageRulesDeadlinesMet]

example : villageRulesDeadlinesMet false 10 (some 30) := by unfold villageRulesDeadlinesMet; decide
example : ¬ villageRulesDeadlinesMet false 10 (some 31) := by unfold villageRulesDeadlinesMet; decide
example : ¬ villageRulesDeadlinesMet true 11 none := by unfold villageRulesDeadlinesMet; decide
```

</details>

> 第十九条　自治州各级人民政府和有关部门不得随意增加村级组织工作负担。对村民委员会协助政府开展工作的，应当提供必要的经费和条件；依法委托村民委员会开展相关工作的，应当提供必要的经费保障；符合政府购买服务相关规定的，可以依法向村民委员会购买服务。

[第 19 条 · 协助及依法委托工作所需保障 · 查看 Lean 形式化](德宏傣族景颇族自治州法治乡村条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协助及依法委托工作所需保障。村民委员会协助政府开展工作时须获得必要经费和条件，依法受委托工作时须获得必要经费保障。 -/
def villageWorkSupportMet (assists lawfullyCommissioned assistanceFunds
    assistanceConditions commissionedFunds : Bool) : Prop :=
  (assists = true → assistanceFunds = true ∧ assistanceConditions = true) ∧
    (lawfullyCommissioned = true → commissionedFunds = true)

theorem combinedVillageWorkSupport (assistanceFunds assistanceConditions commissionedFunds : Bool) :
    villageWorkSupportMet true true assistanceFunds assistanceConditions commissionedFunds ↔
      (assistanceFunds = true ∧ assistanceConditions = true) ∧ commissionedFunds = true := by
  simp [villageWorkSupportMet]

example : villageWorkSupportMet true true true true true := by unfold villageWorkSupportMet; decide
example : ¬ villageWorkSupportMet true false true false false := by unfold villageWorkSupportMet; decide
example : villageWorkSupportMet false true false false true := by unfold villageWorkSupportMet; decide
```

</details>

> 第三十七条　本条例自2026年1月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [德宏傣族景颇族自治州芒市城中田园保护条例](https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86)

索引公布日 2022-03-30，施行日 2022-05-01。

> 第十一条　芒市人民政府应当编制《芒市城中田园保护规划》，经自治州人民政府批准后组织实施。经批准的规划应当向社会公布。
> 经批准的规划不得擅自修改。因保护和建设确需修改的，应当按照批准权限和程序办理。

[第 11 条 · 保护规划的修改 · 查看 Lean 形式化](德宏傣族景颇族自治州芒市城中田园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护规划的修改。经批准的规划因保护或建设确需修改的，应按批准权限和程序办理。 -/
def approvedPlanRevisionMeetsConditions
    (neededForProtection neededForConstruction properAuthority properProcedure : Bool) : Bool :=
  (neededForProtection || neededForConstruction) && properAuthority && properProcedure

theorem approvedPlanRevisionNeedsProcedure (protection construction authority : Bool) :
    approvedPlanRevisionMeetsConditions protection construction authority false = false := by
  simp [approvedPlanRevisionMeetsConditions]

example : approvedPlanRevisionMeetsConditions false true true true = true := by decide
example : approvedPlanRevisionMeetsConditions true false false true = false := by decide
example : approvedPlanRevisionMeetsConditions false false true true = false := by decide
```

</details>

> 第十八条　保护区周边的村寨、社区的生活垃圾、污水，应当进行集中收集、转运，实行无害化处理。

[第 18 条 · 周边生活垃圾和污水处理 · 查看 Lean 形式化](德宏傣族景颇族自治州芒市城中田园保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 周边生活垃圾和污水处理。保护区周边村寨、社区的生活垃圾和污水应集中收集、转运，并进行无害化处理。 -/
def perimeterWasteHandled
    (centralizedCollection transferred harmlessTreatment : Bool) : Bool :=
  centralizedCollection && transferred && harmlessTreatment

theorem perimeterWasteNeedsHarmlessTreatment (treated : Bool) :
    perimeterWasteHandled true true treated = treated := by
  rfl

example : perimeterWasteHandled true true true = true := by decide
example : perimeterWasteHandled true true false = false := by decide
example : perimeterWasteHandled false true true = false := by decide
```

</details>

### [德宏傣族景颇族自治州野生鸟类保护条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54)

索引公布日 2024-04-02，施行日 2024-05-01。

> 第八条　县（市）人民政府可以根据有关法律、法规的规定，将本行政区域内野生鸟类的主要栖息地、集中分布区划定为野生鸟类保护小区，设置保护界桩、标志或者标牌并予以公告。
> 野生鸟类保护小区实行动态管理，根据保护工作实际需要，适时划定、调整、取消。

[第 8 条 · 第一款保护小区的划定范围及划定后的标识和公告 · 查看 Lean 形式化](德宏傣族景颇族自治州野生鸟类保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款保护小区的划定范围及划定后的标识和公告。县（市）政府可依法划定本行政区域内的主要栖息地或集中分布区，划定后应设置保护界桩、标志或标牌并公告。 -/
def compliantProtectionAreaDesignation (withinJurisdiction mainHabitat
    concentratedDistribution followsApplicableLaw boundaryStake sign plaque
    announced : Bool) : Bool :=
  (withinJurisdiction && (mainHabitat || concentratedDistribution) &&
    followsApplicableLaw && (boundaryStake || sign || plaque)) && announced

theorem designationRequiresAnnouncement (withinJurisdiction mainHabitat
    concentratedDistribution followsApplicableLaw boundaryStake sign plaque announced : Bool)
    (h : compliantProtectionAreaDesignation withinJurisdiction mainHabitat
      concentratedDistribution followsApplicableLaw boundaryStake sign plaque announced = true) :
    announced = true := (Bool.and_eq_true_iff.mp h).2

example : compliantProtectionAreaDesignation true false true true false false true true = true :=
  by decide
example : compliantProtectionAreaDesignation true true false true true false false false = false :=
  by decide
example : compliantProtectionAreaDesignation true true false true false false false true = false :=
  by decide
```

</details>

> 第十七条　违反本条例第十四条第二款规定的，由县（市）林业草原主管部门责令改正，可以处500元以上2000元以下罚款。

[第 17 条 · 第十四条第二款违法行为的责令改正与罚款区间 · 查看 Lean 形式化](德宏傣族景颇族自治州野生鸟类保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条第二款违法行为的责令改正与罚款区间。县（市）林业草原主管部门对违反第十四条第二款的行为责令改正，可以并处五百元以上二千元以下罚款。 -/
def compliantAdministrativeResponse (violatedArt14Para2 correctionOrdered : Bool)
    (fine : Option Nat) : Bool :=
  violatedArt14Para2 && correctionOrdered &&
    match fine with
    | none => true
    | some yuan => decide (500 ≤ yuan ∧ yuan ≤ 2000)

theorem imposedFineWithinRange (violation correctionOrdered : Bool) (yuan : Nat)
    (h : compliantAdministrativeResponse violation correctionOrdered (some yuan) = true) :
    500 ≤ yuan ∧ yuan ≤ 2000 := by
  exact of_decide_eq_true ((Bool.and_eq_true_iff.mp h).2)

example : compliantAdministrativeResponse true true none = true := by decide
example : compliantAdministrativeResponse true true (some 500) = true := by decide
example : compliantAdministrativeResponse true true (some 2000) = true := by decide
example : compliantAdministrativeResponse true true (some 2001) = false := by decide
example : compliantAdministrativeResponse true false (some 500) = false := by decide
```

</details>

### [德宏傣族景颇族自治州非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0)

国家库镜像公布日 2022-04-02，施行日 2022-05-01。

> 第三十条　自治州、县（市）人民政府应当补助本级非物质文化遗产代表性传承人传承经费每人每年不低于上一级代表性传承人补助经费的50%；对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
> 非物质文化遗产代表性传承人因年老、疾病等丧失传承能力，难以履行传承义务者，经文化和旅游行政主管部门核实后，继续保留相关待遇。

[第 30 条 · 传承经费补助比例 · 查看 Lean 形式化](德宏傣族景颇族自治州非物质文化遗产保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- reference 为上一级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 50 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 50 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 50 := by unfold meetsShare; decide
example : ¬ meetsShare 101 50 := by unfold meetsShare; decide
example : meetsShare 101 51 := by unfold meetsShare; decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [德宏傣族景颇族自治州乡村清洁条例](原文/德宏傣族景颇族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce) | 31 | [10](德宏傣族景颇族自治州乡村清洁条例.lean#L11) · [17](德宏傣族景颇族自治州乡村清洁条例.lean#L27) |
| [德宏傣族景颇族自治州乡村绿化条例](原文/德宏傣族景颇族自治州乡村绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d) | 24 | [8](德宏傣族景颇族自治州乡村绿化条例.lean#L11) · [14](德宏傣族景颇族自治州乡村绿化条例.lean#L29) |
| [德宏傣族景颇族自治州养犬管理条例](原文/德宏傣族景颇族自治州养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9) | 24 | [8](德宏傣族景颇族自治州养犬管理条例.lean#L11) · [11](德宏傣族景颇族自治州养犬管理条例.lean#L36) |
| [德宏傣族景颇族自治州城乡网格化服务管理条例](原文/德宏傣族景颇族自治州城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143) | 32 | [19](德宏傣族景颇族自治州城乡网格化服务管理条例.lean#L11) · [24](德宏傣族景颇族自治州城乡网格化服务管理条例.lean#L28) |
| [德宏傣族景颇族自治州文明行为促进条例](原文/德宏傣族景颇族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510) | 32 | [18](德宏傣族景颇族自治州文明行为促进条例.lean#L11) · [21](德宏傣族景颇族自治州文明行为促进条例.lean#L28) |
| [德宏傣族景颇族自治州法治乡村条例](原文/德宏傣族景颇族自治州法治乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d) | 37 | [11](德宏傣族景颇族自治州法治乡村条例.lean#L11) · [19](德宏傣族景颇族自治州法治乡村条例.lean#L34) · [37](施行日期.lean#L1) |
| [德宏傣族景颇族自治州芒市城中田园保护条例](原文/德宏傣族景颇族自治州芒市城中田园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86) | 22 | [11](德宏傣族景颇族自治州芒市城中田园保护条例.lean#L11) · [18](德宏傣族景颇族自治州芒市城中田园保护条例.lean#L29) |
| [德宏傣族景颇族自治州野生鸟类保护条例](原文/德宏傣族景颇族自治州野生鸟类保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54) | 19 | [8](德宏傣族景颇族自治州野生鸟类保护条例.lean#L11) · [17](德宏傣族景颇族自治州野生鸟类保护条例.lean#L36) |
| [德宏傣族景颇族自治州非物质文化遗产保护条例](原文/德宏傣族景颇族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0) | 37 | [30](德宏傣族景颇族自治州非物质文化遗产保护条例.lean#L12) |
| [德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例](原文/德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 决定审批主体](条文补录2201.lean#L12) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L13) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 过半数](条文补录101.lean#L13) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 可选行为记录](条文补录9901.lean#L12) · [第 30 条 · 可选办理方式](条文补录3101.lean#L54) · [第 32 条 · 派员职责核对](条文补录2801.lean#L26) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 34 条 · 阶段义务](条文补录501.lean#L28) · [第 35 条 · 条件义务](条文补录401.lean#L15) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 38 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 39 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 42 条 · 过半数](条文补录101.lean#L26) · [第 43 条 · 期限余量](数值规则.lean#L11) · [第 45 条 · 日数余量](条文补录001.lean#L14) · [第 46 条 · 日数余量](条文补录001.lean#L28) · [第 47 条 · 报告报送要求](条文补录2401.lean#L24) · [第 49 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 50 条 · 条件义务](条文补录401.lean#L28) · [第 51 条 · 数量下限](条文补录101.lean#L39) · [第 52 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 53 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 54 条 · 主体许可行为](条文补录901.lean#L25) · [第 56 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 57 条 · 登记备案要求](条文补录2401.lean#L37) · [第 58 条 · 义务](行为规范001.lean#L16) · [第 59 条 · 义务](行为规范001.lean#L20) · [第 60 条 · 义务](行为规范001.lean#L24) |
