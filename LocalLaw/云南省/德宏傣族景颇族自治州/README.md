# 德宏傣族景颇族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **319 条**，0 件条数待核。已开始 6 件，含 21 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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

### [德宏傣族景颇族自治州法治乡村条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d)

索引公布日 2025-11-29。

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [德宏傣族景颇族自治州文明行为促进条例](原文/德宏傣族景颇族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510) | 32 | [18](德宏傣族景颇族自治州文明行为促进条例.lean#L11) · [21](德宏傣族景颇族自治州文明行为促进条例.lean#L28) |
| [德宏傣族景颇族自治州芒市城中田园保护条例](原文/德宏傣族景颇族自治州芒市城中田园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86) | 22 | [11](德宏傣族景颇族自治州芒市城中田园保护条例.lean#L11) · [18](德宏傣族景颇族自治州芒市城中田园保护条例.lean#L29) |
| [德宏傣族景颇族自治州野生鸟类保护条例](原文/德宏傣族景颇族自治州野生鸟类保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54) | 19 | [8](德宏傣族景颇族自治州野生鸟类保护条例.lean#L11) · [17](德宏傣族景颇族自治州野生鸟类保护条例.lean#L36) |
| [德宏傣族景颇族自治州非物质文化遗产保护条例](原文/德宏傣族景颇族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0) | 37 | [30](德宏傣族景颇族自治州非物质文化遗产保护条例.lean#L12) |
| [德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例](原文/德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42) | 61 | [第 7 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 24 条 · 过半数](条文补录101.lean#L13) · [第 34 条 · 阶段义务](条文补录501.lean#L28) · [第 35 条 · 条件义务](条文补录401.lean#L15) · [第 42 条 · 过半数](条文补录101.lean#L26) · [第 43 条 · 期限余量](数值规则.lean#L11) · [第 45 条 · 日数余量](条文补录001.lean#L14) · [第 46 条 · 日数余量](条文补录001.lean#L28) · [第 50 条 · 条件义务](条文补录401.lean#L28) · [第 51 条 · 数量下限](条文补录101.lean#L39) · [第 58 条 · 义务](行为规范001.lean#L16) · [第 59 条 · 义务](行为规范001.lean#L20) · [第 60 条 · 义务](行为规范001.lean#L24) |
| [德宏傣族景颇族自治州法治乡村条例](原文/德宏傣族景颇族自治州法治乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d) | 37 | [37](施行日期.lean#L1) |
| [德宏傣族景颇族自治州乡村清洁条例](原文/德宏傣族景颇族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce) | 31 | — |
| [德宏傣族景颇族自治州乡村绿化条例](原文/德宏傣族景颇族自治州乡村绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d) | 24 | — |
| [德宏傣族景颇族自治州养犬管理条例](原文/德宏傣族景颇族自治州养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9) | 24 | — |
| [德宏傣族景颇族自治州城乡网格化服务管理条例](原文/德宏傣族景颇族自治州城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143) | 32 | — |
