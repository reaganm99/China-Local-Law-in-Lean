# 甘孜藏族自治州地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 6 件**　共归档 6 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 232 / 232 个可计条号，其中 227 条涉及具体规则，另有 5 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [甘孜藏族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10)

按索引 2025-04-02 公布版本，2025-04-02 施行。

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](甘孜藏族自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [甘孜藏族自治州传统村落保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f)

索引公布日 2022-08-04，施行日 2022-10-01。

> 第十五条　传统村落保护与利用规划报送审批前，县（市）住房城乡建设主管部门应当将规划草案予以公示，广泛征求专家和公众意见，并经村民会议或者村民代表会议讨论同意。
> 州级传统村落保护与利用规划经县（市）人民政府批准之日起三十日内向社会公布。
> 经批准的传统村落保护与利用规划，不得擅自修改；依法确需修改的，应当按照原审批程序报送审批。

[第 15 条 · 传统村落保护与利用规划报送审批前 · 查看 Lean 形式化](甘孜藏族自治州传统村落保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统村落保护与利用规划报送审批前。县（市）住房城乡建设主管部门公示草案并征求专家和公众意见，且经村民会议或村民代表会议讨论同意。 -/
def preSubmissionComplete (published experts publicComments villageMeeting representativeMeeting : Bool) : Bool :=
  published && experts && publicComments && (villageMeeting || representativeMeeting)

theorem submission_requires_publication_and_consultation
    (published experts publicComments villageMeeting representativeMeeting : Bool)
    (h : preSubmissionComplete published experts publicComments villageMeeting representativeMeeting = true) :
    published = true ∧ experts = true ∧ publicComments = true := by
  cases published <;> cases experts <;> cases publicComments <;> simp_all [preSubmissionComplete]

example : preSubmissionComplete true true true false true = true := rfl
example : preSubmissionComplete true true false true false = false := rfl
example : preSubmissionComplete true true true false false = false := rfl
```

</details>

> 第十九条　对非传统村落内尚存可移动的零星传统建（构）筑物构件、石刻、红色资源代表性实物等，经县级以上文物主管部门认定具有较大历史、科学、艺术价值的，在征得所有权人同意后可以迁移到传统村落中实施保护。

[第 19 条 · 非传统村落内尚存的条文所列可移动实物 · 查看 Lean 形式化](甘孜藏族自治州传统村落保护与利用条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非传统村落内尚存的条文所列可移动实物。县级以上文物主管部门认定具有条文所定价值并征得所有权人同意后，可迁往传统村落实施保护。 -/
def protectiveRelocationAllowed
    (outsideTraditionalVillage eligibleMovableItem qualifiedValueFinding ownerConsent : Bool) : Bool :=
  outsideTraditionalVillage && eligibleMovableItem && qualifiedValueFinding && ownerConsent

theorem relocation_requires_owner_consent (outside item finding : Bool) :
    protectiveRelocationAllowed outside item finding false = false := by
  simp [protectiveRelocationAllowed]

example : protectiveRelocationAllowed true true true true = true := rfl
example : protectiveRelocationAllowed true true false true = false := rfl
```

</details>

### [甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7)

索引公布日 2020-06-23，施行日 2020-09-01。

> 第一条　为了规范河道采砂行为，保障河道防洪和涉河工程安全，维护河道河势稳定，保护河道生态环境，根据《中华人民共和国民族区域自治法》《中华人民共和国河道管理条例》《四川省河道采砂管理条例》《甘孜藏族自治州自治条例》等法律法规的规定，结合甘孜藏族自治州（以下简称自治州）实际，制定本补充规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规制秩序、保障防洪和涉河工程安全、维持河势稳定及保护河道生态 -/
inductive SandMiningPurpose where
  | regulateMining | floodSafety | projectSafety | channelStability | ecology
  deriving DecidableEq

def statedMiningPurposes : List SandMiningPurpose :=
  [.regulateMining, .floodSafety, .projectSafety, .channelStability, .ecology]

theorem safetyAndStabilityAreSeparatePurposes :
    SandMiningPurpose.floodSafety ∈ statedMiningPurposes ∧
    SandMiningPurpose.projectSafety ∈ statedMiningPurposes ∧
    SandMiningPurpose.channelStability ∈ statedMiningPurposes ∧
    SandMiningPurpose.projectSafety ≠ SandMiningPurpose.channelStability := by decide

example : SandMiningPurpose.ecology ∈ statedMiningPurposes := by decide
example : statedMiningPurposes ≠ [.regulateMining] := by decide
```

</details>

> 第二条　在自治州行政区域内从事河道采砂及其管理活动，适用本补充规定。
> 本补充规定所称河道，包括天然水道、人工水道、湖泊、水库、行洪区、蓄洪区、滞洪区等。

[第 2 条 · 地域和事项 · 查看 Lean 形式化](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和事项。适用于州行政区域内河道采砂及管理活动，河道定义所列类别为例示 -/
inductive SandMiningActivity where
  | extraction | administration | unrelated
  deriving DecidableEq

inductive NamedWaterBody where
  | naturalChannel | artificialChannel | lake | reservoir
  | floodConveyance | floodStorage | floodDetention
  deriving DecidableEq

def listedWaterBodies : List NamedWaterBody :=
  [.naturalChannel, .artificialChannel, .lake, .reservoir,
   .floodConveyance, .floodStorage, .floodDetention]

def supplementApplies (withinPrefecture riverActivity : Bool)
    (activity : SandMiningActivity) : Bool :=
  withinPrefecture && riverActivity && decide (activity ≠ .unrelated)

theorem managementInAutonomousPrefectureCovered :
    supplementApplies true true .administration = true := by decide

example : supplementApplies false true .administration = false := by decide
example : supplementApplies true false .extraction = false := by decide
example : NamedWaterBody.floodDetention ∈ listedWaterBodies := by decide
```

</details>

> 第二十一条　自治州、县（市）人民政府水行政主管部门履行河道采砂管理工作职责所需经费，由同级地方财政通过一般公共预算安排予以保障。

[第 21 条 · 经费保障 · 查看 Lean 形式化](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费保障。自治州或者县（市）水行政主管部门履行河道采砂管理职责的经费由同级地方财政通过一般公共预算安排 -/
inductive WaterAuthorityLevel where
  | prefecture | countyOrCity
  deriving DecidableEq

inductive SandMiningBudget where
  | generalPublic | other
  deriving DecidableEq

def hasRequiredFundingRoute
    (authority treasury : WaterAuthorityLevel) (budget : SandMiningBudget) : Bool :=
  decide (authority = treasury ∧ budget = .generalPublic)

theorem eachWaterAuthorityUsesItsOwnLevelBudget (level : WaterAuthorityLevel) :
    hasRequiredFundingRoute level level .generalPublic = true := by
  cases level <;> decide

example : hasRequiredFundingRoute .countyOrCity .prefecture .generalPublic = false := by decide
example : hasRequiredFundingRoute .prefecture .prefecture .other = false := by decide
```

</details>

> 第二十二条　河道采砂监督管理部门及其工作人员不履行河道采砂监管职责，造成生态环境损害的，按照有关规定追究责任。

[第 22 条 · 监管失职责任 · 查看 Lean 形式化](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管失职责任。监督管理部门或其工作人员不履行监管职责并造成生态环境损害，按有关规定追责 -/
inductive SandMiningActor where
  | supervisoryDepartment | supervisoryStaff | other
  deriving DecidableEq

def triggersSandMiningAccountability (actor : SandMiningActor)
    (failedDuty causedEcologicalDamage : Bool) : Bool :=
  decide (actor ≠ .other) && failedDuty && causedEcologicalDamage

theorem supervisoryFailureCausingEcologicalDamageTriggersAccountability :
    triggersSandMiningAccountability .supervisoryDepartment true true = true ∧
    triggersSandMiningAccountability .supervisoryStaff true true = true := by decide

example : triggersSandMiningAccountability .supervisoryStaff true false = false := by decide
example : triggersSandMiningAccountability .other true true = false := by decide
```

</details>

> 第二十八条　本补充规定自2020年9月1日起施行。

[第 28 条 · 施行起点 · 查看 Lean 形式化](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。2020年9月1日起施行 -/
def reachedSandMiningCommencement (year month day : Nat) : Bool :=
  decide (2020 < year ∨
    year = 2020 ∧ (9 < month ∨ month = 9 ∧ 1 ≤ day))

theorem sandMiningSupplementCommencementBoundary :
    reachedSandMiningCommencement 2020 9 1 = true ∧
    reachedSandMiningCommencement 2020 8 31 = false := by decide

example : reachedSandMiningCommencement 2020 9 1 = true := by decide
example : reachedSandMiningCommencement 2020 8 31 = false := by decide
```

</details>

### [甘孜藏族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc)

索引公布日 2023-12-05，施行日 2024-03-05。

> 第二十二条　行政执法人员应当严格、规范、公正、文明执法，执行职务时按照规定出示执法证件，全程记录执法过程，仪容严整、语言文明。

[第 22 条 · 行政执法人员执行职务时的证件与记录程序 · 查看 Lean 形式化](甘孜藏族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法人员执行职务时的证件与记录程序。按规定出示执法证件，并全程记录执法过程。 -/
def enforcementProcedure (credentialShown fullRecord : Bool) : Bool :=
  credentialShown && fullRecord

theorem incompleteRecordFails (credentialShown : Bool) :
    enforcementProcedure credentialShown false = false := by
  cases credentialShown <;> decide

example : enforcementProcedure true true = true := by decide
example : enforcementProcedure true false = false := by decide
```

</details>

> 第三十一条　自治州、县（市）人民政府及有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为。对举报人、投诉人的身份信息等应当予以保密。
> 任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻，对不履行文明行为促进工作职责或者不听劝阻的情况可以向有关部门投诉、举报。

[第 31 条 · 自治州、县（市）人民政府及有关部门的投诉举报办理 · 查看 Lean 形式化](甘孜藏族自治州文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府及有关部门的投诉举报办理。建立举报、投诉、查处制度，公布举报投诉渠道，及时受理和查处，并保护投诉举报人身份信息。 -/
def complaintProcedure
    (systemEstablished channelsPublic promptHandling identityProtected : Bool) : Bool :=
  systemEstablished && channelsPublic && promptHandling && identityProtected

theorem identityProtectionRequired (identityProtected : Bool) :
    complaintProcedure true true true identityProtected = identityProtected := by
  cases identityProtected <;> decide

example : complaintProcedure true true true true = true := by decide
example : complaintProcedure true true true false = false := by decide
```

</details>

### [甘孜藏族自治州森林草原防灭火条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454)

索引公布日 2021-01-28，施行日 2021-02-01。

> 第三条　森林草原防灭火工作坚持人民至上、生命至上、预防为主、防灭结合、科学扑救、安全第一的方针，坚持政府领导、部门协作、分级负责、分级响应、属地管理、社会参与的原则。

[第 3 条 · 治理原则 · 查看 Lean 形式化](甘孜藏族自治州森林草原防灭火条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理原则。防灭火行政组织坚持政府领导、部门协作、分级负责及响应、属地管理与社会参与。 -/
def wildfireGovernance3 (governmentLead interdepartmental gradedResponsibility gradedResponse territorialAdministration socialParticipation : Bool) : Bool := governmentLead && interdepartmental && gradedResponsibility && gradedResponse && territorialAdministration && socialParticipation
theorem wildfireGovernance3Positive : wildfireGovernance3 true true true true true true = true := rfl
example : wildfireGovernance3 true true true true true true = true := rfl
example : wildfireGovernance3 true false true true true true = false := rfl
```

</details>

> 第四条　自治州、县（市）人民政府应当将森林草原防灭火基础设施建设等纳入国民经济和社会发展规划及年度工作计划；将森林草原火灾预防、扑救、装备和队伍建设等经费列入本级预算，安排专项经费，并根据实际需要逐年增加。
> 鼓励探索和建立森林草原防灭火多元化的社会投入机制。

[第 4 条 · 规划与经费 · 查看 Lean 形式化](甘孜藏族自治州森林草原防灭火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划与经费。基础设施纳入两类规划，经费纳入预算并设专项；实际需要增加时安排增加。 -/
def budgetReady (developmentPlan annualPlan budget special needIncrease increased : Bool) : Bool :=
  developmentPlan && annualPlan && budget && special && (!needIncrease || increased)

theorem noIncreaseFailsWhenNeeded (developmentPlan annualPlan budget special : Bool) :
    budgetReady developmentPlan annualPlan budget special true false = false := by
  simp [budgetReady]

example : budgetReady true true true true false false = true := by decide
example : budgetReady true false true true true true = false := by decide
```

</details>

> 第五条　森林草原防灭火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林草原防灭火联防联灭机制，确定联防联灭区域，建立联防联灭制度，明确联防联灭职责，实行信息共享，共同做好联防联灭区域内的森林草原防灭火工作。

[第 5 条 · 跨区域行政协作 · 查看 Lean 形式化](甘孜藏族自治州森林草原防灭火条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域行政协作。工作涉及至少两个行政区域时，要求有关政府建立联防联灭机制并落实区域、制度、职责、信息共享和协作。 -/
def coordinationReady
    (regions : Nat) (mechanism area rules duties sharing jointWork : Bool) : Bool :=
  if 2 ≤ regions then mechanism && area && rules && duties && sharing && jointWork
  else true

theorem crossRegionWithoutSharingFails (regions : Nat) (covered : 2 ≤ regions)
    (mechanism area rules duties jointWork : Bool) :
    coordinationReady regions mechanism area rules duties false jointWork = false := by
  simp [coordinationReady, covered]

example : coordinationReady 2 true true true true true true = true := by decide
example : coordinationReady 3 true true true true false true = false := by decide
```

</details>

> 第十二条　村（居）民委员会应当协助做好本辖区森林草原防火工作，将森林草原防火纳入村规民约、居民公约，并按照森林草原火灾应急预案和森林草原火灾应急处置办法的规定，协助做好森林草原火灾应急处置工作。

[第 12 条 · 全文 · 查看 Lean 形式化](甘孜藏族自治州森林草原防灭火条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。村居委员会分别在本辖区协助防火，纳入公约并依预案协助处置。 -/
def villageFireCommitteeDuty12 (villageCommittee residentsCommittee withinArea assistsPrevention includesCommunityRules assistsUnderEmergencyPlan : Bool) : Bool := (villageCommittee || residentsCommittee) && withinArea && assistsPrevention && includesCommunityRules && assistsUnderEmergencyPlan
theorem villageFireCommitteeDuty12Positive : villageFireCommitteeDuty12 false true true true true true = true := rfl
example : villageFireCommitteeDuty12 false true true true true true = true := rfl
example : villageFireCommitteeDuty12 true false true true false true = false := rfl
```

</details>

### [甘孜藏族自治州饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b)

索引公布日 2025-11-28，施行日 2026-03-11。

> 第五条　自治州、县（市）人民政府负责本行政区域内饮用水水源的保护和管理工作，应当将饮用水水源保护纳入当地国民经济和社会发展规划、国土空间规划和水资源综合规划，并将饮用水水源保护经费纳入本级预算，加大对饮用水水源保护工作的投入，建立健全饮用水水源保护部门联动制度和重大事项会商机制，落实饮用水水源安全监管、检查巡查制度，实行目标责任制和考核评价制度。
> 乡（镇）人民政府、街道办事处根据各自职责做好本行政区域内饮用水水源保护相关工作。

[第 5 条 · 州、县（市）人民政府的规划与预算义务 · 查看 Lean 形式化](甘孜藏族自治州饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）人民政府的规划与预算义务。饮用水水源保护应纳入三类规划，保护经费应纳入本级预算。 -/
def planningBudgetMet (development spatial water budget : Bool) : Bool :=
  development && spatial && water && budget

theorem planning_without_budget_fails (development spatial water : Bool) :
    planningBudgetMet development spatial water false = false := by
  simp [planningBudgetMet]

example : planningBudgetMet true true true true = true := by decide
example : planningBudgetMet true true false true = false := by decide
```

</details>

> 第十四条　自治州、县（市）人民政府应当按照权责统一、合理补偿和谁受益、谁补偿的原则，建立健全财政纵向补偿、县（市）间横向补偿和市场机制补偿等饮用水水源地生态保护补偿机制，鼓励探索资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多元化补偿方式，促进饮用水水源保护区和相关地区的协调发展。

[第 14 条 · 州、县（市）人民政府的生态保护补偿机制 · 查看 Lean 形式化](甘孜藏族自治州饮用水水源保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）人民政府的生态保护补偿机制。财政纵向补偿、县（市）间横向补偿和市场机制补偿是条文明列的机制；多元化补偿方式属于鼓励探索事项。 -/
def listedCompensationMechanisms (fiscalVertical interCounty market : Bool) : Bool :=
  fiscalVertical && interCounty && market

theorem listed_mechanisms_need_horizontal (vertical market : Bool) :
    listedCompensationMechanisms vertical false market = false := by
  simp [listedCompensationMechanisms]

example : listedCompensationMechanisms true true true = true := by decide
example : listedCompensationMechanisms true false true = false := by decide
```

</details>

> 第二十九条　本条例自2026年3月11日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260311 day

theorem boundary : ¬ started 20260310 ∧ started 20260311 := by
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
| [甘孜藏族自治州人民代表大会及其常务委员会立法条例](原文/甘孜藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 主体许可行为](条文补录901.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 13 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 23 条 · 并列行为核对](条文补录2301.lean#L40) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 条件义务](条文补录401.lean#L54) · [第 27 条 · 日数余量](条文补录001.lean#L14) · [第 28 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 明确事项核对](条文补录3001.lean#L25) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 报告报送要求](条文补录2401.lean#L11) · [37](甘孜藏族自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 38 条 · 过半数](条文补录101.lean#L26) · [第 39 条 · 可选决策程序](条文补录3101.lean#L54) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 41 条 · 可选决策程序](条文补录3101.lean#L68) · [第 42 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 主体许可行为](条文补录901.lean#L25) · [第 45 条 · 阶段义务](条文补录501.lean#L28) · [第 46 条 · 条件义务](条文补录401.lean#L67) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 48 条 · 何时开始施行](条文补录14201.lean#L14) |
| [甘孜藏族自治州传统村落保护与利用条例](原文/甘孜藏族自治州传统村落保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L11) · [第 2 条 · 完整前件与适用依据分支](条文补录14009.lean#L11) · [第 3 条 · 并列工作原则逐项记录](条文补录14024.lean#L12) · [第 4 条 · 机构身份与职责记录](条文补录14020.lean#L10) · [第 5 条 · 指定主体实际经办的核对](条文补录14019.lean#L10) · [第 6 条 · 列举前两项归类核对](条文补录14015.lean#L11) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 8 条 · 适用语境与行使权利](条文补录14029.lean#L11) · [第 9 条 · 指定主体实际经办的核对](条文补录14019.lean#L27) · [第 10 条 · 适用语境与履行义务](条文补录14029.lean#L28) · [第 11 条 · 指定主体实际经办的核对](条文补录14019.lean#L44) · [第 12 条 · 择一事由的触发](条文补录14013.lean#L12) · [第 13 条 · 机构身份与应办事项记录](条文补录14020.lean#L28) · [第 14 条 · 按项核对办理要求](条文补录14016.lean#L12) · [15](甘孜藏族自治州传统村落保护与利用条例.lean#L11) · [第 16 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 17 条 · 列举事项的分项归属](条文补录14013.lean#L29) · [第 18 条 · 会同办理](条文补录14025.lean#L13) · [19](甘孜藏族自治州传统村落保护与利用条例.lean#L31) · [第 20 条 · 同句分段核对义务与义务](条文补录14021.lean#L12) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 23 条 · 指定事件之前的办理记录](条文补录14014.lean#L10) · [第 24 条 · 完整前件与指定办理分支](条文补录14009.lean#L28) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 27 条 · 适用语境与履行义务](条文补录14029.lean#L45) · [第 28 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 29 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 31 条 · 适用语境与履行义务](条文补录14029.lean#L62) · [第 32 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 33 条 · 工作措施与目标分列核对](条文补录14023.lean#L12) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 35 条 · 完整前件与可选分支](条文补录14009.lean#L45) · [第 36 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 37 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 38 条 · 列举行为择一核对](条文补录14004.lean#L11) · [第 39 条 · 刑事责任分支](条文补录14027.lean#L13) · [第 40 条 · 何时开始施行](条文补录14201.lean#L31) |
| [甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定](原文/甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7) | 28 | [1](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L11) · [2](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L32) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 分项义务](条文补录301.lean#L36) · [第 5 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 6 条 · 办理程度核对](条文补录2501.lean#L13) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 全部条件](条文补录001.lean#L30) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 禁止行为](条文补录001.lean#L49) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 编制文件](条文补录1601.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 20 条 · 主体许可行为](条文补录901.lean#L38) · [21](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L62) · [22](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L86) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 25 条 · 责令停止事项核对](条文补录8901.lean#L26) · [第 26 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [28](甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.lean#L106) |
| [甘孜藏族自治州文明行为促进条例](原文/甘孜藏族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14028.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录14022.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录14020.lean#L46) · [第 5 条 · 机构身份与应办事项记录](条文补录14020.lean#L64) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L82) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 14 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 18 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 19 条 · 适用语境与履行义务](条文补录14029.lean#L79) · [第 20 条 · 机构身份与应办事项记录](条文补录14020.lean#L100) · [第 21 条 · 机构身份与应办事项记录](条文补录14020.lean#L118) · [22](甘孜藏族自治州文明行为促进条例.lean#L11) · [第 23 条 · 职责清单中适用项目的记录](条文补录14013.lean#L46) · [第 24 条 · 指定主体实际经办的核对](条文补录14019.lean#L61) · [第 25 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 27 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L33) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 29 条 · 适用语境与履行义务](条文补录14029.lean#L96) · [第 30 条 · 同一义务下的连续要求记录](条文补录14002.lean#L113) · [31](甘孜藏族自治州文明行为促进条例.lean#L26) · [第 32 条 · 处理依据转引核对](条文补录14010.lean#L11) · [第 33 条 · 处分对象与直接责任核对](条文补录14011.lean#L11) · [第 34 条 · 何时开始施行](条文补录14201.lean#L45) |
| [甘孜藏族自治州森林草原防灭火条例](原文/甘孜藏族自治州森林草原防灭火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454) | 53 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [3](甘孜藏族自治州森林草原防灭火条例.lean#L55) · [4](甘孜藏族自治州森林草原防灭火条例.lean#L11) · [5](甘孜藏族自治州森林草原防灭火条例.lean#L27) · [第 6 条 · 正向行为及其限定核对](条文补录14026.lean#L12) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 10 条 · 指定主体实际经办的核对](条文补录14019.lean#L78) · [第 11 条 · 列举前两项分别核对](条文补录14015.lean#L28) · [12](甘孜藏族自治州森林草原防灭火条例.lean#L65) · [第 13 条 · 组织实施主体](条文补录15001.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录14029.lean#L113) · [第 15 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 17 条 · 适用语境与选择办理](条文补录14029.lean#L130) · [第 18 条 · 适用语境与履行义务](条文补录14029.lean#L147) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 21 条 · 适用语境与履行义务](条文补录14029.lean#L164) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 23 条 · 完整前件与应办分支](条文补录14009.lean#L62) · [第 24 条 · 公示公开要求](条文补录14008.lean#L11) · [第 25 条 · 适用语境与履行义务](条文补录14029.lean#L181) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 27 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 28 条 · 适用语境与选择办理](条文补录14029.lean#L198) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 30 条 · 机构身份与应办事项记录](条文补录14020.lean#L136) · [第 31 条 · 同一义务下的连续要求记录](条文补录14002.lean#L130) · [第 32 条 · 机构身份与应办事项记录](条文补录14020.lean#L154) · [第 33 条 · 行为限制对象与共同例外](条文补录27201.lean#L30) · [第 34 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 37 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 39 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L30) · [第 40 条 · 实际情况和需要核对](条文补录14001.lean#L11) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 42 条 · 适用语境与履行义务](条文补录14029.lean#L215) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 48 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 49 条 · 同版引条前件](条文补录14007.lean#L12) · [第 50 条 · 责令事项及前提核对](条文补录14010.lean#L29) · [第 51 条 · 追责前提及认定核对](条文补录14010.lean#L47) · [第 52 条 · 转引依据与办理记录](条文补录14018.lean#L10) · [第 53 条 · 何时开始施行](条文补录14201.lean#L59) |
| [甘孜藏族自治州饮用水水源保护条例](原文/甘孜藏族自治州饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14028.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14017.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14029.lean#L232) · [5](甘孜藏族自治州饮用水水源保护条例.lean#L11) · [第 6 条 · 对字限定与同案行为核对](条文补录14006.lean#L11) · [第 7 条 · 职责清单中适用项目的记录](条文补录14013.lean#L63) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 9 条 · 对字限定与同案行为核对](条文补录14006.lean#L26) · [第 10 条 · 转引依据与办理记录](条文补录14018.lean#L26) · [第 11 条 · 适用语境与履行义务](条文补录14029.lean#L249) · [第 12 条 · 适用语境与履行义务](条文补录14029.lean#L266) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [14](甘孜藏族自治州饮用水水源保护条例.lean#L27) · [第 15 条 · 同一义务下的连续要求记录](条文补录14002.lean#L147) · [第 16 条 · 适用语境与履行义务](条文补录14029.lean#L283) · [第 17 条 · 完整前件与应办分支](条文补录14009.lean#L79) · [第 18 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 19 条 · 加强工作](条文补录14003.lean#L12) · [第 20 条 · 指定事件之后的办理记录](条文补录14014.lean#L26) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 22 条 · 适用语境与选择办理](条文补录14029.lean#L300) · [第 23 条 · 机构身份与应办事项记录](条文补录14020.lean#L172) · [第 24 条 · 单项禁止记录核对](条文补录14005.lean#L12) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 26 条 · 处理依据转引核对](条文补录14010.lean#L65) · [第 27 条 · 责令事项及前提核对](条文补录14010.lean#L83) · [第 28 条 · 责令事项及前提核对](条文补录14010.lean#L101) · [29](施行日期.lean#L1) |
