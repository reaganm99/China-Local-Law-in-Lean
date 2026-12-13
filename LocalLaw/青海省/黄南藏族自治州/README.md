# 黄南藏族自治州地方性法规

[返回青海省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 426 / 426 个可计条号，其中 416 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [黄南藏族自治州不可降解一次性塑料制品管理条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005)

索引公布日 2023-06-29，施行日 2023-10-01。

> 第三条　本州行政区域内依法禁止、限制生产、销售、使用不可降解一次性塑料制品。
> 禁止、限制不可降解一次性塑料制品实行目录管理制度。禁止、限制目录由州人民政府发展和改革部门会同有关部门拟定，报州人民政府批准，并向社会公布。禁止、限制目录应当包含具体种类、实施时间和适用区域等内容，并实施动态调整。

[第 3 条 · 禁止限制目录的制定程序 · 查看 Lean 形式化](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止限制目录的制定程序。发展改革部门会同有关部门拟定目录，报州政府批准并向社会公布。 -/
def catalogProcedure (jointDraft approved published : Bool) : Bool :=
  jointDraft && approved && published

theorem catalogProcedureApplies (jointDraft approved published : Bool) :
    catalogProcedure jointDraft approved published = (jointDraft && approved && published) := by
  rfl

example : catalogProcedure true true true = true := by decide
example : catalogProcedure true true false = false := by decide
```

</details>

> 第四条　本州行政区域内在应对自然灾害、事故灾害、公共卫生事件和社会安全事件等重大突发公共事件期间，用于特定区域应急保障、物资配送、餐饮服务等的不可降解一次性塑料制品，免于禁止、限制使用，并按照谁使用、谁清理的原则，予以回收处理。

[第 4 条 · 重大突发公共事件期间的回收处理 · 查看 Lean 形式化](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大突发公共事件期间的回收处理。在特定区域应急用途下享有使用豁免的主体，仍对其使用的制品承担回收处理责任。 -/
def emergencyRecoveryDuty (exemptUse isUser : Bool) : Bool :=
  exemptUse && isUser

theorem emergencyRecoveryDutyApplies (exemptUse isUser : Bool) :
    emergencyRecoveryDuty exemptUse isUser = (exemptUse && isUser) := by
  rfl

example : emergencyRecoveryDuty true true = true := by decide
example : emergencyRecoveryDuty true false = false := by decide
```

</details>

> 第六条　州、县（市）人民政府应当加强对禁止、限制不可降解一次性塑料制品工作的领导，建立综合协调、联合执法、考核评价机制，协调解决工作中的重大问题，督促有关部门依法履行监督管理职责，并将所需经费纳入本级财政预算。
> 乡（镇）人民政府、街道办事处应当协助市场监督管理、生态环境等有关部门开展禁止、限制生产、销售、使用及回收不可降解一次性塑料制品工作。

[第 6 条 · 州及县市政府的财政预算职责 · 查看 Lean 形式化](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州及县市政府的财政预算职责。州、县（市）政府应将塑料制品禁止、限制管理工作所需经费纳入本级预算。 -/
def budgetInclusionDuty (coveredGovernment requiredFunding : Bool) : Bool :=
  coveredGovernment && requiredFunding

theorem budgetInclusionDutyApplies (coveredGovernment requiredFunding : Bool) :
    budgetInclusionDuty coveredGovernment requiredFunding = (coveredGovernment && requiredFunding) := by
  rfl

example : budgetInclusionDuty true true = true := by decide
example : budgetInclusionDuty true false = false := by decide
```

</details>

> 第十条　国家机关、事业单位、国有企业等主办的大型会议、会展、商品交易、文娱体育以及其他群众活动，应当停止使用禁止、限制目录内的塑料袋、塑料餐具等不可降解一次性塑料制品，做好塑料制品废弃物的清理回收，防止乱扔乱堆乱放、污染环境。

[第 10 条 · 规定主体主办的大型活动 · 查看 Lean 形式化](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规定主体主办的大型活动。国家机关、事业单位、国有企业等主办的大型活动应停止使用禁止、限制目录内的不可降解一次性塑料制品。 -/
def eventDiscontinuationDuty (coveredOrganizer coveredEvent listedProduct : Bool) : Bool :=
  coveredOrganizer && coveredEvent && listedProduct

theorem eventDiscontinuationDutyApplies (coveredOrganizer coveredEvent listedProduct : Bool) :
    eventDiscontinuationDuty coveredOrganizer coveredEvent listedProduct = (coveredOrganizer && coveredEvent && listedProduct) := by
  rfl

example : eventDiscontinuationDuty true true true = true := by decide
example : eventDiscontinuationDuty true true false = false := by decide
```

</details>

> 第十一条　商场、药店、书店、集贸市场等经营场所以及旅游、住宿、邮政、快递等行业，应当使用可降解塑料袋、纸袋、布袋等包装袋；餐饮外卖企业应当使用符合性能和食品安全要求的可降解塑料餐具等替代品。
> 前款规定的场所、经营者和餐饮外卖行业，不得违反禁止、限制目录的规定销售、使用或者提供使用不可降解一次性塑料袋、塑料餐具等塑料制品。

[第 11 条 · 经营场所和行业的目录限制 · 查看 Lean 形式化](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营场所和行业的目录限制。规定的经营场所和行业不得违反目录销售、使用或提供使用相关不可降解一次性塑料制品。 -/
def businessCatalogBreach (coveredOperator coveredConduct violatesCatalog : Bool) : Bool :=
  coveredOperator && coveredConduct && violatesCatalog

theorem businessCatalogBreachApplies (coveredOperator coveredConduct violatesCatalog : Bool) :
    businessCatalogBreach coveredOperator coveredConduct violatesCatalog = (coveredOperator && coveredConduct && violatesCatalog) := by
  rfl

example : businessCatalogBreach true true true = true := by decide
example : businessCatalogBreach true true false = false := by decide
```

</details>

> 第十九条　州、县（市）人民政府市场监督管理等部门应当将生产、销售、使用禁止、限制目录内的不可降解一次性塑料制品的行政处罚信息，在国家企业信用信息系统和州信用信息共享平台进行公示，依法实施联合惩戒。

[第 19 条 · 行政处罚信息公示 · 查看 Lean 形式化](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚信息公示。规定的处罚信息应在国家企业信用信息系统及州信用信息共享平台公示。 -/
def penaltyDisclosureComplete (nationalSystem prefecturePlatform : Bool) : Bool :=
  nationalSystem && prefecturePlatform

theorem penaltyDisclosureCompleteApplies (nationalSystem prefecturePlatform : Bool) :
    penaltyDisclosureComplete nationalSystem prefecturePlatform = (nationalSystem && prefecturePlatform) := by
  rfl

example : penaltyDisclosureComplete true true = true := by decide
example : penaltyDisclosureComplete true false = false := by decide
```

</details>

### [黄南藏族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6)

索引公布日 2024-07-25，施行日 2024-08-01。

> 第十二条　自治州人民代表大会及其常务委员会根据本州的具体情况和实际需要，在不同宪法、法律、行政法规和本省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律另有规定的，从其规定。

[第 12 条 · 地方性法规制定的一般条件 · 查看 Lean 形式化](黄南藏族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规制定的一般条件。一般规则下，自治州人大及其常委会可以在规定事项范围内制定地方性法规，须符合上位规范并遵守法律特别规定。 -/
def ordinaryLegislativeAuthority (authorizedBody coveredSubject consistentWithSuperiorLaw specialRule : Bool) : Bool :=
  authorizedBody && coveredSubject && consistentWithSuperiorLaw && !specialRule

theorem ordinaryLegislativeAuthorityApplies (authorizedBody coveredSubject consistentWithSuperiorLaw specialRule : Bool) :
    ordinaryLegislativeAuthority authorizedBody coveredSubject consistentWithSuperiorLaw specialRule = (authorizedBody && coveredSubject && consistentWithSuperiorLaw && !specialRule) := by
  rfl

example : ordinaryLegislativeAuthority true true true false = true := by decide
example : ordinaryLegislativeAuthority true true false false = false := by decide
```

</details>

> 第二十六条　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由法制委员会进行统一审议，向主席团提出审议结果报告和草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。

[第 26 条 · 列入会议议程的法规案印发程序 · 查看 Lean 形式化](黄南藏族自治州人民代表大会及其常务委员会立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入会议议程的法规案印发程序。法制委员会统一审议并提交审议结果报告和修改稿，重要不同意见在报告中说明，经主席团会议审议通过后印发会议。 -/
def billCirculationReady (onAgenda reviewed filesSubmitted hasImportantDissent dissentExplained approved : Bool) : Bool :=
  onAgenda && reviewed && filesSubmitted && (!hasImportantDissent || dissentExplained) && approved

theorem billCirculationReadyApplies (onAgenda reviewed filesSubmitted hasImportantDissent dissentExplained approved : Bool) :
    billCirculationReady onAgenda reviewed filesSubmitted hasImportantDissent dissentExplained approved = (onAgenda && reviewed && filesSubmitted && (!hasImportantDissent || dissentExplained) && approved) := by
  rfl

example : billCirculationReady true true true true true true = true := by decide
example : billCirculationReady true true true true false true = false := by decide
```

</details>

> 第五十四条　自治州人民代表大会闭会期间，常务委员会可以对州人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。

[第 54 条 · 闭会期间对州人大法规的部分补充和修改 · 查看 Lean 形式化](黄南藏族自治州人民代表大会及其常务委员会立法条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间对州人大法规的部分补充和修改。州人大闭会期间，常委会可以部分补充或修改州人大制定的地方性法规，须与法规基本原则相容。 -/
def recessPartialAmendment (inRecess standingCommittee enactedByCongress partialChange principlesPreserved : Bool) : Bool :=
  inRecess && standingCommittee && enactedByCongress && partialChange && principlesPreserved

theorem recessPartialAmendmentApplies (inRecess standingCommittee enactedByCongress partialChange principlesPreserved : Bool) :
    recessPartialAmendment inRecess standingCommittee enactedByCongress partialChange principlesPreserved = (inRecess && standingCommittee && enactedByCongress && partialChange && principlesPreserved) := by
  rfl

example : recessPartialAmendment true true true true true = true := by decide
example : recessPartialAmendment true true true true false = false := by decide
```

</details>

### [黄南藏族自治州传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712)

索引公布日 2024-07-25，施行日 2024-10-01。

> 第十四条　传统村落保护发展规划报送审批前，应当广泛征求公众意见，组织相关部门和专家论证，并经村民会议或者村民代表会议讨论同意。
> 州、县（市）人民政府应当自传统村落保护发展规划批准之日起三十日内，向社会公布。

[第 14 条 · 规划报送审批前 · 查看 Lean 形式化](黄南藏族自治州传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划报送审批前。须广泛征求公众意见，组织相关部门和专家论证，并经村民会议或村民代表会议讨论同意。 -/
def planReadyForSubmission (publicConsultation departmentReview expertReview
    villageMeetingConsent representativeMeetingConsent : Prop) : Prop :=
  publicConsultation ∧ departmentReview ∧ expertReview ∧
    (villageMeetingConsent ∨ representativeMeetingConsent)

theorem submissionRequiresVillageConsent
    {publicConsultation departmentReview expertReview villageMeetingConsent
      representativeMeetingConsent : Prop}
    (ready : planReadyForSubmission publicConsultation departmentReview expertReview
      villageMeetingConsent representativeMeetingConsent) :
    villageMeetingConsent ∨ representativeMeetingConsent :=
  ready.2.2.2

example : planReadyForSubmission True True True False True := by
  unfold planReadyForSubmission
  decide
example : ¬ planReadyForSubmission True True True False False := by
  unfold planReadyForSubmission
  decide
```

</details>

> 第二十五条　传统建筑的维护或者修缮应当采用传统建造技术和传统建筑材料，维持、延续传统空间格局和风貌特征，与村庄整体风貌和周边自然环境相协调。
> 在保证结构安全和保持传统建筑风貌的前提下，为改善村民居住和使用条件，允许对传统建筑内部进行适当改造。

[第 25 条 · 传统建筑内部适当改造 · 查看 Lean 形式化](黄南藏族自治州传统村落保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统建筑内部适当改造。为改善村民居住和使用条件进行内部适当改造，须保证结构安全并保持传统建筑风貌。 -/
def interiorAlterationAllowed (improvesLivingAndUse isAppropriateInteriorWork
    preservesStructuralSafety preservesTraditionalAppearance : Prop) : Prop :=
  improvesLivingAndUse ∧ isAppropriateInteriorWork ∧
    preservesStructuralSafety ∧ preservesTraditionalAppearance

theorem interiorAlterationRequiresBothSafeguards
    {improvesLivingAndUse isAppropriateInteriorWork preservesStructuralSafety
      preservesTraditionalAppearance : Prop}
    (allowed : interiorAlterationAllowed improvesLivingAndUse isAppropriateInteriorWork
      preservesStructuralSafety preservesTraditionalAppearance) :
    preservesStructuralSafety ∧ preservesTraditionalAppearance :=
  allowed.2.2

example : interiorAlterationAllowed True True True True := by
  unfold interiorAlterationAllowed
  decide
example : ¬ interiorAlterationAllowed True True True False := by
  unfold interiorAlterationAllowed
  decide
```

</details>

### [黄南藏族自治州同仁历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc)

索引公布日 2026-06-15，施行日 2026-10-01。

> 第十一条　历史文化名城实行保护名录制度。
> 市人民政府应当根据历史文化资源普查情况，提出保护名录初选名单，征求社会公众意见，并经专家论证、社会公示等程序，报有批准权的人民政府批准、公布。社会公示期不少于二十日。
> 因不可抗力导致历史文化名城保护对象灭失、严重损毁，或者保护层级、保护类型发生变化，需要变更、退出保护名录的，由市人民政府提出申请，按照名录审批程序报批。

[第 11 条 · 保护名录初选名单的审批前程序 · 查看 Lean 形式化](黄南藏族自治州同仁历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录初选名单的审批前程序。市政府依普查提出初选名单，征求公众意见，经过专家论证与社会公示。社会公示期至少二十日。 -/
def listingPreapproval
    (surveyBasedList publicComments expertReview publicNotice : Bool) (noticeDays : Nat) : Bool :=
  surveyBasedList && publicComments && expertReview && publicNotice && decide (20 ≤ noticeDays)

theorem nineteen_days_insufficient (listed comments reviewed noticed : Bool) :
    listingPreapproval listed comments reviewed noticed 19 = false := by
  cases listed <;> cases comments <;> cases reviewed <;> cases noticed <;> decide

example : listingPreapproval true true true true 20 = true := rfl
example : listingPreapproval true true false true 20 = false := rfl
example : listingPreapproval true true true true 19 = false := rfl
```

</details>

> 第十五条　市人民政府对尚未列入保护名录的历史文化资源，经征求公众意见、专家论证后确认有保护价值的，可以列为预先保护对象，并在十日内向所有权人、管理人或者使用人发出预先保护通知，告知其应当采取的保护措施。
> 预先保护期限最长不超过一年，期限届满仍未纳入保护名录的，预先保护通知自动失效。
> 州、市人民政府应当制定预先保护期间的补偿办法，对因预先保护措施给权利人合法权益造成的直接损失予以合理补偿。

[第 15 条 · 历史文化资源预先保护通知的届满失效 · 查看 Lean 形式化](黄南藏族自治州同仁历史文化名城保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化资源预先保护通知的届满失效。预先保护期限届满且保护对象仍未纳入保护名录时，预先保护通知自动失效。 -/
def preliminaryNoticeExpires (termEnded includedInRegister : Bool) : Bool :=
  termEnded && !includedInRegister

theorem expiry_requires_end_and_no_listing (ended included : Bool) :
    preliminaryNoticeExpires ended included = true ↔ ended = true ∧ included = false := by
  cases ended <;> cases included <;> decide

example : preliminaryNoticeExpires true false = true := rfl
example : preliminaryNoticeExpires true true = false := rfl
example : preliminaryNoticeExpires false false = false := rfl
```

</details>

> 第四十三条　本条例自2026年10月1日起施行。

[第 43 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [黄南藏族自治州城乡社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84)

索引公布日 2022-09-06，施行日 2022-10-01。

> 第六条　州、县（市）人民政府发展改革、财政、民政、卫生健康、教育、民族宗教、公安、应急、司法行政、自然资源、生态环境、住房和城乡建设、文体旅游广电、市场监督管理、农业农村、乡村振兴、林业和草原、信访等部门，应当按照各自职责和本条例规定做好城乡社区治理相关工作。

[第 6 条 · 州、县（市）人民政府部门的职责 · 查看 Lean 形式化](黄南藏族自治州城乡社区治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）人民政府部门的职责。有关部门按各自职责和本条例规定办理城乡社区治理工作。 -/
def departmentGovernanceCompliance (withinDuties compliesWithRegulation : Bool) : Bool :=
  withinDuties && compliesWithRegulation

theorem departmentGovernanceComplianceApplies (withinDuties compliesWithRegulation : Bool) :
    departmentGovernanceCompliance withinDuties compliesWithRegulation = (withinDuties && compliesWithRegulation) := by
  rfl

example : departmentGovernanceCompliance true true = true := by decide
example : departmentGovernanceCompliance false true = false := by decide
```

</details>

> 第十九条　城乡社区应当组织开展平安村庄、平安社区创建活动，加强治安防控网建设，建立治安联防队伍，推行治安联防、平安联创工作机制，建设平安和谐幸福城乡社区。

[第 19 条 · 社区创建活动的组织职责 · 查看 Lean 形式化](黄南藏族自治州城乡社区治理促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区创建活动的组织职责。城乡社区应组织开展平安村庄、平安社区创建活动。 -/
def communityInitiativeDuty (isUrbanOrRuralCommunity isCreationActivity : Bool) : Bool :=
  isUrbanOrRuralCommunity && isCreationActivity

theorem communityInitiativeDutyApplies (isUrbanOrRuralCommunity isCreationActivity : Bool) :
    communityInitiativeDuty isUrbanOrRuralCommunity isCreationActivity = (isUrbanOrRuralCommunity && isCreationActivity) := by
  rfl

example : communityInitiativeDuty true true = true := by decide
example : communityInitiativeDuty true false = false := by decide
```

</details>

> 第二十条　城乡社区应当协助公安、司法行政、民政、卫生健康等部门开展禁毒戒毒、社区矫正、安置帮教和易肇事肇祸精神障碍患者、流动人口、出租房屋管理等工作。

[第 20 条 · 出租房屋和流动人口管理协助 · 查看 Lean 形式化](黄南藏族自治州城乡社区治理促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租房屋和流动人口管理协助。城乡社区应协助有关部门开展流动人口和出租房屋管理工作。 -/
def communityManagementAssistance (isCommunity floatingPopulation rentalHousing : Bool) : Bool :=
  isCommunity && (floatingPopulation || rentalHousing)

theorem communityManagementAssistanceApplies (isCommunity floatingPopulation rentalHousing : Bool) :
    communityManagementAssistance isCommunity floatingPopulation rentalHousing = (isCommunity && (floatingPopulation || rentalHousing)) := by
  rfl

example : communityManagementAssistance true false true = true := by decide
example : communityManagementAssistance true false false = false := by decide
```

</details>

> 第二十二条　城乡社区应当教育引导村(居)民不得以"赔命价、赔血价"等方式自行化解矛盾纠纷，阻碍司法机关执行公务。

[第 22 条 · 社区教育引导职责 · 查看 Lean 形式化](黄南藏族自治州城乡社区治理促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区教育引导职责。城乡社区应就条款所列方式自行化解矛盾纠纷、阻碍司法机关执行公务的行为教育引导村（居）民。 -/
def communityEducationDuty (isCommunity concernsSpecifiedConduct : Bool) : Bool :=
  isCommunity && concernsSpecifiedConduct

theorem communityEducationDutyApplies (isCommunity concernsSpecifiedConduct : Bool) :
    communityEducationDuty isCommunity concernsSpecifiedConduct = (isCommunity && concernsSpecifiedConduct) := by
  rfl

example : communityEducationDuty true true = true := by decide
example : communityEducationDuty true false = false := by decide
```

</details>

> 第三十五条　城乡社区可以依托社区综合服务设施建立志愿者服务站点，搭建志愿者、服务对象和服务项目对接平台，引导社会力量开展以家政服务、文体活动、心理疏导、医疗保健、法律服务、安全宣传教育等内容的社区志愿服务。

[第 35 条 · 社区志愿服务站点建设 · 查看 Lean 形式化](黄南藏族自治州城乡社区治理促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区志愿服务站点建设。城乡社区可以依托社区综合服务设施建立志愿者服务站点。 -/
def volunteerStationAuthorization (isCommunity usesCommunityFacilities : Bool) : Bool :=
  isCommunity && usesCommunityFacilities

theorem volunteerStationAuthorizationApplies (isCommunity usesCommunityFacilities : Bool) :
    volunteerStationAuthorization isCommunity usesCommunityFacilities = (isCommunity && usesCommunityFacilities) := by
  rfl

example : volunteerStationAuthorization true true = true := by decide
example : volunteerStationAuthorization true false = false := by decide
```

</details>

### [黄南藏族自治州平安建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0)

索引公布日 2024-10-29，施行日 2024-12-01。

> 第六条　平安建设实行目标管理责任制。机关、团体、企业事业单位以及其他组织，应当根据工作职责，明确工作目标，确定工作任务、责任部门和责任人。

[第 6 条 · 目标管理责任制 · 查看 Lean 形式化](黄南藏族自治州平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目标管理责任制。适用组织应根据工作职责明确目标并确定任务、责任部门和责任人。 -/
def hasResponsibilityPlan
    (setsGoals setsTasks namesDepartment namesPerson : Bool) : Bool :=
  setsGoals && setsTasks && namesDepartment && namesPerson

theorem missingResponsiblePersonFails (goals tasks department : Bool) :
    hasResponsibilityPlan goals tasks department false = false := by
  simp [hasResponsibilityPlan]

example : hasResponsibilityPlan true true true true = true := by decide
example : hasResponsibilityPlan true true false true = false := by decide
```

</details>

> 第七条　自治州、县（市）人民政府应当将平安建设纳入国民经济和社会发展规划，为平安建设提供必要的经费保障。

[第 7 条 · 自治州、县（市）人民政府的规划与经费职责 · 查看 Lean 形式化](黄南藏族自治州平安建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府的规划与经费职责。政府应将平安建设纳入国民经济和社会发展规划，并提供必要经费保障。 -/
def meetsPlanningAndFundingDuties
    (includedInDevelopmentPlan necessaryFundingProvided : Bool) : Bool :=
  includedInDevelopmentPlan && necessaryFundingProvided

theorem fundingAloneInsufficient :
    meetsPlanningAndFundingDuties false true = false := by decide

example : meetsPlanningAndFundingDuties true true = true := by decide
example : meetsPlanningAndFundingDuties true false = false := by decide
```

</details>

> 第十三条　自治州加强政治安全体系和国家安全人民防线建设，开展反间谍安全防范宣传教育，维护国家政权安全、制度安全和意识形态安全，严密防范和依法打击各种渗透破坏、民族分裂、宗教极端、非法组织、暴力恐怖、宣扬邪教以及其他危害国家安全的违法犯罪活动。

[第 13 条 · 自治州安全教育的行政职责 · 查看 Lean 形式化](黄南藏族自治州平安建设条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州安全教育的行政职责。自治州加强国家安全建设并开展反间谍防范的宣传教育 -/
def securityPublicEducation (prefectureAuthority nationalSecurityProgram counterespionageAwarenessEducation : Bool) : Bool :=
  prefectureAuthority && nationalSecurityProgram && counterespionageAwarenessEducation

theorem securityPublicEducationBoundary :
    securityPublicEducation true true true = true ∧ securityPublicEducation true true false = false := by decide

example : securityPublicEducation true true true = true := by decide
example : securityPublicEducation true true false = false := by decide
```

</details>

### [黄南藏族自治州水资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e)

索引公布日 2022-09-06，施行日 2022-10-01。

> 第六条　州、县（市）、乡（镇）设立总河长湖长，各河湖分级分段分片设立责任河长湖长，负责组织领导和统筹协调水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复和执法监管等工作。

[第 6 条 · 河长湖长的设置及统筹职责 · 查看 Lean 形式化](黄南藏族自治州水资源保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长湖长的设置及统筹职责。州县市乡镇设总河长湖长，分级分段分片设责任河长湖长协调涉水事务 -/
def riverLakeChiefAssignment (prefectureCountyCityOrTownship totalChiefAppointed segmentChiefsAppointed coordinatesWaterProtection : Bool) : Bool :=
  prefectureCountyCityOrTownship && totalChiefAppointed && segmentChiefsAppointed && coordinatesWaterProtection

theorem riverLakeChiefAssignmentBoundary :
    riverLakeChiefAssignment true true true true = true ∧ riverLakeChiefAssignment true true true false = false := by decide

example : riverLakeChiefAssignment true true true true = true := by decide
example : riverLakeChiefAssignment true true true false = false := by decide
```

</details>

> 第二十四条　取水工程或设施应当安装符合国家技术标准的取水计量设施，并按规定进行定期检验，保证其正常运行。
> 未安装计量设施或者计量设施不能正常运行的，取水量按照取水设施最大取水能力计算。

[第 24 条 · 取水设施计量 · 查看 Lean 形式化](黄南藏族自治州水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水设施计量。取水工程或设施未安装计量设施或者计量设施不能正常运行的，按设施最大取水能力计算取水量。 -/
def withdrawalVolume (meterReading : Option Nat) (maximumCapacity : Nat) : Nat :=
  meterReading.getD maximumCapacity

theorem withdrawalVolume_missingReading (maximumCapacity : Nat) :
    withdrawalVolume none maximumCapacity = maximumCapacity := rfl

example : withdrawalVolume none 120 = 120 := rfl
example : withdrawalVolume (some 80) 120 ≠ 120 := by decide
```

</details>

> 第二十五条　有下列情形之一的，禁止新建、扩建、改建地下水取水工程或者设施:
> （一）地表水能够满足用水需要的;
> （二）公共供水管网覆盖范围内能够满足用水需要的;
> （三）地下水开采达到或者超过年度取水计划可采总量控制的;
> （四）因开采地下水引起严重的地面沉降、地表裂缝的;
> （五）地下水水位低于规定控制水位的。

[第 25 条 · 地下水取水工程和设施的新增或改扩建 · 查看 Lean 形式化](黄南藏族自治州水资源保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水取水工程和设施的新增或改扩建。地表水能满足需要、覆盖地区公共管网能满足需要、年度可采总量已达上限、开采引起严重地面沉降或地表裂缝、地下水位低于控制水位，任一成立即禁止新建、扩建或改建。 -/
def groundwaterWorksProhibited
    (surfaceWaterSufficient networkSupplySufficient extractionDamage : Bool)
    (annualExtraction annualLimit groundwaterLevel controlLevel : Nat) : Bool :=
  surfaceWaterSufficient || networkSupplySufficient ||
    decide (annualLimit ≤ annualExtraction) || extractionDamage ||
    decide (groundwaterLevel < controlLevel)

theorem groundwaterWorksProhibited_atAnnualLimit (annualLimit groundwaterLevel controlLevel : Nat) :
    groundwaterWorksProhibited false false false annualLimit annualLimit groundwaterLevel controlLevel =
      true := by
  simp [groundwaterWorksProhibited]

example : groundwaterWorksProhibited false false false 100 100 20 20 = true := by decide
example : groundwaterWorksProhibited false false false 99 100 20 20 = false := by decide
```

</details>

### [黄南藏族自治州草原保护条例](https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72)

索引公布日 2020-07-01，施行日 2020-08-01。

> 第三条　自治州、县（自治县）人民政府组织编制草原保护、建设、利用规划时，应当根据国家和省草原保护规划，划定重点保护区、一般保护区，规定差别化保护标准和措施，向社会公布后组织实施，并建立地方财政投入、补偿和建设机制，保障草原生态保护工作所需经费。

[第 3 条 · 草原规划的公布后实施及经费保障 · 查看 Lean 形式化](黄南藏族自治州草原保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 草原规划的公布后实施及经费保障。草原保护、建设、利用规划应公布后实施，并建立地方财政投入、补偿和建设机制以保障所需经费。 -/
def article3PlanningRequirements (implemented priorPublication fiscalInvestment compensation construction fundsSecured : Bool) : Bool :=
  (!implemented || priorPublication) && (fiscalInvestment && compensation && construction && fundsSecured)

theorem implementation_requires_prior_publication (a b c d : Bool) :
    article3PlanningRequirements true false a b c d = false := by
  simp [article3PlanningRequirements]

example : article3PlanningRequirements true true true true true true = true := by decide
example : article3PlanningRequirements true true true true true false = false := by decide
```

</details>

> 第十九条　组织举办旅游、民族运动会、物资交流会、宗教法会等活动临时占用草原的，主办方应当按照规定程序报批，并采取草原植被保护措施，集中收集处理废弃物，防止污染草原生态环境。

[第 19 条 · 活动临时占用草原的主办方义务 · 查看 Lean 形式化](黄南藏族自治州草原保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动临时占用草原的主办方义务。临时占用草原举办活动时，主办方应按规定程序报批，采取植被保护措施并集中收集处理废弃物。 -/
def article19EventRequirements (temporaryOccupation submittedForApproval protectsVegetation handlesWaste : Bool) : Bool :=
  !temporaryOccupation || (submittedForApproval && protectsVegetation && handlesWaste)

theorem temporary_event_requires_waste_handling (submitted protects : Bool) :
    article19EventRequirements true submitted protects false = false := by
  simp [article19EventRequirements]

example : article19EventRequirements true true true true = true := by decide
example : article19EventRequirements true false true true = false := by decide
```

</details>

### [黄南藏族自治州非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5)

索引公布日 2024-12-25，施行日 2025-03-01。

> 第十一条　境外组织或者个人在自治州行政区域内进行非物质文化遗产调查，应当经省人民政府文化和旅游主管部门批准，并自调查结束之日起三十日内，向省人民政府文化和旅游主管部门提交调查报告和调查中取得的实物图片、资料复制件。
> 境外组织在自治州行政区域内进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行。

[第 11 条 · 境外主体在自治州行政区域内进行非物质文化遗产调查 · 查看 Lean 形式化](黄南藏族自治州非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 境外主体在自治州行政区域内进行非物质文化遗产调查。须经省级文化和旅游主管部门批准并在调查结束后三十日内向该部门提交报告和规定材料，境外组织另须与境内非物质文化遗产学术研究机构合作。 -/
def overseasSurveyCompliant (isOrganization provincialApproval reportToProvince
    objectImages documentCopies domesticResearchPartner : Bool) (elapsedDays : Nat) : Bool :=
  provincialApproval && reportToProvince && objectImages && documentCopies &&
    decide (elapsedDays ≤ 30) && (!isOrganization || domesticResearchPartner)

theorem overseasSurveyRequirements {isOrganization approval report images copies partner : Bool}
    {days : Nat}
    (h : overseasSurveyCompliant isOrganization approval report images copies partner days = true) :
    approval = true ∧ report = true ∧ images = true ∧ copies = true ∧
      days ≤ 30 ∧ (isOrganization = true → partner = true) := by
  simp only [overseasSurveyCompliant, Bool.and_eq_true] at h
  rcases h with ⟨⟨⟨⟨⟨approved, reported⟩, pictured⟩, copied⟩, timely⟩, cooperation⟩
  refine ⟨approved, reported, pictured, copied, of_decide_eq_true timely, ?_⟩
  intro organization
  simpa [organization] using cooperation

example : overseasSurveyCompliant true true true true true true 30 = true := by decide
example : overseasSurveyCompliant true true true true true false 30 = false := by decide
example : overseasSurveyCompliant false true true true true false 31 = false := by decide
```

</details>

> 第十三条　公民、法人和其他组织可以向自治州、县（市）人民政府文化和旅游主管部门提出列入本级非物质文化遗产代表性项目名录的建议或申请。申请主体为非申请项目传承人的，应当获得申请项目传承人的书面授权。

[第 13 条 · 向州或县（市）文化和旅游主管部门申请列入本级代表性项目名录的书面授权条件 · 查看 Lean 形式化](黄南藏族自治州非物质文化遗产保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向州或县（市）文化和旅游主管部门申请列入本级代表性项目名录的书面授权条件。申请主体不是申请项目传承人时，须取得申请项目传承人的书面授权。 -/
def meetsProjectApplicationAuthorization
    (isProjectBearer writtenAuthorizationFromProjectBearer : Bool) : Bool :=
  isProjectBearer || writtenAuthorizationFromProjectBearer

theorem nonBearerNeedsWrittenAuthorization {bearer authorized : Bool}
    (nonBearer : bearer = false)
    (h : meetsProjectApplicationAuthorization bearer authorized = true) :
    authorized = true := by
  simpa [meetsProjectApplicationAuthorization, nonBearer] using h

example : meetsProjectApplicationAuthorization false true = true := by decide
example : meetsProjectApplicationAuthorization false false = false := by decide
example : meetsProjectApplicationAuthorization true false = true := by decide
```

</details>

### [黄南藏族自治州黄河支流保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89)

索引公布日 2025-12-12，施行日 2026-01-01。

> 第三条　黄河支流生态环境保护和流域高质量发展，坚持中国共产党的领导，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，合理利用、保护传承的原则。

[第 3 条 · 黄河支流保护与发展原则 · 查看 Lean 形式化](黄南藏族自治州黄河支流保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 黄河支流保护与发展原则。坚持党的领导，生态优先、绿色发展、量水节水、因地分类、合理利用及保护传承 -/
def tributaryConservationPrinciples (partyLeadership ecologyPriority greenDevelopment waterConservation localClassification appropriateUseAndPreservation : Bool) : Bool :=
  partyLeadership && ecologyPriority && greenDevelopment && waterConservation && localClassification && appropriateUseAndPreservation

theorem tributaryConservationPrinciplesBoundary :
    tributaryConservationPrinciples true true true true true true = true ∧ tributaryConservationPrinciples true true true true true false = false := by decide

example : tributaryConservationPrinciples true true true true true true = true := by decide
example : tributaryConservationPrinciples true true true true true false = false := by decide
```

</details>

> 第十一条　任何单位和个人都有保护黄河支流的义务，有权对违反本条例规定的违法行为进行投诉和举报。
> 自治州、县（市）人民政府及其有关部门应当向社会公布违法行为投诉举报的渠道，对举报人的信息予以保密，保护举报人的合法权益。

[第 11 条 · 第二款，投诉举报管理 · 查看 Lean 形式化](黄南藏族自治州黄河支流保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，投诉举报管理。相关政府和部门应公布渠道、保密举报人信息并保护其合法权益。 -/
def reportingSupport (channelsOpen identityKeptConfidential rightsProtected : Prop) : Prop :=
  channelsOpen ∧ identityKeptConfidential ∧ rightsProtected

theorem reporting_support_requires_rights_protection
    (channelsOpen identityKeptConfidential rightsProtected : Prop)
    (h : reportingSupport channelsOpen identityKeptConfidential rightsProtected) :
    rightsProtected :=
  h.2.2

example : reportingSupport True True True := by simp [reportingSupport]

example : ¬ reportingSupport True False True := by simp [reportingSupport]
```

</details>

> 第二十条　自治州、县（市）人民政府林业和草原主管部门应当以洮河源国家湿地公园、泽库泽曲国家湿地公园等为重点区域开展湿地保护和恢复、湿地监测与退化湿地治理等工作，保障黄河支流生态系统稳定。
> 在湿地范围内依法从事旅游、种植、畜牧、水产养殖等利用活动，应当避免改变湿地的自然状况，并采取措施减轻对湿地生态功能的不利影响。

[第 20 条 · 第二款，湿地内依法利用 · 查看 Lean 形式化](黄南藏族自治州黄河支流保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，湿地内依法利用。以已在湿地范围内依法开展的利用活动为前提，要求避免改变自然状况并采取减轻生态功能不利影响的措施。 -/
def wetlandUseRequirements (naturalConditionPreserved mitigatingMeasuresTaken : Prop) :
    Prop :=
  naturalConditionPreserved ∧ mitigatingMeasuresTaken

theorem mitigation_alone_is_insufficient (naturalConditionPreserved mitigatingMeasuresTaken : Prop)
    (h : ¬ naturalConditionPreserved) :
    ¬ wetlandUseRequirements naturalConditionPreserved mitigatingMeasuresTaken :=
  fun requirements => h requirements.1

example : wetlandUseRequirements True True := by simp [wetlandUseRequirements]

example : ¬ wetlandUseRequirements True False := by simp [wetlandUseRequirements]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黄南藏族自治州不可降解一次性塑料制品管理条例](原文/黄南藏族自治州不可降解一次性塑料制品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L11) · [4](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L27) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [6](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L42) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L10) · [10](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L58) · [11](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L73) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 13 条 · 分句条件义务](条文补录601.lean#L14) · [第 14 条 · 及时办理](条文补录1201.lean#L26) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 17 条 · 推进职责核对](条文补录2801.lean#L13) · [第 18 条 · 并列两项任务](条文补录1101.lean#L13) · [19](黄南藏族自治州不可降解一次性塑料制品管理条例.lean#L89) · [第 20 条 · 及时办理](条文补录1201.lean#L39) · [第 21 条 · 罚款区间](条文补录001.lean#L14) · [第 22 条 · 罚款区间](条文补录001.lean#L28) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 26 条 · 何时开始施行](条文补录001.lean#L42) |
| [黄南藏族自治州人民代表大会及其常务委员会立法条例](原文/黄南藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 11 条 · 行使条件与依据](条文补录2101.lean#L12) · [12](黄南藏族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 16 条 · 明示途径核对](条文补录2701.lean#L12) · [第 17 条 · 社会公开](条文补录1201.lean#L52) · [第 18 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [26](黄南藏族自治州人民代表大会及其常务委员会立法条例.lean#L26) · [第 27 条 · 报告报送要求](条文补录2401.lean#L11) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 30 条 · 过半数](条文补录101.lean#L13) · [第 31 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 32 条 · 条件许可行为](条文补录901.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L15) · [第 34 条 · 征求职责核对](条文补录2801.lean#L26) · [第 35 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 39 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 40 条 · 条件义务](条文补录401.lean#L28) · [第 41 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 42 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 43 条 · 过半数](条文补录101.lean#L26) · [第 44 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 45 条 · 可选决策程序](条文补录3101.lean#L40) · [第 46 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 47 条 · 分句条件义务](条文补录601.lean#L27) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 49 条 · 过半数](条文补录101.lean#L41) · [第 50 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 51 条 · 并列行为核对](条文补录2301.lean#L26) · [第 52 条 · 主体许可行为](条文补录901.lean#L25) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [54](黄南藏族自治州人民代表大会及其常务委员会立法条例.lean#L41) · [第 55 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 56 条 · 期限余量](数值规则.lean#L24) · [第 57 条 · 及时办理](条文补录1201.lean#L65) · [第 58 条 · 义务](行为规范001.lean#L19) · [第 59 条 · 义务](行为规范001.lean#L23) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 61 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 62 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 63 条 · 何时开始施行](条文补录14201.lean#L14) |
| [黄南藏族自治州传统村落保护条例](原文/黄南藏族自治州传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14017.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14037.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14038.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14027.lean#L10) · [第 5 条 · 列举前两项归类核对](条文补录14021.lean#L11) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 7 条 · 指定主体实际经办的核对](条文补录14026.lean#L10) · [第 8 条 · 工作措施与目标分列核对](条文补录14029.lean#L12) · [第 9 条 · 机构身份与应办事项记录](条文补录14027.lean#L28) · [第 10 条 · 转引依据与办理记录](条文补录14024.lean#L10) · [第 11 条 · 转引依据与办理记录](条文补录14024.lean#L26) · [第 12 条 · 义务中的两项关联记录](条文补录14023.lean#L12) · [第 13 条 · 列举前两项分别核对](条文补录14021.lean#L28) · [14](黄南藏族自治州传统村落保护条例.lean#L11) · [第 15 条 · 转引依据与办理记录](条文补录14024.lean#L42) · [第 16 条 · 同一义务下的连续要求记录](条文补录14003.lean#L11) · [第 17 条 · 同一义务下的连续要求记录](条文补录14003.lean#L28) · [第 18 条 · 机构身份与可选事项记录](条文补录14027.lean#L46) · [第 19 条 · 机构身份与应办事项记录](条文补录14027.lean#L64) · [第 20 条 · 按项核对办理要求](条文补录14022.lean#L12) · [第 21 条 · 同句分段核对义务与禁止](条文补录14028.lean#L12) · [第 22 条 · 同句分段核对义务与义务](条文补录14028.lean#L30) · [第 23 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 24 条 · 明列经办方与办理记录](条文补录14002.lean#L12) · [25](黄南藏族自治州传统村落保护条例.lean#L37) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 27 条 · 机构身份与应办事项记录](条文补录14027.lean#L82) · [第 28 条 · 机构身份与应办事项记录](条文补录14027.lean#L100) · [第 29 条 · 机构身份与应办事项记录](条文补录14027.lean#L118) · [第 30 条 · 机构身份与应办事项记录](条文补录14027.lean#L136) · [第 31 条 · 适用语境与履行义务](条文补录14038.lean#L28) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 33 条 · 机构身份与应办事项记录](条文补录14027.lean#L154) · [第 34 条 · 机构身份与应办事项记录](条文补录14027.lean#L172) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 36 条 · 机构身份与应办事项记录](条文补录14027.lean#L190) · [第 37 条 · 指定主体实际经办的核对](条文补录14026.lean#L27) · [第 38 条 · 完整前件与适用依据分支](条文补录14013.lean#L11) · [第 39 条 · 后续条件和初始情形分开核对](条文补录14012.lean#L12) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 41 条 · 履职行为处分核对](条文补录14001.lean#L12) · [第 42 条 · 何时开始施行](条文补录14201.lean#L28) |
| [黄南藏族自治州同仁历史文化名城保护条例](原文/黄南藏族自治州同仁历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14017.lean#L29) · [第 2 条 · 完整前件与适用依据分支](条文补录14013.lean#L28) · [第 3 条 · 适用语境与履行义务](条文补录14038.lean#L45) · [第 4 条 · 机构身份与职责记录](条文补录14027.lean#L208) · [第 5 条 · 机构身份与应办事项记录](条文补录14027.lean#L226) · [第 6 条 · 工作措施与目标分列核对](条文补录14029.lean#L31) · [第 7 条 · 政策表述与事项](条文补录14030.lean#L13) · [第 8 条 · 机构身份与应办事项记录](条文补录14027.lean#L244) · [第 9 条 · 转引依据与办理记录](条文补录14024.lean#L58) · [第 10 条 · 列举事项的分项归属](条文补录14018.lean#L12) · [11](黄南藏族自治州同仁历史文化名城保护条例.lean#L11) · [第 12 条 · 机构身份与应办事项记录](条文补录14027.lean#L262) · [第 13 条 · 机构身份与应办事项记录](条文补录14027.lean#L280) · [第 14 条 · 指定主体实际经办的核对](条文补录14026.lean#L44) · [15](黄南藏族自治州同仁历史文化名城保护条例.lean#L30) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 单项禁止记录核对](条文补录14009.lean#L12) · [第 18 条 · 前件与履行记录](条文补录14016.lean#L12) · [第 19 条 · 列举禁令的行为命中](条文补录14018.lean#L29) · [第 20 条 · 制度运行与推行核对](条文补录14802.lean#L11) · [第 21 条 · 列举前两项分别核对](条文补录14021.lean#L45) · [第 22 条 · 列举前两项分别核对](条文补录14021.lean#L62) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 24 条 · 机构身份与应办事项记录](条文补录14027.lean#L298) · [第 25 条 · 机构身份与应办事项记录](条文补录14027.lean#L316) · [第 26 条 · 义务履行逐份记录核对](条文补录14035.lean#L12) · [第 27 条 · 义务和禁令分句分别核对](条文补录14039.lean#L12) · [第 28 条 · 适用语境与履行义务](条文补录14038.lean#L62) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 30 条 · 政策表述与事项](条文补录14030.lean#L27) · [第 31 条 · 机构身份与应办事项记录](条文补录14027.lean#L334) · [第 32 条 · 正向行为及其限定核对](条文补录14034.lean#L12) · [第 33 条 · 正向行为及其限定核对](条文补录14034.lean#L28) · [第 34 条 · 机构身份与应办事项记录](条文补录14027.lean#L352) · [第 35 条 · 机构身份与应办事项记录](条文补录14027.lean#L370) · [第 36 条 · 机构身份与应办事项记录](条文补录14027.lean#L388) · [第 37 条 · 指定主体实际经办的核对](条文补录14026.lean#L61) · [第 38 条 · 履职行为处分核对](条文补录14001.lean#L26) · [第 39 条 · 后续条件和初始情形分开核对](条文补录14012.lean#L30) · [第 40 条 · 处分对象与直接责任核对](条文补录14015.lean#L11) · [第 41 条 · 责令事项及前提核对](条文补录14014.lean#L11) · [第 42 条 · 处理依据转引核对](条文补录14014.lean#L29) · [43](施行日期.lean#L1) |
| [黄南藏族自治州城乡社区治理促进条例](原文/黄南藏族自治州城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [6](黄南藏族自治州城乡社区治理促进条例.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 并列三项任务](条文补录1101.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L30) · [第 13 条 · 两项禁止](条文补录601.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L34) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 16 条 · 义务](行为规范001.lean#L38) · [第 17 条 · 指导职责核对](条文补录2801.lean#L65) · [第 18 条 · 引导职责核对](条文补录2801.lean#L78) · [19](黄南藏族自治州城乡社区治理促进条例.lean#L26) · [20](黄南藏族自治州城乡社区治理促进条例.lean#L41) · [第 21 条 · 义务](行为规范001.lean#L42) · [22](黄南藏族自治州城乡社区治理促进条例.lean#L56) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 25 条 · 指导职责核对](条文补录2801.lean#L91) · [第 26 条 · 协助职责核对](条文补录2801.lean#L104) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 28 条 · 并列两项任务](条文补录1101.lean#L39) · [第 29 条 · 并列三项任务](条文补录1101.lean#L52) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 31 条 · 指导职责核对](条文补录2801.lean#L117) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 33 条 · 义务](行为规范001.lean#L46) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L40) · [35](黄南藏族自治州城乡社区治理促进条例.lean#L71) · [第 36 条 · 义务](行为规范001.lean#L50) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 39 条 · 并列四项任务](条文补录1101.lean#L65) · [第 40 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 44 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 45 条 · 并列两项任务](条文补录1101.lean#L78) · [第 46 条 · 立即办理](条文补录1201.lean#L78) · [第 47 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 49 条 · 责任转致核对](条文补录3301.lean#L26) · [第 50 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 52 条 · 何时开始施行](条文补录001.lean#L55) |
| [黄南藏族自治州平安建设条例](原文/黄南藏族自治州平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14017.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14037.lean#L26) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 5 条 · 制度运行与推行核对](条文补录14025.lean#L11) · [6](黄南藏族自治州平安建设条例.lean#L11) · [7](黄南藏族自治州平安建设条例.lean#L27) · [第 8 条 · 职责清单中适用项目的记录](条文补录14018.lean#L46) · [第 9 条 · 机构身份与应办事项记录](条文补录14027.lean#L406) · [第 10 条 · 义务和禁令分句分别核对](条文补录14039.lean#L28) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 12 条 · 与字限定与同案行为核对](条文补录14010.lean#L11) · [13](黄南藏族自治州平安建设条例.lean#L52) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 15 条 · 机构身份与应办事项记录](条文补录14027.lean#L424) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 18 条 · 加强工作](条文补录14006.lean#L12) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 20 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 21 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 23 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 24 条 · 会同办理](条文补录14032.lean#L13) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 26 条 · 适用语境与履行义务](条文补录14038.lean#L79) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 29 条 · 适用语境与履行义务](条文补录14038.lean#L96) · [第 30 条 · 同一义务下的连续要求记录](条文补录14003.lean#L45) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 32 条 · 机构身份与应办事项记录](条文补录14027.lean#L442) · [第 33 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 35 条 · 机构身份与应办事项记录](条文补录14027.lean#L460) · [第 36 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 38 条 · 机构身份与应办事项记录](条文补录14027.lean#L478) · [第 39 条 · 机构身份与应办事项记录](条文补录14027.lean#L496) · [第 40 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 41 条 · 正向行为及其限定核对](条文补录14034.lean#L44) · [第 42 条 · 政策表述与事项](条文补录14030.lean#L41) · [第 43 条 · 制度建立和完善分项核对](条文补录14025.lean#L26) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 45 条 · 适用语境与履行义务](条文补录14038.lean#L113) · [第 46 条 · 何时开始施行](条文补录14201.lean#L42) |
| [黄南藏族自治州水资源保护条例](原文/黄南藏族自治州水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14017.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14037.lean#L41) · [第 3 条 · 同一义务下的连续要求记录](条文补录14003.lean#L62) · [第 4 条 · 机构身份与应办事项记录](条文补录14027.lean#L514) · [第 5 条 · 机构身份与职责记录](条文补录14027.lean#L532) · [6](黄南藏族自治州水资源保护条例.lean#L61) · [第 7 条 · 主语或事项与履行记录](条文补录14016.lean#L30) · [第 8 条 · 工作措施与目标分列核对](条文补录14029.lean#L50) · [第 9 条 · 指定事件之后的办理记录](条文补录14019.lean#L10) · [第 10 条 · 应为事项正反记录核对](条文补录14011.lean#L12) · [第 11 条 · 机构身份与应办事项记录](条文补录14027.lean#L550) · [第 12 条 · 机构身份与应办事项记录](条文补录14027.lean#L568) · [第 13 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [第 14 条 · 机构身份与应办事项记录](条文补录14027.lean#L586) · [第 15 条 · 主语或事项与履行记录](条文补录14016.lean#L48) · [第 16 条 · 机构身份与应办事项记录](条文补录14027.lean#L604) · [第 17 条 · 同句分段核对禁止与禁止](条文补录14028.lean#L48) · [第 18 条 · 完整前件与应办分支](条文补录14013.lean#L45) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 20 条 · 机构身份与应办事项记录](条文补录14027.lean#L622) · [第 21 条 · 机构身份与应办事项记录](条文补录14027.lean#L640) · [第 22 条 · 指定主体实际经办的核对](条文补录14026.lean#L78) · [第 23 条 · 明列经办方与办理记录](条文补录14002.lean#L27) · [24](黄南藏族自治州水资源保护条例.lean#L11) · [25](黄南藏族自治州水资源保护条例.lean#L26) · [第 26 条 · 指定事件之后的办理记录](条文补录14019.lean#L26) · [第 27 条 · 机构身份与应办事项记录](条文补录14027.lean#L658) · [第 28 条 · 同句分段核对义务与禁止](条文补录14028.lean#L66) · [第 29 条 · 机构身份与应办事项记录](条文补录14027.lean#L676) · [第 30 条 · 同句分段核对义务与禁止](条文补录14028.lean#L84) · [第 31 条 · 机构身份与应办事项记录](条文补录14027.lean#L694) · [第 32 条 · 指定主体实际经办的核对](条文补录15001.lean#L10) · [第 33 条 · 机构身份与应办事项记录](条文补录14027.lean#L712) · [第 34 条 · 机构身份与应办事项记录](条文补录14027.lean#L730) · [第 35 条 · 机构身份与应办事项记录](条文补录14027.lean#L748) · [第 36 条 · 机构身份与应办事项记录](条文补录14027.lean#L766) · [第 37 条 · 机构身份与应办事项记录](条文补录14027.lean#L784) · [第 38 条 · 机构身份与应办事项记录](条文补录14027.lean#L802) · [第 39 条 · 机构身份与应办事项记录](条文补录14027.lean#L820) · [第 40 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 41 条 · 适用语境与禁止行为](条文补录14038.lean#L130) · [第 42 条 · 指定主体实际经办的核对](条文补录14026.lean#L95) · [第 43 条 · 适用语境与履行义务](条文补录14038.lean#L147) · [第 44 条 · 履行时间限定核对](条文补录14004.lean#L10) · [第 45 条 · 同句分段核对义务与义务](条文补录14028.lean#L102) · [第 46 条 · 处理依据转引核对](条文补录14014.lean#L47) · [第 47 条 · 责令事项及前提核对](条文补录14014.lean#L65) · [第 48 条 · 处分对象与直接责任核对](条文补录14015.lean#L27) · [第 49 条 · 何时开始施行](条文补录14201.lean#L56) |
| [黄南藏族自治州草原保护条例](原文/黄南藏族自治州草原保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72) | 33 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14037.lean#L56) · [3](黄南藏族自治州草原保护条例.lean#L11) · [第 4 条 · 单项政策用词核对](条文补录14031.lean#L10) · [第 5 条 · 正向行为及其限定核对](条文补录14034.lean#L60) · [第 6 条 · 机构身份与应办事项记录](条文补录14027.lean#L838) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 8 条 · 适用语境与履行义务](条文补录14038.lean#L164) · [第 9 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 10 条 · 同一记录办理事项核对](条文补录14005.lean#L11) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 12 条 · 机构身份与应办事项记录](条文补录14027.lean#L856) · [第 13 条 · 同一义务下的连续要求记录](条文补录14003.lean#L79) · [第 14 条 · 机构身份与应办事项记录](条文补录14027.lean#L874) · [第 15 条 · 机构身份与应办事项记录](条文补录14027.lean#L892) · [第 16 条 · 机构身份与应办事项记录](条文补录14027.lean#L910) · [第 17 条 · 加强工作](条文补录14006.lean#L25) · [第 18 条 · 对字限定与同案行为核对](条文补录14010.lean#L26) · [19](黄南藏族自治州草原保护条例.lean#L26) · [第 20 条 · 工作措施与目标分列核对](条文补录14029.lean#L69) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 22 条 · 处理依据转引核对](条文补录14014.lean#L83) · [第 23 条 · 后续条件和初始情形分开核对](条文补录14012.lean#L48) · [第 24 条 · 列举情形择一核对](条文补录14007.lean#L11) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 26 条 · 责令事项及前提核对](条文补录14014.lean#L101) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 28 条 · 责令事项及前提核对](条文补录14014.lean#L119) · [第 29 条 · 责令事项及前提核对](条文补录14014.lean#L137) · [第 30 条 · 依法办理主体核对](条文补录14020.lean#L12) · [第 31 条 · 责令事项及前提核对](条文补录14014.lean#L155) · [第 32 条 · 责令事项及前提核对](条文补录14014.lean#L173) · [第 33 条 · 何时开始施行](条文补录14201.lean#L70) |
| [黄南藏族自治州非物质文化遗产保护条例](原文/黄南藏族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14017.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14037.lean#L71) · [第 3 条 · 完整前件与适用依据分支](条文补录14013.lean#L62) · [第 4 条 · 主语或事项与履行记录](条文补录14016.lean#L66) · [第 5 条 · 机构身份与职责记录](条文补录14027.lean#L928) · [第 6 条 · 职责清单中适用项目的记录](条文补录14018.lean#L63) · [第 7 条 · 适用语境与履行义务](条文补录14038.lean#L181) · [第 8 条 · 同一义务下的连续要求记录](条文补录14003.lean#L96) · [第 9 条 · 同一义务下的连续要求记录](条文补录14003.lean#L113) · [第 10 条 · 转引依据与办理记录](条文补录14024.lean#L74) · [11](黄南藏族自治州非物质文化遗产保护条例.lean#L11) · [第 12 条 · 适用语境与履行义务](条文补录14038.lean#L198) · [13](黄南藏族自治州非物质文化遗产保护条例.lean#L37) · [第 14 条 · 并列主体的禁止行为](条文补录14033.lean#L11) · [第 15 条 · 并列主体的禁止行为](条文补录14033.lean#L26) · [第 16 条 · 适用语境与履行义务](条文补录14038.lean#L215) · [第 17 条 · 完整前件与指定办理分支](条文补录14013.lean#L79) · [第 18 条 · 指定主体实际经办的核对](条文补录14026.lean#L112) · [第 19 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 20 条 · 正向行为及其限定核对](条文补录14034.lean#L76) · [第 21 条 · 同一义务下的连续要求记录](条文补录14003.lean#L130) · [第 22 条 · 两项措施逐项核对](条文补录14029.lean#L88) · [第 23 条 · 机构身份与应办事项记录](条文补录14027.lean#L946) · [第 24 条 · 主语或事项与履行记录](条文补录14016.lean#L84) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 26 条 · 同句分段核对义务与禁止](条文补录14028.lean#L120) · [第 27 条 · 适用语境与履行义务](条文补录14038.lean#L232) · [第 28 条 · 义务和禁令分句分别核对](条文补录14039.lean#L44) · [第 29 条 · 正向行为及其限定核对](条文补录14034.lean#L92) · [第 30 条 · 适用语境与履行义务](条文补录14038.lean#L249) · [第 31 条 · 适用语境与履行义务](条文补录14038.lean#L266) · [第 32 条 · 同一义务下的连续要求记录](条文补录14003.lean#L147) · [第 33 条 · 明示承办与办理环节](条文补录14008.lean#L10) · [第 34 条 · 刑事责任分支](条文补录14036.lean#L13) · [第 35 条 · 处分对象及认定核对](条文补录14014.lean#L191) · [第 36 条 · 处理依据转引核对](条文补录14014.lean#L209) · [第 37 条 · 何时开始施行](条文补录27401.lean#L14) |
| [黄南藏族自治州黄河支流保护条例](原文/黄南藏族自治州黄河支流保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14017.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14037.lean#L86) · [3](黄南藏族自治州黄河支流保护条例.lean#L59) · [第 4 条 · 适用语境与履行义务](条文补录14038.lean#L283) · [第 5 条 · 指定主体实际经办的核对](条文补录14026.lean#L129) · [第 6 条 · 指定主体实际经办的核对](条文补录14026.lean#L146) · [第 7 条 · 适用语境与履行义务](条文补录14038.lean#L300) · [第 8 条 · 适用语境与履行义务](条文补录14038.lean#L317) · [第 9 条 · 适用语境与选择办理](条文补录14038.lean#L334) · [第 10 条 · 适用语境与履行义务](条文补录14038.lean#L351) · [11](黄南藏族自治州黄河支流保护条例.lean#L11) · [第 12 条 · 同一义务下的连续要求记录](条文补录14003.lean#L164) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 14 条 · 同一义务下的连续要求记录](条文补录14003.lean#L181) · [第 15 条 · 机构身份与可选事项记录](条文补录14027.lean#L964) · [第 16 条 · 同句分段核对义务与义务](条文补录14028.lean#L138) · [第 17 条 · 适用语境与履行义务](条文补录14038.lean#L368) · [第 18 条 · 适用语境与禁止行为](条文补录14038.lean#L385) · [第 19 条 · 加强工作](条文补录14006.lean#L38) · [20](黄南藏族自治州黄河支流保护条例.lean#L30) · [第 21 条 · 机构身份与应办事项记录](条文补录14027.lean#L982) · [第 22 条 · 同一义务下的连续要求记录](条文补录14003.lean#L198) · [第 23 条 · 适用语境与履行义务](条文补录14038.lean#L402) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 25 条 · 适用语境与履行义务](条文补录14038.lean#L419) · [第 26 条 · 同一义务下的连续要求记录](条文补录14003.lean#L215) · [第 27 条 · 同一义务下的连续要求记录](条文补录14003.lean#L232) · [第 28 条 · 同一义务下的连续要求记录](条文补录14003.lean#L249) · [第 29 条 · 同一义务下的连续要求记录](条文补录14003.lean#L266) · [第 30 条 · 适用语境与履行义务](条文补录14038.lean#L436) · [第 31 条 · 适用语境与履行义务](条文补录14038.lean#L453) · [第 32 条 · 同一义务下的连续要求记录](条文补录14003.lean#L283) · [第 33 条 · 处分对象及认定核对](条文补录14014.lean#L227) · [第 34 条 · 处理依据转引核对](条文补录14014.lean#L245) · [第 35 条 · 何时开始施行](条文补录14201.lean#L84) |
