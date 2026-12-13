# 湘西土家族苗族自治州地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 408 / 408 个可计条号，其中 393 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [湘西世界地质公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c)

索引公布日 2025-12-23，施行日 2026-01-01。

> 第九条　加强世界地质公园管理与生态环境分区管控的协调联动。
> 世界地质公园与国家地质公园、省级地质公园、风景名胜区等自然保护地，以及生态保护红线范围、永久基本农田保护红线范围重叠的区域，应当符合自然保护地、生态保护红线、永久基本农田保护红线的相关管控要求。
> 禁止任何违反法律、法规及相关管控要求损害自然资源和生态环境的行为。

[第 9 条 · 第二款 · 查看 Lean 形式化](湘西世界地质公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。重叠区域适用其所落入的保护区或红线的管控要求。 -/
def overlapControlsMet (protectedArea ecologicalLine farmlandLine
    protectedOk ecologicalOk farmlandOk : Bool) : Bool :=
  (!protectedArea || protectedOk) &&
  (!ecologicalLine || ecologicalOk) &&
  (!farmlandLine || farmlandOk)

theorem overlappingAreasRequireBothControls (protectedOk ecologicalOk farmlandLine farmlandOk : Bool)
    (h : overlapControlsMet true true farmlandLine protectedOk ecologicalOk farmlandOk = true) :
    protectedOk = true ∧ ecologicalOk = true := by
  cases protectedOk <;> cases ecologicalOk <;> simp_all [overlapControlsMet]

example : overlapControlsMet true true false true true false = true := by decide
example : overlapControlsMet true true false true false true = false := by decide
```

</details>

> 第十二条　在世界地质公园范围内资源保护、利用和建设活动应当符合公园规划，依法办理相关审批手续。各相关部门审批前，应当征求州及相关县（市）地质公园管理机构意见。

[第 12 条 · 第十二条 · 查看 Lean 形式化](湘西世界地质公园保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条。园内资源保护、利用及建设活动应符合规划，依法办理相关审批，部门审批前征求州及相关县市管理机构意见。 -/
def parkActivityRequirementsMet (inScope planMet approvalsHandled
    stateConsultedBefore countyConsultedBefore : Bool) : Bool :=
  !inScope || (planMet && approvalsHandled && stateConsultedBefore && countyConsultedBefore)

theorem countyConsultationRequired (planMet approvalsHandled stateConsultedBefore : Bool) :
    parkActivityRequirementsMet true planMet approvalsHandled stateConsultedBefore false =
      false := by
  simp [parkActivityRequirementsMet]

example : parkActivityRequirementsMet true true true true true = true := by decide
example : parkActivityRequirementsMet true true true true false = false := by decide
```

</details>

### [湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3)

索引公布日 2020-06-22，施行日 2020-08-01。

> 第四十四条　交付州人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。

[第 44 条 · 未获通过的地方性法规案重新提出及列入议程 · 查看 Lean 形式化](湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过的地方性法规案重新提出及列入议程。交付全体会议表决未获通过的地方性法规案，提案人认为必须制定的，可以按本条例规定的程序重新提出，是否列入议程由主席团或主任会议决定。 -/
def mayResubmit (failedPlenaryVote consideredNecessary followsProcedure : Bool) : Bool :=
  failedPlenaryVote && consideredNecessary && followsProcedure

def resubmittedBillEntersAgenda
    (failedPlenaryVote consideredNecessary followsProcedure approvedByAgendaAuthority : Bool) :
    Bool :=
  mayResubmit failedPlenaryVote consideredNecessary followsProcedure && approvedByAgendaAuthority

theorem noAgendaEntryWithoutDecision (failedPlenaryVote consideredNecessary followsProcedure : Bool) :
    resubmittedBillEntersAgenda failedPlenaryVote consideredNecessary followsProcedure false =
      false := by
  simp [resubmittedBillEntersAgenda]

example : resubmittedBillEntersAgenda true true true true = true := by decide
example : resubmittedBillEntersAgenda true true true false = false := by decide
example : mayResubmit true true false = false := by decide
```

</details>

### [湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定](https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8)

索引公布日 2022-09-29，施行日 2022-10-01。

> 第一条　为了保护和合理利用保靖黄金茶古茶树资源，根据相关法律法规，结合实际，制定本规定。
> 本规定所称保靖黄金茶古茶树资源（以下简称古茶树资源），是指位于湘西土家族苗族自治州（以下简称州）保靖县吕洞山镇黄金村库鲁、夯纳乌、德让拱、格者麦、龙颈坳、团田、冷寨河七片古茶园范围内的茶树以及相应物种、环境形成的茶树群落。

[第 1 条 · 古茶树资源定义 · 查看 Lean 形式化](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树资源定义。保护范围对应黄金村列明的七片古茶园，对象为其范围内的茶树及由茶树、相应物种和环境形成的茶树群落。 -/
inductive Garden
  | kulu | hangnawu | deranggong | gezhemai | longjingao | tuantian | lengzhaihe
  | outside

inductive ResourceKind
  | teaTree | teaTreeCommunity | other

def listedGarden : Garden → Bool
  | .outside => false
  | _ => true

def isAncientTeaResource (garden : Garden) (kind : ResourceKind) : Bool :=
  listedGarden garden && (match kind with
    | .teaTree | .teaTreeCommunity => true
    | .other => false)

theorem communityProtectedExactlyInListedGardens (garden : Garden) :
    isAncientTeaResource garden .teaTreeCommunity = listedGarden garden := by
  cases garden <;> rfl

example : isAncientTeaResource .tuantian .teaTree = true := rfl
example : isAncientTeaResource .outside .teaTreeCommunity = false := rfl
example : isAncientTeaResource .kulu .other = false := rfl
```

</details>

> 第六条　禁止下列损害古茶树资源及其生存环境的行为：
> （一）擅自砍伐、采挖、移植；
> （二）擅自剥皮、掘根、折枝；
> （三）擅自开垦、采石、采砂、采土、采矿；
> （四）葬坟、烧荒；
> （五）毁坏保护标志和设施；
> （六）侵占和破坏古茶树种质资源；
> （七）其他损害古茶树资源及其生存环境的行为。
> 违反前款规定的，由农业、林业、民政等主管部门按照森林、种子、殡葬管理等法律法规进行处罚。

[第 6 条 · 古茶树资源保护行为禁令 · 查看 Lean 形式化](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树资源保护行为禁令。第一至三项以擅自实施为条件，第四至六项列明的行为不附该条件，第七项涵盖其他损害行为。 -/
inductive ResourceAction
  | fell | digOut | transplant | stripBark | digRoots | breakBranches
  | reclaim | quarry | extractSand | extractSoil | mine
  | buryGrave | burnWasteGround | destroyProtectionSignsOrFacilities
  | occupyOrDamageGermplasm | other

def prohibitedResourceAction (action : ResourceAction)
    (unauthorized otherDamage : Bool) : Bool :=
  match action with
  | .fell | .digOut | .transplant | .stripBark | .digRoots | .breakBranches
  | .reclaim | .quarry | .extractSand | .extractSoil | .mine =>
    unauthorized || otherDamage
  | .buryGrave | .burnWasteGround | .destroyProtectionSignsOrFacilities
  | .occupyOrDamageGermplasm => true
  | .other => otherDamage

theorem burningAndTransplantingConditions (unauthorized : Bool) :
    prohibitedResourceAction .burnWasteGround unauthorized false = true ∧
    prohibitedResourceAction .transplant unauthorized false = unauthorized := by
  exact ⟨rfl, Bool.or_false unauthorized⟩

example : prohibitedResourceAction .extractSand true false = true := rfl
example : prohibitedResourceAction .extractSand false false = false := rfl
example : prohibitedResourceAction .other false true = true := rfl
```

</details>

### [湘西土家族苗族自治州农村村民住房建设若干规定](https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb)

索引公布日 2020-09-30，施行日 2020-12-01。

> 第九条　农村村民每户只能拥有一处宅基地，宅基地面积不得超过省规定标准。
> 农村村民申请获批新宅基地的，应当退出原有宅基地，原有宅基地交由村集体经济组织管理。原有宅基地上的住房应当于新房建成竣工之日起六个月内自行拆除，逾期不拆除的，依法组织拆除。确因传统村落、少数民族特色村寨、历史文化遗产等保护需要，原住房经依法处置后可以不予拆除。
> 县（市）人民政府可以采取多种形式，鼓励宅基地使用权人自愿有偿退出合法取得的宅基地。

[第 9 条 · 新宅基地获批后原住房的拆除 · 查看 Lean 形式化](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新宅基地获批后原住房的拆除。原住房原则上应在新房建成竣工之日起六个月内自行拆除；保护确有需要且经依法处置的，可以不予拆除。逾期未拆的，依法组织拆除。 -/
def organizedOldHomeDemolition
    (newSiteApproved pastSixMonthDeadline alreadyDemolished
      genuineProtectionNeed lawfullyDisposed : Bool) : Bool :=
  newSiteApproved && pastSixMonthDeadline && !alreadyDemolished &&
    !(genuineProtectionNeed && lawfullyDisposed)

theorem lawfulDispositionNeededForProtectionException :
    organizedOldHomeDemolition true true false true false = true := by
  decide

example : organizedOldHomeDemolition true true false true true = false := by decide
example : organizedOldHomeDemolition true false false false false = false := by decide
example : organizedOldHomeDemolition true true true false false = false := by decide
```

</details>

> 第十条　符合下列条件之一的农村村民可以申请建设住房：
> (一)具备分户条件，确需另立新户建设住房的;
> (二)现有住房属于危旧房需要拆除重建的;
> (三)原有住房因灾毁需要重建的;
> (四)因国家、集体建设需要迁建或者按政策实行移民搬迁的;
> (五)因改善住房条件，确需拆旧建新的；
> (六)法律法规规定的其他情形。

[第 10 条 · 农村村民可提出住房建设申请的条件 · 查看 Lean 形式化](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村村民可提出住房建设申请的条件。农村村民具备任意一项所列条件即可申请。分户情形同时要求具备分户条件和确需另立新户建设住房。 -/
def mayApplyToBuild
    (isRuralVillager eligibleForDivision needsNewHouseholdHome
      unsafeOldHomeNeedsRebuild disasterDestroyedHomeNeedsRebuild
      relocationRequired improvementNeedsReplacement otherLegalGround : Bool) : Bool :=
  isRuralVillager &&
    ((eligibleForDivision && needsNewHouseholdHome) ||
      unsafeOldHomeNeedsRebuild || disasterDestroyedHomeNeedsRebuild ||
      relocationRequired || improvementNeedsReplacement || otherLegalGround)

theorem householdDivisionRequiresBothConditions (eligible needsHome : Bool) :
    mayApplyToBuild true eligible needsHome false false false false false =
      (eligible && needsHome) := by
  cases eligible <;> cases needsHome <;> decide

example : mayApplyToBuild true true true false false false false false = true := by decide
example : mayApplyToBuild true true false false false false false false = false := by decide
example : mayApplyToBuild true false false false true false false false = true := by decide
```

</details>

### [湘西土家族苗族自治州农村集体经济促进和管理条例](https://flk.npc.gov.cn/detail?id=ff8081818225814401828fd3444e1069)

索引公布日 2022-01-18，施行日 2022-05-01。

> 第一条　为了促进农村集体经济健康发展，规范农村集体经济组织管理，保障农村集体经济组织及其成员的合法权益，巩固脱贫攻坚成果，推进乡村振兴，实现共同富裕，根据《中华人民共和国乡村振兴促进法》和相关法律、法规，结合本州实际，制定本条例。

[第 1 条 · 制定目的中的制度保障 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的中的制度保障。归档立法目标包括促进集体经济健康发展、规范组织管理及保障组织和成员合法权益 -/
def servesInstitutionalPurposes (promotesDevelopment regulatesManagement protectsOrganization protectsMembers : Bool) : Bool :=
  promotesDevelopment && regulatesManagement && protectsOrganization && protectsMembers

theorem servesInstitutionalPurposesRequiresProtectsMembers (promotesDevelopment regulatesManagement protectsOrganization : Bool) :
    servesInstitutionalPurposes promotesDevelopment regulatesManagement protectsOrganization false = false := by simp [servesInstitutionalPurposes]

example : servesInstitutionalPurposes true true true true = true := by decide
example : servesInstitutionalPurposes true true true false = false := by decide
```

</details>

> 第二条　湘西土家族苗族自治州（以下简称州）行政区域内农村集体经济促进和管理活动，适用于本条例。

[第 2 条 · 地域及事项适用范围 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项适用范围。本州内农村集体经济促进或管理活动适用本条例，ruralCollectiveWork 表示该两类活动之一 -/
def ordinanceApplies (withinPrefecture ruralCollectiveWork : Bool) : Bool :=
  withinPrefecture && ruralCollectiveWork

theorem ordinanceAppliesRequiresWithinPrefecture (ruralCollectiveWork : Bool) :
    ordinanceApplies false ruralCollectiveWork = false := by simp [ordinanceApplies]

example : ordinanceApplies true true = true := by decide
example : ordinanceApplies false true = false := by decide
```

</details>

> 第三条　本条例所称农村集体经济，是指农村集体经济组织成员利用集体所有的资源要素，通过合作与联合实现共同发展的一种经济形态。
> 本条例所称农村集体经济组织，是指依法在农业农村行政主管部门注册登记赋码设立的具有公有制性质和特别法人资格的
> 乡（镇、街道办事处）股份经济合作总社（经济联合总社）、村（社区）股份经济合作联合社（经济联合社）、村民小组股份经
> 济合作社（经济合作社）。

[第 3 条 · 农村集体经济组织的定义 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体经济组织的定义。以对应层级合作组织类别、农业农村主管部门依法登记赋码、公有制性质及特别法人资格共同限定 -/
inductive CooperativeLevel where
  | townshipGeneral | villageUnion | groupCooperative | other

def qualifiesAsRuralOrganization (level : CooperativeLevel)
    (registeredWithCode publicOwnership specialLegalPerson : Bool) : Bool :=
  match level with
  | .other => false
  | _ => registeredWithCode && publicOwnership && specialLegalPerson

theorem noOrganizationWithoutRegistration (level : CooperativeLevel)
    (publicOwnership specialLegalPerson : Bool) :
    qualifiesAsRuralOrganization level false publicOwnership specialLegalPerson = false := by
  cases level <;> simp [qualifiesAsRuralOrganization]

example : qualifiesAsRuralOrganization .villageUnion true true true = true := by decide
example : qualifiesAsRuralOrganization .other true true true = false := by decide
```

</details>

> 第四条　农村集体经济促进和管理应当遵循政府推动、集体所有、因地制宜、民主管理、科学发展的原则。

[第 4 条 · 农村集体经济促进和管理原则 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体经济促进和管理原则。同时考察政府推动、集体所有、因地制宜、民主管理和科学发展 -/
def followsDevelopmentPrinciples (governmentPromotion collectiveOwnership localAdaptation democraticManagement scientificDevelopment : Bool) : Bool :=
  governmentPromotion && collectiveOwnership && localAdaptation && democraticManagement && scientificDevelopment

theorem followsDevelopmentPrinciplesRequiresDemocraticManagement (governmentPromotion collectiveOwnership localAdaptation scientificDevelopment : Bool) :
    followsDevelopmentPrinciples governmentPromotion collectiveOwnership localAdaptation false scientificDevelopment = false := by simp [followsDevelopmentPrinciples]

example : followsDevelopmentPrinciples true true true true true = true := by decide
example : followsDevelopmentPrinciples true true true false true = false := by decide
```

</details>

> 第五条　州人民政府负责农村集体经济工作的组织和领导。
> 县（市）人民政府负责农村集体经济工作的统筹协调、指导服务和监督检查。
> 乡镇人民政府（街道办事处）负责农村集体经济工作的指导、服务和监督管理工作，明确专门机构和人员承担具体工作。
> 村（居）民委员会支持引导村（居）民积极发展本村（社区）
> 集体经济，为农村集体济发展提供生产条件。

[第 5 条 · 乡镇政府和街道办事处职责 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇政府和街道办事处职责。在指导服务、监督管理之外，应明确承担具体工作的专门机构与人员 -/
def townshipManagementComplete (guides serves supervises namesOffice assignsStaff : Bool) : Bool :=
  guides && serves && supervises && namesOffice && assignsStaff

theorem townshipManagementCompleteRequiresAssignsStaff (guides serves supervises namesOffice : Bool) :
    townshipManagementComplete guides serves supervises namesOffice false = false := by simp [townshipManagementComplete]

example : townshipManagementComplete true true true true true = true := by decide
example : townshipManagementComplete true true true true false = false := by decide
```

</details>

> 第六条　州、县（市）农业农村主管部门负责农村集体经济的行业管理和指导服务。财政、发展和改革、自然资源和规划、人力资源和社会保障、乡村振兴、金融保险、税务、商务、科技、审计、市场监管等部门在各自职责范围内做好农村集体经济促进和管理工作。

[第 6 条 · 农业农村主管部门职责 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村主管部门职责。州、县市农业农村主管部门负责行业管理和指导服务 -/
def agricultureDepartmentDutiesMet (managesSector providesGuidance providesServices : Bool) : Bool :=
  managesSector && providesGuidance && providesServices

theorem agricultureDepartmentDutiesMetRequiresManagesSector (providesGuidance providesServices : Bool) :
    agricultureDepartmentDutiesMet false providesGuidance providesServices = false := by simp [agricultureDepartmentDutiesMet]

example : agricultureDepartmentDutiesMet true true true = true := by decide
example : agricultureDepartmentDutiesMet false true true = false := by decide
```

</details>

> 第七条　州、县（市）人民政府对指导农村集体经济组织建设、壮大农村集体经济作出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。

[第 7 条 · 表彰奖励 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。州、县市政府对指导组织建设、壮大集体经济成绩显著的单位或个人按国家规定表彰和奖励 -/
def recognitionRuleSatisfied (significantAchievement nationalRulesFollowed commendation reward : Bool) : Bool :=
  significantAchievement && nationalRulesFollowed && commendation && reward

theorem recognitionRuleSatisfiedRequiresNationalRulesFollowed (significantAchievement commendation reward : Bool) :
    recognitionRuleSatisfied significantAchievement false commendation reward = false := by simp [recognitionRuleSatisfied]

example : recognitionRuleSatisfied true true true true = true := by decide
example : recognitionRuleSatisfied true false true true = false := by decide
```

</details>

> 第八条　鼓励、引导、支持人民团体、社会组织、企事业单位和个人等社会各方面参与农村集体经济促进和管理活动。

[第 8 条 · 鼓励社会参与 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励社会参与。人民团体、社会组织、企事业单位和个人参与促进或管理活动属于鼓励引导支持的范围 -/
inductive SocialParticipant where
  | massOrganization | socialOrganization | enterpriseOrInstitution | individual

inductive CollectiveActivity where
  | promotion | management | unrelated

def encouragesParticipation (_participant : SocialParticipant) (activity : CollectiveActivity) : Bool :=
  match activity with
  | .promotion | .management => true
  | .unrelated => false

theorem socialOrganizationsEncouragedInManagement :
    encouragesParticipation .socialOrganization .management = true := rfl

example : encouragesParticipation .individual .promotion = true := by decide
example : encouragesParticipation .massOrganization .unrelated = false := by decide
```

</details>

> 第九条　州、县（市）人民政府应当加强财政、项目、土地、人才、水电气、金融、保险、税收、电商、科技等政策支持，促进农村集体经济发展。

[第 9 条 · 政府政策支持职责 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L194)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府政策支持职责。以州、县市政府的财政、项目、土地、人才、公用事业、金融保险、税收、电商、科技政策支持领域为检查项 -/
def coversSupportAreas (fiscal projects land talent utilities finance insurance tax ecommerce technology : Bool) : Bool :=
  fiscal && projects && land && talent && utilities && finance && insurance && tax && ecommerce && technology

theorem coversSupportAreasRequiresUtilities (fiscal projects land talent finance insurance tax ecommerce technology : Bool) :
    coversSupportAreas fiscal projects land talent false finance insurance tax ecommerce technology = false := by simp [coversSupportAreas]

example : coversSupportAreas true true true true true true true true true true = true := by decide
example : coversSupportAreas true true true true false true true true true true = false := by decide
```

</details>

> 第十条　农村集体经济资产经营以效益为中心，统筹兼顾分配与积累，促进集体资产保值增值。农村集体资产范围包括：
> （一）集体所有的土地、森林、山岭、草原、荒地、滩涂等资源性资产；
> （二）集体所有的用于经营的房屋、建筑物、机器设备、工
> 具器具、农业基础设施、集体投资兴办的企业及其所持有的其他经济组织的资产份额、无形资产等经营性资产；
> （三）集体所有的用于公共服务的教育、科技、文化、卫生、
> 体育等方面的非经营性资产；
> （四）接受政府拨款、减免税费、社会捐赠等形成的资产；
> （五）依法属于成员集体所有的其他资产鼓励农村集体经济组织以低风险、可持续的方式盘活农村集体资产经营权，发展物业经济、服务经济、资源经济，通过承包、租赁、入股、招商或自主经营等多种路径，因地制宜培育发展新型农村集体经济，获得稳定收入。

[第 10 条 · 鼓励盘活农村集体资产经营权 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L208)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励盘活农村集体资产经营权。对农村集体经济组织以低风险、可持续方式盘活集体资产经营权的鼓励进行识别 -/
def encouragedAssetRevitalization (ruralOrganization usesCollectiveOperatingRights lowRisk sustainable : Bool) : Bool :=
  ruralOrganization && usesCollectiveOperatingRights && lowRisk && sustainable

theorem encouragedAssetRevitalizationRequiresSustainable (ruralOrganization usesCollectiveOperatingRights lowRisk : Bool) :
    encouragedAssetRevitalization ruralOrganization usesCollectiveOperatingRights lowRisk false = false := by simp [encouragedAssetRevitalization]

example : encouragedAssetRevitalization true true true true = true := by decide
example : encouragedAssetRevitalization true true true false = false := by decide
```

</details>

> 第十一条　州、县（市）人民政府应当将农村集体经济发展纳入国民经济和社会发展规划，将农村集体经济发展工作经费列入同级财政预算。
> 州、县（市）财政主管部门应当安排专项资金，可以采取资金整合、先建后补、以奖代补、政府与社会资本合作、政府引导基金等方式，支持发展壮大农村集体经济。

[第 11 条 · 规划与财政支持职责 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L229)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划与财政支持职责。州、县市政府纳入经济社会发展规划并列入同级财政预算，同级财政主管部门安排专项资金 -/
def collectiveFundingDutiesMet (inDevelopmentPlan inSameLevelBudget specialFundsAllocated : Bool) : Bool :=
  inDevelopmentPlan && inSameLevelBudget && specialFundsAllocated

theorem collectiveFundingDutiesMetRequiresInSameLevelBudget (inDevelopmentPlan specialFundsAllocated : Bool) :
    collectiveFundingDutiesMet inDevelopmentPlan false specialFundsAllocated = false := by simp [collectiveFundingDutiesMet]

example : collectiveFundingDutiesMet true true true = true := by decide
example : collectiveFundingDutiesMet true false true = false := by decide
```

</details>

> 第十二条　州、县（市）人民政府及有关部门应当支持农村集体经济组织承担发展农业和农村经济的建设项目。除法律法规规定应当进行招投标的项目和上级对财政资金使用方式有规定的支农项目外，在同等条件下按照程序优先安排一定比例的建设项目，由符合专业条件的农村集体经济组织或农村集体经济组织参股的经济实体实施。支持农村集体经济组织独立或与企业联合开发、投资兴建农业产业化基地、农产品加工企业，并将道路、供水、供电、供气等基础设施项目优先纳入项目计划。
> 国家投资的农村饮水、小型农田水利灌溉、垃圾处理、文化健身、村组停车场、光伏发电、乡（镇）村（社区）农贸市场等公益事业和基础设施项目所形成的固定资产，可以确权到村的，按照国家有关规定交由农村集体经济组织管护，收益归其所有。

[第 12 条 · 农业农村经济建设项目优先安排 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L244)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村经济建设项目优先安排。同等条件下依法依程序优先安排一定比例项目给具备专业条件的集体经济组织或其参股实体，排除法定招投标及上级另定资金使用方式的支农项目 -/
def qualifiesForProjectPriority (equalConditions qualifiedApplicant followsProcedure
    mandatoryBidding superiorFundingRules : Bool) : Bool :=
  equalConditions && qualifiedApplicant && followsProcedure &&
    !mandatoryBidding && !superiorFundingRules

theorem mandatoryBiddingExcludesPriority (equalConditions qualifiedApplicant followsProcedure
    superiorFundingRules : Bool) :
    qualifiesForProjectPriority equalConditions qualifiedApplicant followsProcedure
      true superiorFundingRules = false := by simp [qualifiesForProjectPriority]

example : qualifiesForProjectPriority true true true false false = true := by decide
example : qualifiesForProjectPriority true true true false true = false := by decide
```

</details>

> 第十三条　州、县（市）自然资源等部门应当对农村集体经济组织发展集体经济在建设用地指标方面给予重点支持和优先保障。开展耕地占补平衡指标有偿交易，对农村集体经济组织通过农村闲置宅基地整理、土地整治、高标准农田建设等新增耕地进行节余指标交易形成的收益，纳入预算，优先发展壮大村集体经济。
> 在国土空间规划、村庄规划中预留农村集体经济发展用地，指导农村集体经济组织开展农村集体经营性建设用地入市和集体建设用地利用。
> 农村集体经济组织为工商企业等社会资本流转土地经营权提供服务的，可以收取适量管理费用。

[第 13 条 · 新增耕地节余指标交易收益 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L263)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增耕地节余指标交易收益。该类集体经济组织交易收益纳入预算，并优先用于发展壮大村集体经济 -/
def surplusRevenueHandled (includedInBudget prioritizesVillageEconomy : Bool) : Bool :=
  includedInBudget && prioritizesVillageEconomy

theorem surplusRevenueHandledRequiresIncludedInBudget (prioritizesVillageEconomy : Bool) :
    surplusRevenueHandled false prioritizesVillageEconomy = false := by simp [surplusRevenueHandled]

example : surplusRevenueHandled true true = true := by decide
example : surplusRevenueHandled false true = false := by decide
```

</details>

> 第十四条　州、县（市）人民政府应当将乡镇（街道办事处）、村（社区）农村经营管理人才纳入乡村振兴人才培养计划。州、县（市）人力资源和社会保障、农业农村、乡村振兴、商务、科技等部门应当对农村集体经济组织主要经营管理人员、组织成员开展市场经济、实用技术、政策法规和经营管理技能等方面的培训，提高管理人员发展壮大农村集体经济的能力。

[第 14 条 · 人才培养及培训职责 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L279)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才培养及培训职责。州、县市政府将乡镇街道和村社区农村经营管理人才纳入乡村振兴人才培养计划，有关部门对组织主要管理人员和成员开展培训 -/
def collectiveTrainingDutiesMet (townshipTalentInPlan villageTalentInPlan trainsManagers trainsMembers : Bool) : Bool :=
  townshipTalentInPlan && villageTalentInPlan && trainsManagers && trainsMembers

theorem collectiveTrainingDutiesMetRequiresTrainsMembers (townshipTalentInPlan villageTalentInPlan trainsManagers : Bool) :
    collectiveTrainingDutiesMet townshipTalentInPlan villageTalentInPlan trainsManagers false = false := by simp [collectiveTrainingDutiesMet]

example : collectiveTrainingDutiesMet true true true true = true := by decide
example : collectiveTrainingDutiesMet true true true false = false := by decide
```

</details>

> 第十五条　农村集体经济组织从事农业生产、农产品初加工等经营活动用电，执行农业生产用电价格。农村集体经济组织用水、用气按照有关规定给予优惠。

[第 15 条 · 农业生产用电价格 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L293)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业生产用电价格。农村集体经济组织农业生产、农产品初加工等经营活动用电执行农业生产用电价格 -/
inductive ElectricityUse where
  | agriculturalProduction | primaryProcessing | otherQualifyingActivity | unrelated

def agriculturalElectricityRate (isCollective : Bool) (use : ElectricityUse) : Bool :=
  match use with
  | .unrelated => false
  | _ => isCollective

theorem primaryProcessingGetsAgriculturalRate :
    agriculturalElectricityRate true .primaryProcessing = true := rfl

example : agriculturalElectricityRate true .agriculturalProduction = true := by decide
example : agriculturalElectricityRate true .unrelated = false := by decide
```

</details>

> 第十六条　州行政区域内的金融机构采取措施，计划优先、简化程序、利率优惠为农村集体经济组织提供多渠道的资金支持。鼓励银行金融机构把农村集体经济组织纳入信用评级授信范围，商业性金融机构与担保机构合作开发有利于农村集体经济发展的金融产品，提供精准金融服务。

[第 16 条 · 州内金融机构资金支持措施 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L312)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州内金融机构资金支持措施。州内金融机构对农村集体经济组织提供多渠道资金支持时实行计划优先、简化程序和利率优惠 -/
def financialSupportMeasuresMet (inPrefecture forRuralOrganization multipleChannels priority simplifiesProcedure preferredRate : Bool) : Bool :=
  inPrefecture && forRuralOrganization && multipleChannels && priority && simplifiesProcedure && preferredRate

theorem financialSupportMeasuresMetRequiresSimplifiesProcedure (inPrefecture forRuralOrganization multipleChannels priority preferredRate : Bool) :
    financialSupportMeasuresMet inPrefecture forRuralOrganization multipleChannels priority false preferredRate = false := by simp [financialSupportMeasuresMet]

example : financialSupportMeasuresMet true true true true true true = true := by decide
example : financialSupportMeasuresMet true true true true false true = false := by decide
```

</details>

> 第十七条　州、县（市）人民政府鼓励保险机构开发适合农村集体经济组织的保险产品，可以按有关规定，协助保险机构办理农村集体经济组织的专项保险业务，并给予必要的保费补贴。

[第 17 条 · 专项保险协助权限 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L326)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项保险协助权限。州、县市政府可以按有关规定协助保险机构办理农村集体经济组织专项保险，给予必要保费补贴 -/
def insuranceAssistancePermitted (prefectureOrCounty followsRules specialCollectiveInsurance : Bool) : Bool :=
  prefectureOrCounty && followsRules && specialCollectiveInsurance

theorem insuranceAssistancePermittedRequiresFollowsRules (prefectureOrCounty specialCollectiveInsurance : Bool) :
    insuranceAssistancePermitted prefectureOrCounty false specialCollectiveInsurance = false := by simp [insuranceAssistancePermitted]

example : insuranceAssistancePermitted true true true = true := by decide
example : insuranceAssistancePermitted true false true = false := by decide
```

</details>

> 第十八条　州、县（市）税务主管部门应当依法落实农村集体经济组织享受税收优惠。税务、财政、农业农村等部门建立联席机制，落实税费减免政策。

[第 18 条 · 税收优惠与联席机制 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L340)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 税收优惠与联席机制。税务部门依法落实优惠，税务、财政、农业农村等部门建立联席机制落实税费减免 -/
def taxPreferenceImplementation (lawfulTaxPreferences jointMechanism implementsReductions : Bool) : Bool :=
  lawfulTaxPreferences && jointMechanism && implementsReductions

theorem taxPreferenceImplementationRequiresJointMechanism (lawfulTaxPreferences implementsReductions : Bool) :
    taxPreferenceImplementation lawfulTaxPreferences false implementsReductions = false := by simp [taxPreferenceImplementation]

example : taxPreferenceImplementation true true true = true := by decide
example : taxPreferenceImplementation true false true = false := by decide
```

</details>

> 第十九条　州、县（市）人民政府应当加强以电子商务为重点的农产品流通信息化建设，支持供销合作社、邮政快递等企业延伸乡村物流服务网络，加强村级电子商务服务站点建设，推动农产品进城、工业品下乡。州、县（市）商务主管部门应当指导农村集体经济组织建设电子商务服务平台和农产品冷链物流，给予适当的资金补助。

[第 19 条 · 商务主管部门职责 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L354)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商务主管部门职责。州、县市商务主管部门指导农村集体经济组织建设电商平台和农产品冷链物流，给予适当资金补助 -/
def commerceDepartmentDutiesMet (platformGuidance coldChainGuidance appropriateSubsidies : Bool) : Bool :=
  platformGuidance && coldChainGuidance && appropriateSubsidies

theorem commerceDepartmentDutiesMetRequiresColdChainGuidance (platformGuidance appropriateSubsidies : Bool) :
    commerceDepartmentDutiesMet platformGuidance false appropriateSubsidies = false := by simp [commerceDepartmentDutiesMet]

example : commerceDepartmentDutiesMet true true true = true := by decide
example : commerceDepartmentDutiesMet true false true = false := by decide
```

</details>

> 第二十条　州、县（市）人民政府应当组织科技、科协、高校、农科院所和其他企事业单位选派科技人员担任农村集体经济组织的科技特派员，指导发展农村特色产业。鼓励和支持科技特派员带技术和项目入股农村集体经济组织，推动农村集体经济发展。州、县（市）人民政府应当加强农业技术服务体系建设，建立有利于农业科技成果转化服务的激励机制和利益分享机制。

[第 20 条 · 农业科技组织服务职责 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L368)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业科技组织服务职责。州、县市政府组织选派科技特派员指导特色产业，建设技术服务体系和科技成果转化激励、利益分享机制 -/
def scienceServiceDutiesMet (assignsSpecialists guidesLocalIndustries buildsServiceSystem hasIncentives sharesBenefits : Bool) : Bool :=
  assignsSpecialists && guidesLocalIndustries && buildsServiceSystem && hasIncentives && sharesBenefits

theorem scienceServiceDutiesMetRequiresSharesBenefits (assignsSpecialists guidesLocalIndustries buildsServiceSystem hasIncentives : Bool) :
    scienceServiceDutiesMet assignsSpecialists guidesLocalIndustries buildsServiceSystem hasIncentives false = false := by simp [scienceServiceDutiesMet]

example : scienceServiceDutiesMet true true true true true = true := by decide
example : scienceServiceDutiesMet true true true true false = false := by decide
```

</details>

> 第二十一条　农村集体经济组织应当建立健全村党组织领导机制、法人治理机制、监督管理机制、风险防范机制、收益分配机制，符合市场经济发展要求，促进集体资产保值增值，维护成员的利益。

[第 21 条 · 农村集体经济组织治理机制 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L382)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体经济组织治理机制。建立健全村党组织领导、法人治理、监督管理、风险防范和收益分配机制 -/
def governanceMechanismsComplete (partyLeadership corporateGovernance supervision riskPrevention distribution : Bool) : Bool :=
  partyLeadership && corporateGovernance && supervision && riskPrevention && distribution

theorem governanceMechanismsCompleteRequiresRiskPrevention (partyLeadership corporateGovernance supervision distribution : Bool) :
    governanceMechanismsComplete partyLeadership corporateGovernance supervision false distribution = false := by simp [governanceMechanismsComplete]

example : governanceMechanismsComplete true true true true true = true := by decide
example : governanceMechanismsComplete true true true false true = false := by decide
```

</details>

> 第二十二条　农村集体经济组织在基层党组织领导下，理顺农村集体经济组织与村民委员会的职能关系，有效承担集体经济经营管理事务。在有需要且条件许可的村（社区），可以实行村（居）民委员会事务和集体经济事务分离。

[第 22 条 · 村级事务分离权限 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L396)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村级事务分离权限。村或社区确有需要且条件许可的，可以分离村居民委员会事务与集体经济事务 -/
def affairsMayBeSeparated (villageOrCommunity separationNeeded conditionsAllow : Bool) : Bool :=
  villageOrCommunity && separationNeeded && conditionsAllow

theorem affairsMayBeSeparatedRequiresConditionsAllow (villageOrCommunity separationNeeded : Bool) :
    affairsMayBeSeparated villageOrCommunity separationNeeded false = false := by simp [affairsMayBeSeparated]

example : affairsMayBeSeparated true true true = true := by decide
example : affairsMayBeSeparated true true false = false := by decide
```

</details>

> 第二十三条　农村集体经济组织设成员（代表）大会、理事会、监事会等组织机构。成员大会是农村集体经济组织最高权力机构，理事会是农村集体经济组织日常决策、管理和执行机构，理事会成员人数为三人或五人。理事长是法定代表人，主持理事会工作。理事长由特殊原因不能履行职务时，由副理事长或理事长委托的理事会成员主持工作。监事会是农村集体经济组织的内部监督机构，监事会成员人数一般为三人，理事会成员、财务会计人员及其近亲属不得担任监事会成员。理事会、监事会每届任期五年，可以连选连任。

[第 23 条 · 理事会人数 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L410)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 理事会人数。理事会设三名或五名成员 -/
def validDirectorCount (count : Nat) : Bool :=
  count == 3 || count == 5

theorem fourDirectorsNotAllowed : validDirectorCount 4 = false := by decide

example : validDirectorCount 5 = true := by decide
example : validDirectorCount 6 = false := by decide
```

</details>

> 第二十四条　农村集体经济组织应当建立健全资产资源管理制度、财务管理制度、经营管理制度、农村产权流转交易制度、内部监督等制度。

[第 24 条 · 农村集体经济组织管理制度 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L423)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体经济组织管理制度。建立资产资源、财务、经营、农村产权流转交易和内部监督制度 -/
def managementSystemsComplete (assetManagement finance operations propertyTransactions internalOversight : Bool) : Bool :=
  assetManagement && finance && operations && propertyTransactions && internalOversight

theorem managementSystemsCompleteRequiresPropertyTransactions (assetManagement finance operations internalOversight : Bool) :
    managementSystemsComplete assetManagement finance operations false internalOversight = false := by simp [managementSystemsComplete]

example : managementSystemsComplete true true true true true = true := by decide
example : managementSystemsComplete true true true false true = false := by decide
```

</details>

> 第二十五条　乡镇人民政府（街道办事处）应当加强农村集体经济组织财务管理的指导和服务。农村集体经济组织可以采取村账乡代管、代理记账，也可以委托有资质的会计专业机构代理会计业务，委托代理不得改变资产所有权、使用权、审批权和监督权。
> 农村集体经济组织的支出，按照其财务会计制度要求，由集体经济组织监事会审查，由集体经济组织负责人审批。

[第 25 条 · 集体经济组织支出的审查与审批 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体经济组织支出的审查与审批。支出须遵循财务会计制度，并经监事会审查、负责人审批。 -/
def expenditureProcedure (followsAccounting reviewedBySupervisors approvedByHead : Bool) : Bool :=
  followsAccounting && reviewedBySupervisors && approvedByHead

theorem expenditureNeedsHeadApproval (approvedByHead : Bool) :
    expenditureProcedure true true approvedByHead = approvedByHead := by
  rfl

example : expenditureProcedure true true true = true := by decide
example : expenditureProcedure true false true = false := by decide
```

</details>

> 第二十六条　农村集体经济组织应当实行财务公开制度，下列内容按季度在固定公开栏公开，也可以采取广播、会议、网络等形式辅助公开，并报乡镇人民政府（街道办事处）备案。
> （一）财务计划；
> （二）各项收入和支出；
> （三）债权和债务；
> （四）收益分配；
> （五）各项资产资源；
> （六）其他需要公开的事项。

[第 26 条 · 集体经济组织财务公开和备案 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体经济组织财务公开和备案。规定事项须每季度在固定公开栏公开并报乡镇人民政府或街道办事处备案。广播等形式可作为辅助。 -/
def financialDisclosure (itemsComplete quarterlyOnNoticeboard filed : Bool)
    (_auxiliaryDisclosure : Bool) : Bool :=
  itemsComplete && quarterlyOnNoticeboard && filed

theorem auxiliaryDisclosureDoesNotReplaceNoticeboard (itemsComplete filed : Bool) :
    financialDisclosure itemsComplete false filed true = false := by
  cases itemsComplete <;> rfl

example : financialDisclosure true true true false = true := by decide
example : financialDisclosure true true false true = false := by decide
```

</details>

> 第二十七条　农村集体经济组织应当建立健全经营风险防控制度，不得违规举债发展集体经济，未经成员（代表）大会同意，不得擅自为本集体经济组织以外的组织和个人提供担保。农村集体经济组织以其合法取得的除集体土地等资源性资产所有权以外的集体经营性资产对债务承担责任。乡镇人民政府（街道办事处）应当加强农村集体经济组织债务风险防控。

[第 27 条 · 对外担保前置程序 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L437)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对外担保前置程序。集体经济组织为外部组织或个人提供担保，须经成员或成员代表大会同意；模型只判定该款同意要求 -/
def meetsGuaranteeApprovalRule (externalRecipient assemblyApproved : Bool) : Bool :=
  !externalRecipient || assemblyApproved

theorem outsideGuaranteeRequiresAssembly (assemblyApproved : Bool) :
    meetsGuaranteeApprovalRule true assemblyApproved = assemblyApproved := by
  simp [meetsGuaranteeApprovalRule]

example : meetsGuaranteeApprovalRule true true = true := by decide
example : meetsGuaranteeApprovalRule true false = false := by decide
```

</details>

> 第二十八条　农村集体经济组织应当坚持效益决定分配、集体福利与成员增收兼顾的原则。根据有关法律制度和内部章程规定，集体收入优先用于公益事业、集体福利和帮困救助，可分配收益按成员持有的集体经营性资产股份（份额）分红。农村集体经济组织应当根据当年经营收益和上年未分配收益情况，制订年度收益分配方案，经成员（代表）大会审议通过后，报乡镇人民政府（街道办事处）备案。农村集体经济组织本年可分配收益按以下顺序进行分配：
> （一）公积金、公益金一般提取年可支配收入的
> 30，具体比例由集体经济组织成员民主决定。公积金用于转增资本、发展再生产、弥补亏损等，公益金用于集体福利、帮困救助、文化教育、卫生及公益设施建设等方面的支出。
> （二）按持有农村集体经济组织资产股份（份额）分红，分红方式可采取现金分配或者增加股本金用于再发展。农村集体经济收入不高时，应主要用于集体经济积累和发展再生产，可不进行分配。属于村集体的原扶贫项目资产收益按扶贫项目资产管理有关规定执行。

[第 28 条 · 年度收益分配方案程序 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L452)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度收益分配方案程序。依据当年经营收益与上年未分配收益拟定，经成员大会或成员代表大会审议通过后向乡镇政府或街道办备案 -/
def distributionProcedureComplete (usesCurrentReturns usesPriorUnallocatedReturns assemblyPassed filedAfterApproval : Bool) : Bool :=
  usesCurrentReturns && usesPriorUnallocatedReturns && assemblyPassed && filedAfterApproval

theorem distributionProcedureCompleteRequiresAssemblyPassed (usesCurrentReturns usesPriorUnallocatedReturns filedAfterApproval : Bool) :
    distributionProcedureComplete usesCurrentReturns usesPriorUnallocatedReturns false filedAfterApproval = false := by simp [distributionProcedureComplete]

example : distributionProcedureComplete true true true true = true := by decide
example : distributionProcedureComplete true true false true = false := by decide
```

</details>

> 第二十九条　对兼任集体经济组织负责人的村"两委"成员及其他领取财政报酬的专干，不得另发固定报酬，可以根据参与度、贡献度给予奖励。
> 农村集体经济组织当年经营收益绝对数额或增长比例达到一定数量时，由农村集体经济组织提出奖励方案，按照规定程序，可以对作出突出贡献的农村集体经济组织在职员工（含兼任集体经济组织职务的村"两委"成员）进行奖励，奖励金额不超过当年农村集体经济经营收入净利润的
> 20。不得举债发放管理人员奖金。

[第 29 条 · 管理人员奖金发放限制 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L469)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理人员奖金发放限制。不得举债发放管理人员奖金。另建模兼任集体经济组织负责人的村两委成员及其他财政供酬专干不得另领固定报酬的限制 -/
def meetsManagementPayRestrictions (coveredDualRole extraFixedPay debtFundedBonus : Bool) : Bool :=
  !(coveredDualRole && extraFixedPay) && !debtFundedBonus

theorem dualRoleBarsExtraFixedPay (debtFundedBonus : Bool) :
    meetsManagementPayRestrictions true true debtFundedBonus = false := by
  simp [meetsManagementPayRestrictions]

example : meetsManagementPayRestrictions true false false = true := by decide
example : meetsManagementPayRestrictions false false true = false := by decide
```

</details>

> 第三十条　州、县（市）人民政府应当定期向本级人民代表大会或常务委员会报告农村集体经济促进和管理工作情况。乡镇人民政府（街道办事处）应当向本级人民代表大会报告农村集体经济促进和管理工作情况。

[第 30 条 · 本级人大报告对象 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L486)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级人大报告对象。州、县市政府定期向本级人大或其常委会报告，乡镇政府或街道办向本级人大报告 -/
def usesCorrectReportingBody (prefectureOrCounty toSameLevelCongress
    toItsStandingCommittee : Bool) : Bool :=
  toSameLevelCongress || (prefectureOrCounty && toItsStandingCommittee)

theorem townshipStandingCommitteeDoesNotSatisfy :
    usesCorrectReportingBody false false true = false := by decide

example : usesCorrectReportingBody true false true = true := by decide
example : usesCorrectReportingBody false false false = false := by decide
```

</details>

> 第三十一条　州、县（市）人民政府应当将农村集体经济促进和管理工作纳入乡村振兴工作考核评价体系，定期开展专项督查活动。
> 州、县（市）监察机关应当会同各职能部门加强对农村集体经济促进和管理工作的监督检查，严肃查处违纪违规行为。

[第 31 条 · 乡村振兴考核与专项督查 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L501)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村振兴考核与专项督查。州、县市政府纳入乡村振兴工作考核评价体系并定期开展专项督查 -/
def ruralRevitalizationOversightComplete (inEvaluationFramework periodicSpecialInspection : Bool) : Bool :=
  inEvaluationFramework && periodicSpecialInspection

theorem ruralRevitalizationOversightCompleteRequiresPeriodicSpecialInspection (inEvaluationFramework : Bool) :
    ruralRevitalizationOversightComplete inEvaluationFramework false = false := by simp [ruralRevitalizationOversightComplete]

example : ruralRevitalizationOversightComplete true true = true := by decide
example : ruralRevitalizationOversightComplete true false = false := by decide
```

</details>

> 第三十二条　州、县（市）人民政府农村经营管理部门负责指导农村集体经济组织的审计工作。
> 乡镇人民政府（街道办事处）农业综合服务中心负责农村集体经济组织下列事务的审计工作：
> （一）资金、财产的验证和使用管理情况；
> （二）财务收支和有关的经济活动及其经济效益；
> （三）财务管理制度的制定和执行情况；
> （四）承包合同的签订和履行情况；
> （五）收益（利润）分配情况；
> （六）承包费等集体专项资金的预算、提取和使用情况；
> （七）村集体公益事业建设筹资筹劳情况；
> （八）村集体经济组织负责人任期目标和离任经济责任；
> （九）侵占集体财产等损害农村集体经济组织利益的行为；
> （十）乡（镇）村帐代管服务中心代管的集体资金管理情况；
> （十一）当地人民政府、国家审计机关和上级业务主管部门等委托的其他审计事项。
> 审计人员在审计监督时，可以检查农村集体经济组织账目、实物和相关资料，必要时，报请相关负责人批准，可以封存相关资料。
> 农村集体经济组织应当按照要求提供相关资料，不得阻碍审计人员依法开展审计，并按照审计整改意见进行整改，报告整改情况。

[第 32 条 · 被审计组织配合与整改义务 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L516)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被审计组织配合与整改义务。按要求提供资料，不阻碍依法审计，依意见整改并报告整改情况 -/
def collectiveAuditCooperationComplete (providesInformation allowsLawfulAudit implementsRectification reportsRectification : Bool) : Bool :=
  providesInformation && allowsLawfulAudit && implementsRectification && reportsRectification

theorem collectiveAuditCooperationCompleteRequiresReportsRectification (providesInformation allowsLawfulAudit implementsRectification : Bool) :
    collectiveAuditCooperationComplete providesInformation allowsLawfulAudit implementsRectification false = false := by simp [collectiveAuditCooperationComplete]

example : collectiveAuditCooperationComplete true true true true = true := by decide
example : collectiveAuditCooperationComplete true true true false = false := by decide
```

</details>

> 第三十三条　农村集体经济组织的理事会成员、监事会成员、经营管理人员，以及代行农村集体资产管理职能的村民委员会成员有下列行为之一的，由州、县（市）人民政府有关部门、乡镇人民政府（街道办事处）责令限期改正；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
> （一）非法改变农村集体资产所有权的；
> （二）违法处置、侵占、损害农村集体资产的；
> （三）不按照规定进行资产登记、资产评估、建立财务会计及档案管理制度的；
> （四）违反法律、法规和组织章程规定决定本集体经济组织重大事项的；
> （五）不按照组织章程规定履行经营管理职责的；
> （六）向有关部门提供的财务报告等材料中，作虚假记载或者隐瞒重要事实的；
> （七）管理人员离任时，未按照规定移交资料、印章的；
> （八）其他损害农村集体经济组织利益的行为。
> 农村集体经济组织理事会成员、监事会成员及经营管理人员有以上行为之一的，州、县（市）人民政府农业农村主管部门和乡镇人民政府（街道办事处）可以向农村集体经济组织提出暂停职务或者予以罢免的建议。

[第 33 条 · 责令限期改正触发条件 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L544)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令限期改正触发条件。对理事会、监事会成员、经营管理人员或代行集体资产管理职能的村委会成员实施所列违法违规行为，触发主管主体责令限期改正 -/
def correctionOrderTriggered (specifiedPerson listedMisconduct : Bool) : Bool :=
  specifiedPerson && listedMisconduct

theorem correctionOrderTriggeredRequiresSpecifiedPerson (listedMisconduct : Bool) :
    correctionOrderTriggered false listedMisconduct = false := by simp [correctionOrderTriggered]

example : correctionOrderTriggered true true = true := by decide
example : correctionOrderTriggered false true = false := by decide
```

</details>

> 第三十四条　州、县（市）人民政府及其有关部门的工作人员在农村集体经济组织的指导监督工作中有下列行为之一的，依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
> （一）挪用、侵占、损害农村集体资产的；
> （二）强制农村集体经济组织捐助或者向农村集体经济组织摊派的；
> （三）收到投诉举报或者发现违规问题不及时处理，造成农村集体资产损失或者其他不良影响的；
> （四）其他滥用职权、玩忽职守或者徇私舞弊的行为。
> 任何单位和个人违反规定向农村集体经济组织收费、集资、摊派的，由州、县（市）人民政府有关监督管理部门依法查处。

[第 34 条 · 拖延处理违规线索的处分条件 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L567)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拖延处理违规线索的处分条件。州、县市政府及有关部门工作人员在指导监督中收到投诉举报或发现违规不及时处理，且造成损失或其他不良影响的，依法给予处分 -/
def disciplineForDelayedResponse (coveredWorker inGuidanceOrSupervision receivedTipOrDetectedViolation delayed adverseImpact : Bool) : Bool :=
  coveredWorker && inGuidanceOrSupervision && receivedTipOrDetectedViolation && delayed && adverseImpact

theorem disciplineForDelayedResponseRequiresAdverseImpact (coveredWorker inGuidanceOrSupervision receivedTipOrDetectedViolation delayed : Bool) :
    disciplineForDelayedResponse coveredWorker inGuidanceOrSupervision receivedTipOrDetectedViolation delayed false = false := by simp [disciplineForDelayedResponse]

example : disciplineForDelayedResponse true true true true true = true := by decide
example : disciplineForDelayedResponse true true true true false = false := by decide
```

</details>

> 第三十五条　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。

[第 35 条 · 上位法法律责任适用 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L586)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上位法法律责任适用。存在违反本条例的行为，且法律或行政法规已经规定法律责任的，从其规定 -/
def usesHigherLevelLiabilityRule (violatesOrdinance liabilitySpecifiedInLawOrAdministrativeRegulation : Bool) : Bool :=
  violatesOrdinance && liabilitySpecifiedInLawOrAdministrativeRegulation

theorem usesHigherLevelLiabilityRuleRequiresLiabilitySpecifiedInLawOrAdministrativeRegulation (violatesOrdinance : Bool) :
    usesHigherLevelLiabilityRule violatesOrdinance false = false := by simp [usesHigherLevelLiabilityRule]

example : usesHigherLevelLiabilityRule true true = true := by decide
example : usesHigherLevelLiabilityRule true false = false := by decide
```

</details>

> 第三十六条　本条例自2022年5月1日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L600)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以有效民用日期的年月日整数序表示归档规定的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCollectiveStart (date : Nat) : Bool := decide (20220501 ≤ date)

theorem collectiveEffectiveBoundary :
    onOrAfterCollectiveStart 20220430 = false ∧ onOrAfterCollectiveStart 20220501 = true := by
  decide

example : onOrAfterCollectiveStart 20220501 = true := by decide
example : onOrAfterCollectiveStart 20220430 = false := by decide
```

</details>

### [湘西土家族苗族自治州平安建设条例](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2d1cd4d3e52)

索引公布日 2024-02-22，施行日 2024-03-01。

> 第一条　为了推进平安湘西建设，根据相关法律法规，结合实际，制定本条例。

[第 1 条 · 制定目的及依据 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的及依据。制定本条例旨在推进平安湘西建设，以相关法律法规为依据，并结合本州实际 -/
def fitsPeaceOrdinancePurpose (advancesPeacefulXiangxi basedOnApplicableLaw reflectsLocalConditions : Bool) : Bool :=
  advancesPeacefulXiangxi && basedOnApplicableLaw && reflectsLocalConditions

theorem fitsPeaceOrdinancePurposeRequiresAdvancesPeacefulXiangxi (basedOnApplicableLaw reflectsLocalConditions : Bool) :
    fitsPeaceOrdinancePurpose false basedOnApplicableLaw reflectsLocalConditions = false := by simp [fitsPeaceOrdinancePurpose]

example : fitsPeaceOrdinancePurpose true true true = true := by decide
example : fitsPeaceOrdinancePurpose false true true = false := by decide
```

</details>

> 第二条　州、县市平安建设组织协调机构在同级党委的领导下，负责本行政区域内平安建设的统筹协调、服务指导、监督检查工作，可以确定有关部门和单位作为平安建设成员单位。成员单位根据职责分工，开展平安建设工作。

[第 2 条 · 第一句组织协调机构的行政职责 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句组织协调机构的行政职责。州、县市组织协调机构在同级党委领导下负责统筹协调、服务指导和监督检查 -/
def coordinationDutiesMet (coordination guidance inspection : Bool) : Bool :=
  coordination && guidance && inspection

theorem inspectionRequiredDespiteCoordinationAndGuidance (inspection : Bool) :
    coordinationDutiesMet true true inspection = true → inspection = true := by
  simp [coordinationDutiesMet]

example : coordinationDutiesMet true true true = true := by decide
example : coordinationDutiesMet true true false = false := by decide
```

</details>

> 第三条　州、县市人民政府应当履行平安建设职责，将平安建设纳入国民经济和社会发展规划，所需经费纳入同级财政预算；应当完善社会治安整体防控体系建设，建立健全社会治安防控运行机制。
> 乡镇人民政府（街道办事处）负责本辖区内平安建设工作，明确专门机构或人员承担具体工作。
> 村民委员会（居民委员会）协助乡镇人民政府（街道办事处）开展平安建设工作，鼓励将平安建设纳入村规民约、居民公约。

[第 3 条 · 第一款规划和预算 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款规划和预算。州、县市人民政府应当将有关工作纳入国民经济和社会发展规划，并将所需经费纳入同级财政预算 -/
def planAndBudgetMet (inDevelopmentPlan inSameLevelBudget _inOtherLevelBudget : Bool) :
    Bool :=
  inDevelopmentPlan && inSameLevelBudget

theorem otherLevelBudgetCannotSubstitute (inDevelopmentPlan : Bool) :
    planAndBudgetMet inDevelopmentPlan false true = false := by
  simp [planAndBudgetMet]

example : planAndBudgetMet true true false = true := by decide
example : planAndBudgetMet true false true = false := by decide
```

</details>

> 第四条　州平安建设组织协调机构应当推动湘鄂渝黔平安建设边界联动协调机制建设，督促州行政区域边界的县、乡镇（街道）、村（社区）与湖北、重庆、贵州相邻地区开展治安联防、矛盾联调、信息共享等方面合作。

[第 4 条 · 跨省市行政协调职责 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨省市行政协调职责。州组织协调机构推动湘鄂渝黔边界联动协调机制，督促辖区边界基层单位和相邻地区开展矛盾联调等合作 -/
def borderCoordinationDutiesMet (developsInterregionalMechanism urgesLocalCooperation includesJointMediation : Bool) : Bool :=
  developsInterregionalMechanism && urgesLocalCooperation && includesJointMediation

theorem borderCoordinationDutiesMetRequiresUrgesLocalCooperation (developsInterregionalMechanism includesJointMediation : Bool) :
    borderCoordinationDutiesMet developsInterregionalMechanism false includesJointMediation = false := by simp [borderCoordinationDutiesMet]

example : borderCoordinationDutiesMet true true true = true := by decide
example : borderCoordinationDutiesMet true false true = false := by decide
```

</details>

> 第五条　州、县市人民政府、乡镇人民政府（街道办事处）应当在以下方面建立健全基层网格化社会服务管理平安建设机制：
> （一）加强网格员队伍建设；
> （二）规范网格工作事项清单管理；
> （三）实施部门和单位网格联系点制度；
> （四）鼓励社会各方面力量参与网格化社会服务管理。

[第 5 条 · 基层网格化社会服务制度 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层网格化社会服务制度。州、县市及乡镇街道建立人员队伍、事项清单、部门单位联系点制度并鼓励社会力量参与 -/
def communityNetworkGovernanceMet (buildsTeam managesTaskList setsContactPoints invitesCommunityParticipation : Bool) : Bool :=
  buildsTeam && managesTaskList && setsContactPoints && invitesCommunityParticipation

theorem communityNetworkGovernanceMetRequiresSetsContactPoints (buildsTeam managesTaskList invitesCommunityParticipation : Bool) :
    communityNetworkGovernanceMet buildsTeam managesTaskList false invitesCommunityParticipation = false := by simp [communityNetworkGovernanceMet]

example : communityNetworkGovernanceMet true true true true = true := by decide
example : communityNetworkGovernanceMet true true false true = false := by decide
```

</details>

> 第六条　州、县市人民政府、乡镇人民政府（街道办事处）应当加强社会安全稳定风险隐患排查治理：
> （一）建立健全风险隐患常态化排查预警、防范化解、应急处置、反馈报告等联动机制；
> （二）建立社会风险防控责任清单；
> （三）健全突发事件应急指挥系统；
> （四）开展家庭安全稳定风险和重大决策社会稳定风险评估，对可能影响社会稳定的风险按照规定通报和发布预警信息，落实安全责任，消除安全隐患，依法处置各类突发事件。

[第 6 条 · 风险责任清单和重大决策社会稳定风险评估 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风险责任清单和重大决策社会稳定风险评估。州、县市政府及乡镇街道分别核验责任清单和重大决策社会稳定风险评估这两项行政管理职责 -/
def riskGovernanceDutiesMet (hasResponsibilityList assessesMajorDecisions : Bool) : Bool :=
  hasResponsibilityList && assessesMajorDecisions

theorem riskGovernanceDutiesMetRequiresHasResponsibilityList (assessesMajorDecisions : Bool) :
    riskGovernanceDutiesMet false assessesMajorDecisions = false := by simp [riskGovernanceDutiesMet]

example : riskGovernanceDutiesMet true true = true := by decide
example : riskGovernanceDutiesMet false true = false := by decide
```

</details>

> 第七条　州、县市人民政府、乡镇人民政府（街道办事处）、有关部门和单位应当根据人口密度、治安状况和地理位置等因素，采取下列措施对重点区域领域、重点人群等实施重点防控：
> （一）城市广场、学校、医院、公园、商业中心、车站、机场、剧场、体育场馆、景区景点等重点区域的管理单位或者运营单位应当按照有关法律法规和技术标准配备安防人员和设施设备，制定突发事件应急预案，定期组织应急演练，提高防控能力；
> （二）自然资源、卫生健康、金融监管、公安等主管部门应当按照各自职责加强对征地拆迁、公共卫生、金融借贷、电信诈骗等重点领域的风险防范和治理；
> （三）公安、交通运输等主管部门应当加强对交通事故多发地段和存在交通安全隐患的路段进行排查整治，对重点运输行业、重点车辆源头实施管控，定期对运输行业开展安全检查，开展铁路、高速公路联防工作；乡镇人民政府（街道办事处）应当加强辖区内道路交通安全风险隐患治理，建立健全道路交通安全管理机制、联席会议制度，推进道路交通安全示范路创建；
> （四）公安、司法行政、卫生健康等有关主管部门和乡镇（街道）应当加强对吸毒人员、社区矫正对象及刑满释放人员、严重精神障碍患者等重点人群的服务与管理；
> （五）州、县市人民政府应当做好未成年人预防犯罪工作，建立健全未成年人保护机制，根据实际需要，合理设置专门学校；民政、教育等有关部门和单位应当建立健全未成年人协调保护机制，维护未成年人合法权益。

[第 7 条 · 第五项未成年人协调保护 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项未成年人协调保护。民政、教育等有关部门和单位建立健全未成年人协调保护机制并维护未成年人合法权益 -/
def childProtectionDutiesMet (coordinationMechanism protectsLawfulRights : Bool) : Bool :=
  coordinationMechanism && protectsLawfulRights

theorem childProtectionDutiesMetRequiresCoordinationMechanism (protectsLawfulRights : Bool) :
    childProtectionDutiesMet false protectsLawfulRights = false := by simp [childProtectionDutiesMet]

example : childProtectionDutiesMet true true = true := by decide
example : childProtectionDutiesMet false true = false := by decide
```

</details>

> 第八条　州、县市平安建设组织协调机构可以采取以下方式建立健全社会矛盾纠纷多元化解机制，推进矛盾纠纷化解法治化：
> （一）建设多元化解社会矛盾纠纷综合协调工作平台；
> （二）拓宽第三方参与社会矛盾纠纷化解的制度化渠道；
> （三）协调联动人民调解、司法调解、行政调解；
> （四）其他有利于社会矛盾纠纷多元化解机制的方式。
> 支持调解组织按照化解矛盾就地解决，村级调解三次不成功再上交、乡镇调解两次不成功再上交、县市调解终结的工作规程，开展矛盾纠纷调解。建立健全村（社区）、乡镇（街道）、县市调解层级制。
> 调解组织可以结合山区居住分散的特点，适时采取在农户院坝、田间地头等地协商调解纠纷。调解时，对不通晓通用语言文字的当事人，为其提供翻译服务。

[第 8 条 · 调解中的翻译服务 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调解中的翻译服务。调解时为不通晓通用语言文字的当事人提供翻译服务 -/
def meetsTranslationDuty (inMediation knowsCommonLanguage translationProvided : Bool) : Bool :=
  !inMediation || knowsCommonLanguage || translationProvided

theorem translationRequiredInMediation (translationProvided : Bool) :
    meetsTranslationDuty true false translationProvided = translationProvided := by
  simp [meetsTranslationDuty]

example : meetsTranslationDuty true false true = true := by decide
example : meetsTranslationDuty true false false = false := by decide
```

</details>

> 第九条　州、县市平安建设组织协调机构应当统筹推行诉源治理，实行矛盾化解流程清单管理，开展按层级化解矛盾纠纷工作，共同治理警源、访源、诉源、险源等多种源头。

[第 9 条 · 诉源治理及矛盾化解 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诉源治理及矛盾化解。州、县市组织协调机构统筹诉源治理，实行矛盾化解流程清单管理并按层级化解纠纷 -/
def disputeSourceGovernanceMet (coordinatesLitigationPrevention usesProcessList handlesDisputesByLevel : Bool) : Bool :=
  coordinatesLitigationPrevention && usesProcessList && handlesDisputesByLevel

theorem disputeSourceGovernanceMetRequiresUsesProcessList (coordinatesLitigationPrevention handlesDisputesByLevel : Bool) :
    disputeSourceGovernanceMet coordinatesLitigationPrevention false handlesDisputesByLevel = false := by simp [disputeSourceGovernanceMet]

example : disputeSourceGovernanceMet true true true = true := by decide
example : disputeSourceGovernanceMet true false true = false := by decide
```

</details>

> 第十条　人民团体、社会组织、企事业单位可以通过下列方式依法参与平安建设活动：
> （一）组织平安建设志愿服务组织和志愿者活动；
> （二）引导行业协会、商会等社会组织发挥行业自律作用，指导和支持会员参与平安建设，协助主管部门做好本行业平安建设有关工作；
> （三）推动各类新闻媒体开展见义勇为、助人为乐等平安建设典型事迹的公益宣传。

[第 10 条 · 社会主体依法参与方式 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会主体依法参与方式。人民团体、社会组织、企事业单位可以组织志愿服务、引导行业自律和会员参与或推动新闻媒体公益宣传，须依法进行 -/
inductive PeaceParticipation where
  | volunteerService | industrySelfRegulation | publicInterestMedia | other

def listedPeaceParticipation (lawful : Bool) (kind : PeaceParticipation) : Bool :=
  lawful && (match kind with
  | .volunteerService | .industrySelfRegulation | .publicInterestMedia => true
  | .other => false)

theorem volunteerParticipationRequiresLawfulness (lawful : Bool) :
    listedPeaceParticipation lawful .volunteerService = lawful := by
  simp [listedPeaceParticipation]

example : listedPeaceParticipation true .publicInterestMedia = true := by decide
example : listedPeaceParticipation false .industrySelfRegulation = false := by decide
```

</details>

> 第十一条　州、县市人民政府、乡镇人民政府（街道办事处）及有关部门应当健全完善自治、德治、法治相统一的平安创建工作机制，开展平安校园、平安医院系列平安创建，推进“枫桥式工作法”乡镇（街道）、村（社区）创建。

[第 11 条 · 平安创建工作机制 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平安创建工作机制。各级政府、乡镇街道及有关部门完善自治、德治、法治相统一的平安创建工作机制 -/
def communityGovernanceMechanismMet (communitySelfGovernance moralGovernance ruleOfLaw coordinatedTogether : Bool) : Bool :=
  communitySelfGovernance && moralGovernance && ruleOfLaw && coordinatedTogether

theorem communityGovernanceMechanismMetRequiresRuleOfLaw (communitySelfGovernance moralGovernance coordinatedTogether : Bool) :
    communityGovernanceMechanismMet communitySelfGovernance moralGovernance false coordinatedTogether = false := by simp [communityGovernanceMechanismMet]

example : communityGovernanceMechanismMet true true true true = true := by decide
example : communityGovernanceMechanismMet true true false true = false := by decide
```

</details>

> 第十二条　州、县市平安建设组织协调机构可以实行平安建设责任制，依法合理制定平安建设考核奖惩实施办法。

[第 12 条 · 责任制及考核办法权限 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任制及考核办法权限。州、县市组织协调机构可以实行责任制，考核奖惩实施办法应依法合理制定 -/
def assessmentRulesMeetArticle (prefectureOrCountyCoordinator lawful reasonable : Bool) : Bool :=
  prefectureOrCountyCoordinator && lawful && reasonable

theorem assessmentRulesMeetArticleRequiresReasonable (prefectureOrCountyCoordinator lawful : Bool) :
    assessmentRulesMeetArticle prefectureOrCountyCoordinator lawful false = false := by simp [assessmentRulesMeetArticle]

example : assessmentRulesMeetArticle true true true = true := by decide
example : assessmentRulesMeetArticle true true false = false := by decide
```

</details>

> 第十三条　本条例自2024年3月1日起施行。

[第 13 条 · 何时开始施行 · 查看 Lean 形式化](湘西土家族苗族自治州平安建设条例.lean#L223)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。对有效民用日期使用年月日整数序，界定此归档文本的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def peaceEffectiveFrom (date : Nat) : Bool := decide (20240301 ≤ date)

theorem peaceEffectiveFromFirstDay : peaceEffectiveFrom 20240229 = false ∧ peaceEffectiveFrom 20240301 = true := by
  decide

example : peaceEffectiveFrom 20240301 = true := by decide
example : peaceEffectiveFrom 20240229 = false := by decide
```

</details>

### [湘西土家族苗族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08)

索引公布日 2022-12-07，施行日 2023-01-01。

> 第十六条　禁止下列旅游不文明行为：
> （一）毁损文物古迹、风景名胜等旅游资源；
> （二）违反景区、景点管理规定，扰乱旅游秩序；
> （三）向游客索取小费，诱导、欺骗、强迫或者变相强迫游客购物或者参加额外付费旅游项目；
> （四）法律、法规禁止的其他旅游不文明行为。

[第 16 条 · 第十六条第二项 · 查看 Lean 形式化](湘西土家族苗族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第二项。违反景区或景点管理规定且扰乱旅游秩序的行为属于本项禁止情形。 -/
def art16SecondItem (breachesSiteRules disruptsTourismOrder : Bool) : Bool :=
  breachesSiteRules && disruptsTourismOrder

theorem art16_site_rule_and_disruption {breachesSiteRules disruptsTourismOrder : Bool}
    (breach : breachesSiteRules = true) (disruption : disruptsTourismOrder = true) :
    art16SecondItem breachesSiteRules disruptsTourismOrder = true := by
  simp [art16SecondItem, breach, disruption]

example : art16SecondItem true true = true := by decide
example : art16SecondItem true false = false := by decide
example : art16SecondItem false true = false := by decide
```

</details>

> 第十七条　禁止下列网络不文明行为：
> （一）利用互联网发布和传播虚假、低俗、淫秽、暴力等不良信息；
> （二）通过发帖、评论、人肉搜索等方式攻击、诽谤、谩骂他人，实施网络暴力；
> （三）通过电话、短信、微信等方式向不特定人发送商业信息，干扰他人正常生活；
> （四）法律、法规禁止的其他网络不文明行为。

[第 17 条 · 第十七条第三项 · 查看 Lean 形式化](湘西土家族苗族自治州文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第三项。通过电话、短信、微信等方式向不特定人发送商业信息并干扰他人正常生活的，属于本项禁止情形。 -/
def art17ThirdItem (usesCoveredChannel sendsCommercialMessage recipientsUnspecified
    disruptsNormalLife : Bool) : Bool :=
  usesCoveredChannel && sendsCommercialMessage && recipientsUnspecified && disruptsNormalLife

theorem art17_commercial_message_disruption {channel commercial unspecified disruption : Bool}
    (hc : channel = true) (hm : commercial = true)
    (hu : unspecified = true) (hd : disruption = true) :
    art17ThirdItem channel commercial unspecified disruption = true := by
  simp [art17ThirdItem, hc, hm, hu, hd]

example : art17ThirdItem true true true true = true := by decide
example : art17ThirdItem true true false true = false := by decide
example : art17ThirdItem true true true false = false := by decide
```

</details>

### [湘西土家族苗族自治州气象灾害防御条例](https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef)

索引公布日 2019-01-21，施行日 2019-03-01。

> 第十四条　【气候可行性论证】编制城乡规划、实施与气候条件密切相关的重点工程项目，应当按照国家强制性评估的要求进行气候可行性论证。
> 应当进行气候可行性论证的工程项目范围，由州气象主管机构会同相关部门按照有关法律法规和本州行政区域的气象灾害的实际情况确定，并向社会公布。

[第 14 条 · 气候可行性论证 · 查看 Lean 形式化](湘西土家族苗族自治州气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气候可行性论证。编制城乡规划或者实施与气候条件密切相关的重点工程项目，应按照国家强制性评估要求进行气候可行性论证。 -/
def requiresClimateAssessment (urbanRuralPlanning keyProject climateRelated : Bool) : Bool :=
  urbanRuralPlanning || (keyProject && climateRelated)

theorem climateRelatedKeyProjectRequiresAssessment (planning : Bool) :
    requiresClimateAssessment planning true true = true := by
  cases planning <;> decide

example : requiresClimateAssessment true false false = true := by decide
example : requiresClimateAssessment false true false = false := by decide
example : requiresClimateAssessment false false true = false := by decide
```

</details>

> 第三十二条　【气象信息传播法律责任】违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，
> 给予警告，可以处五万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
> （一）擅自向社会发布灾害性天气警报、气象灾害预警信号的；
> （二）广播、电视、报纸、电信等媒体未按照要求播发、刊登灾害性天气警报和气象灾
> 害预警信号的；
> （三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。

[第 32 条 · 气象信息传播处罚及裁量上限 · 查看 Lean 形式化](湘西土家族苗族自治州气象灾害防御条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象信息传播处罚及裁量上限。擅自发布有关警报或预警信号、媒体未按要求播发或刊登、传播虚假或非法渠道获取的相关信息，任一行为均可触发气象主管机构的罚款裁量，罚款上限为五万元。 -/
def weatherInformationFineAllowed
    (unauthorizedRelease mediaBreach improperInformation : Bool) (yuan : Nat) : Bool :=
  (unauthorizedRelease || mediaBreach || improperInformation) && decide (yuan ≤ 50000)

theorem unauthorizedReleaseFineBound (yuan : Nat) :
    weatherInformationFineAllowed true false false yuan = true ↔ yuan ≤ 50000 := by
  simp [weatherInformationFineAllowed]

example : weatherInformationFineAllowed false true false 50000 = true := by decide
example : weatherInformationFineAllowed true false false 50001 = false := by decide
example : weatherInformationFineAllowed false false false 100 = false := by decide
```

</details>

> 第三十五条　【实施日期】本条例自2019年3月1日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](湘西土家族苗族自治州气象灾害防御条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。本条例自2019年3月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def weatherArticleInEffectFrom35 (date : Nat) : Bool := decide (20190301 ≤ date)
theorem weatherStart35 : weatherArticleInEffectFrom35 20190301 = true := by decide
example : weatherArticleInEffectFrom35 20190302 = true := by decide
example : weatherArticleInEffectFrom35 20190228 = false := by decide
```

</details>

### [湘西土家族苗族自治州浦市历史文化名镇保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8)

索引公布日 2017-12-12，施行日 2018-03-01。

> 第十七条　建设控制地带东起沅水，北至护城河，西到浦阳路，南抵陆军监狱，范围内除核心区以外总面积约一百一十二公顷。
> 在建设控制地带内新建、扩建活动，应当经规划、文物等主管部门批准后才能进行，并且符合以下建设控制要求：
> （一）建筑层数不得超过四层，最高建筑檐口高度不得超过十三米；
> （二）外观造型采用青瓦坡屋顶，色彩以黑色、白色、灰色为主调；
> （三）外墙装饰应当使用与浦市历史文化名镇风貌相协调的建筑装饰材料。

[第 17 条 · 第二款建设控制地带内新建、扩建 · 查看 Lean 形式化](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款建设控制地带内新建、扩建。以厘米表示檐口高度，同时核对主管部门批准、层数、高度、屋顶、主调与外墙材料。 -/
def meetsConstructionControls (approved : Bool) (storeys eaveHeightCm : Nat)
    (tileRoof requiredMainColors compatibleWallMaterials : Bool) : Prop :=
  approved = true ∧ storeys ≤ 4 ∧ eaveHeightCm ≤ 1300 ∧
    tileRoof = true ∧ requiredMainColors = true ∧ compatibleWallMaterials = true

theorem constructionRejectedAboveEaveLimit {approved tileRoof requiredMainColors
    compatibleWallMaterials : Bool} {storeys eaveHeightCm : Nat}
    (overLimit : 1300 < eaveHeightCm) :
    ¬ meetsConstructionControls approved storeys eaveHeightCm tileRoof
      requiredMainColors compatibleWallMaterials := by
  intro meets
  exact (Nat.not_le_of_gt overLimit) meets.2.2.1

example : meetsConstructionControls true 4 1300 true true true := by
  unfold meetsConstructionControls
  decide

example : ¬ meetsConstructionControls true 4 1301 true true true := by
  unfold meetsConstructionControls
  decide

example : ¬ meetsConstructionControls false 4 1300 true true true := by
  unfold meetsConstructionControls
  decide
```

</details>

> 第十九条　对文物保护单位和保护规划确定保护的历史建筑进行维修的，应当依法办理相关审批手续。
> 古民居、古商铺等历史建筑、构筑物由所有权人进行维护。所有权人确实无能力维护的，经浦市历史文化名镇管理机构确认后，泸溪县人政府可以从保护资金中对历史建筑的维护和修缮给予补助，进行维护。

[第 19 条 · 第二款历史建筑维护和修缮补助 · 查看 Lean 形式化](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款历史建筑维护和修缮补助。在第二款所涉历史建筑范围内，以所有权人确实无能力维护且经管理机构确认为使用保护资金给予补助的前提。 -/
def meetsMaintenanceSubsidyPrerequisites (ownerUnableToMaintain agencyConfirmed : Bool) : Prop :=
  ownerUnableToMaintain = true ∧ agencyConfirmed = true

theorem subsidyPrerequisitesFailWithoutConfirmation (ownerUnableToMaintain : Bool) :
    ¬ meetsMaintenanceSubsidyPrerequisites ownerUnableToMaintain false := by
  intro prerequisites
  cases prerequisites.2

example : meetsMaintenanceSubsidyPrerequisites true true := by
  unfold meetsMaintenanceSubsidyPrerequisites
  decide

example : ¬ meetsMaintenanceSubsidyPrerequisites true false := by
  unfold meetsMaintenanceSubsidyPrerequisites
  decide
```

</details>

### [湘西土家族苗族自治州爱国卫生工作若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812)

索引公布日 2024-10-14，施行日 2024-11-01。

> 第五条　州、县（市）卫生健康部门应当组织开展吸烟危害和控制吸烟宣传教育。
> 禁止向未成年人销售烟草制品。经营者应当在经营场所显著位置设置不向未成年人销售烟草制品的标志。

[第 5 条 · 烟草制品销售场所 · 查看 Lean 形式化](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟草制品销售场所。禁止向未成年人销售烟草制品，经营者应在经营场所显著位置设置不向未成年人销售烟草制品的标志。 -/
def tobaccoRulesSatisfied (soldTobaccoToMinor prominentNoMinorSalesSign : Bool) : Bool :=
  !soldTobaccoToMinor && prominentNoMinorSalesSign

theorem saleToMinorFailsTobaccoRules (prominentSign : Bool) :
    tobaccoRulesSatisfied true prominentSign = false := by
  rfl

example : tobaccoRulesSatisfied false true = true := by decide
example : tobaccoRulesSatisfied false false = false := by decide
```

</details>

> 第十一条　任何单位和个人有权通过政务服务热线、信箱、电子邮箱等途径对违反本规定的行为进行投诉、举报。有关部门对投诉、举报事项应当及时处理和反馈，并对投诉人、举报人的信息予以保密。

[第 11 条 · 有关部门收到违反本规定行为的投诉或举报 · 查看 Lean 形式化](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门收到违反本规定行为的投诉或举报。有关部门应当及时处理和反馈，并对投诉人、举报人的信息予以保密。 -/
def complaintHandlingSatisfied (timelyHandling timelyFeedback identityInfoKeptConfidential : Bool) :
    Bool :=
  timelyHandling && timelyFeedback && identityInfoKeptConfidential

theorem timelyResponseStillRequiresConfidentiality (infoKeptConfidential : Bool) :
    complaintHandlingSatisfied true true infoKeptConfidential = infoKeptConfidential := by
  rfl

example : complaintHandlingSatisfied true true true = true := by decide
example : complaintHandlingSatisfied true false true = false := by decide
example : complaintHandlingSatisfied true true false = false := by decide
```

</details>

### [湘西土家族苗族自治州物业管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c)

索引公布日 2026-01-29，施行日 2026-03-01。

> 第四条　有下列情形之一的，街道办事处、乡镇人民政府应当组建物业管理委员会：
> （一）暂不具备召开业主大会条件的；
> （二）具备成立业主大会条件，但是确有困难未成立的；
> （三）业主大会未能选举产生业主委员会的；
> （四）业主委员会不能正常履职的。
> 物业管理委员会作为临时机构，由居（村）民委员会、业主代表组成，负责组织业主共同决定物业管理事项，推动召开业主大会、选举产生业主委员会，物业管理委员会自业主委员会产生之日起解散。

[第 4 条 · 临时物业管理委员会 · 查看 Lean 形式化](湘西土家族苗族自治州物业管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时物业管理委员会。四种情形任一触发组建义务 -/
def mustFormPropertyCommittee (cannotConvene eligibleButBlocked electionFailed cannotPerform : Bool) : Bool :=
  cannotConvene || eligibleButBlocked || electionFailed || cannotPerform

theorem formation_when_meeting_unavailable (blocked failed impaired : Bool) :
    mustFormPropertyCommittee true blocked failed impaired = true := by
  rfl

example : mustFormPropertyCommittee false false true false = true := by decide
example : mustFormPropertyCommittee false false false false = false := by decide
```

</details>

> 第十三条　业主应当履行按照约定支付物业服务费义务，业主违反约定逾期未支付物业服务费的，物业服务企业可以催告其在合理期限内支付；合理期限届满仍不支付的，物业服务企业可以提起诉讼或者申请仲裁。

[第 13 条 · 物业服务费争议 · 查看 Lean 形式化](湘西土家族苗族自治州物业管理若干规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务费争议。催告给予合理期限，期限届满仍未支付可诉讼或仲裁 -/
def mayLitigateOrArbitrate (overdueUnderAgreement reasonablePeriodExpired stillUnpaid : Bool) : Bool :=
  overdueUnderAgreement && reasonablePeriodExpired && stillUnpaid

theorem remedies_require_expired_payment_period (overdue unpaid : Bool) :
    mayLitigateOrArbitrate overdue false unpaid = false := by
  cases overdue <;> rfl

example : mayLitigateOrArbitrate true true true = true := by decide
example : mayLitigateOrArbitrate true true false = false := by decide
```

</details>

> 第二十一条　本规定自2026年3月1日起施行。

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [湘西土家族苗族自治州生物多样性保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a)

索引公布日 2020-08-07，施行日 2020-10-01。

> 第七条　州、县（市）人民政府应当将生物多样性保护内容纳入国民经济社会发展规划和国土空间规划，组织相关部门编制生物多样性保护规划或者行动计划，并公布实施。

[第 7 条 · 州、县（市）人民政府的保护规划职责 · 查看 Lean 形式化](湘西土家族苗族自治州生物多样性保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）人民政府的保护规划职责。保护内容纳入两类规划，组织编制保护规划或行动计划，并公布实施。 -/
def planningDutyMet (inDevelopmentPlan inSpatialPlan protectionPlan actionPlan publishedImplemented : Bool) : Bool :=
  inDevelopmentPlan && inSpatialPlan && (protectionPlan || actionPlan) && publishedImplemented

theorem actionPlanSatisfiesPlanningDuty :
    planningDutyMet true true false true true = true := by decide

example : planningDutyMet true true true false true = true := by decide
example : planningDutyMet true false true true true = false := by decide
example : planningDutyMet true true true false false = false := by decide
```

</details>

> 第十八条　州人民政府鼓励对重要的原产或者特有的具有重大价值潜力的野生生物遗传资源、农业遗传资源和相关传统知识进行开发研究和可持续利用。

[第 18 条 · 传统知识行政政策 · 查看 Lean 形式化](湘西土家族苗族自治州生物多样性保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统知识行政政策。州政府鼓励重要原产或特有资源相关传统知识的可持续利用。 -/
def traditionalKnowledgeSupport18 (prefectureGovernment valuableNativeOrEndemicResource associatedTraditionalKnowledge sustainableUse : Bool) : Bool := prefectureGovernment && valuableNativeOrEndemicResource && associatedTraditionalKnowledge && sustainableUse
theorem traditionalKnowledgeSupport18Positive : traditionalKnowledgeSupport18 true true true true = true := rfl
example : traditionalKnowledgeSupport18 true true true true = true := rfl
example : traditionalKnowledgeSupport18 true false true true = false := rfl
```

</details>

> 第十九条　州人民政府应当按照权限和程序划定生物多样性保护优先区域、生态保护红线，并向社会公布。
> 生物多样性保护优先区域、生态保护红线的调整应当以加强保护为目的，并按规定报批。

[第 19 条 · 保护优先区域和生态保护红线的调整 · 查看 Lean 形式化](湘西土家族苗族自治州生物多样性保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护优先区域和生态保护红线的调整。调整以加强保护为目的，并按规定报批。 -/
def adjustmentRequirementsMet (strengthensProtection submittedForApproval : Bool) : Bool :=
  strengthensProtection && submittedForApproval

theorem adjustmentRequiresSubmissionForApproval (strengthensProtection : Bool) :
    adjustmentRequirementsMet strengthensProtection false = false := by
  cases strengthensProtection <;> rfl

example : adjustmentRequirementsMet true true = true := by decide
example : adjustmentRequirementsMet false true = false := by decide
```

</details>

> 第二十六条　本条例所称生物遗传资源，是指具有遗传功能的生物材料，包括动物、植物和微生物种，以及种以下的分类单元，包括亚种、变种、品种、种质材料，以及生物体的器官、组织、细胞、基因及DNA片段。
> 本条例所称生物遗传资源相关传统知识，是指在长期的传统生产生活实践中创造、传承和发展的，有利于生物遗传资源保护和可持续利用的知识、技术创新和做法。
> 本条例所称惠益分享，是指生物遗传资源以及相关传统知识的提供者与使用者遵循事先知情同意原则和共同商定原则，公平公正地分享因利用生物遗传资源以及相关传统知识所产生的惠益。惠益有货币和非货币两种形式。
> 本条例所称可持续利用，是指依照可持续方式开发利用生物遗传资源以及相关传统知识，并产生经济产品和生态服务，包括生物遗传基因表达和自然代谢衍生的生物化学化合物。

[第 26 条 · 第二、三款 · 查看 Lean 形式化](湘西土家族苗族自治州生物多样性保护条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款。依据事先知情同意与共同商定公平分享货币或非货币惠益。 -/
def benefitSharing26 (provider user benefitsFromUse priorInformedConsent mutuallyAgreed fair equitable cashBenefit noncashBenefit : Bool) : Bool := provider && user && benefitsFromUse && priorInformedConsent && mutuallyAgreed && fair && equitable && (cashBenefit || noncashBenefit)
theorem benefitSharing26Positive : benefitSharing26 true true true true true true true false true = true := rfl
example : benefitSharing26 true true true true true true true false true = true := rfl
example : benefitSharing26 true true true false true true true true false = false := rfl
def relatedTraditionalKnowledge26 (traditionalPractice developedAndTransmitted aidsProtection supportsSustainableUse : Bool) : Bool :=
  traditionalPractice && developedAndTransmitted && aidsProtection && supportsSustainableUse
example : relatedTraditionalKnowledge26 true true true true = true := rfl
example : relatedTraditionalKnowledge26 false true true true = false := rfl
```

</details>

### [湘西土家族苗族自治州白云山国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235)

索引公布日 2016-12-12，施行日 2017-01-01。

> 第十四条　白云山保护区内单一物种种群数量增长过快，造成生态失衡的，白云山保护区管理机构可以依法采取相应预防调控措施。

[第 14 条 · 保护区内单一物种种群 · 查看 Lean 形式化](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区内单一物种种群。种群数量增长过快且造成生态失衡时，管理机构可以依法采取预防调控措施。 -/
def populationControl (inReserve singleSpecies rapidGrowth causesImbalance : Bool) : Bool :=
  inReserve && singleSpecies && rapidGrowth && causesImbalance

theorem populationControl_iff (inReserve singleSpecies rapidGrowth causesImbalance : Bool) :
    populationControl inReserve singleSpecies rapidGrowth causesImbalance = true ↔
      inReserve = true ∧ singleSpecies = true ∧ rapidGrowth = true ∧ causesImbalance = true := by
  cases inReserve <;> cases singleSpecies <;> cases rapidGrowth <;> cases causesImbalance <;> decide

example : populationControl true true true true = true := by decide
example : populationControl true true true false = false := by decide
```

</details>

> 第十五条　自治州人民政府、保靖县人民政府对白云山保护区内原有居民，在生态移民、生态补偿、节能工程、社会保障等方面给予重点扶持和优先安排。对白云山保护区核心区原有居民根据保护管理需要应当迁出的，依法给予安置；鼓励缓冲区、实验区原有居民迁出，并予以扶持和奖励。
> 白云山保护区因保护管理需要，使自然资源使用者的合法权益受到损害的，自治州人民政府、保靖县人民政府应当依法给予补偿。

[第 15 条 · 白云山保护区原有居民迁出 · 查看 Lean 形式化](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 白云山保护区原有居民迁出。核心区原有居民因保护管理需要应迁出的，依法给予安置；缓冲区和实验区原有居民迁出获得扶持和奖励。 -/
inductive RelocationZone where
  | core | buffer | experimental
  deriving DecidableEq

def coreRelocationPlacement (zone : RelocationZone)
    (existingResident requiredForManagement : Bool) : Bool :=
  decide (zone = .core) && existingResident && requiredForManagement

def relocationSupportReward (zone : RelocationZone)
    (existingResident movesOut : Bool) : Bool :=
  (decide (zone = .buffer) || decide (zone = .experimental)) && existingResident && movesOut

theorem coreRelocationPlacement_iff (zone : RelocationZone)
    (existingResident requiredForManagement : Bool) :
    coreRelocationPlacement zone existingResident requiredForManagement = true ↔
      zone = .core ∧ existingResident = true ∧ requiredForManagement = true := by
  cases zone <;> cases existingResident <;> cases requiredForManagement <;> decide

theorem relocationSupportReward_iff (zone : RelocationZone)
    (existingResident movesOut : Bool) :
    relocationSupportReward zone existingResident movesOut = true ↔
      (zone = .buffer ∨ zone = .experimental) ∧ existingResident = true ∧ movesOut = true := by
  cases zone <;> cases existingResident <;> cases movesOut <;> decide

example : coreRelocationPlacement .core true true = true := by decide
example : coreRelocationPlacement .core true false = false := by decide
example : relocationSupportReward .experimental true true = true := by decide
example : relocationSupportReward .buffer false true = false := by decide
```

</details>

> 第十八条　禁止在白云山保护区内猎捕、毒害野生动物，禁止收购和贩运白云山保护区内的野生动物及其制品。

[第 18 条 · 禁止行为与保护区域 · 查看 Lean 形式化](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止行为与保护区域。保护区内禁止猎捕和毒害，禁止收购、贩运来自保护区的野生动物及制品。 -/
def reserveWildlifeBan18 (captureOrHarm withinReserve purchaseOrTraffic fromReserve wildlifeOrProduct : Bool) : Bool := wildlifeOrProduct && ((captureOrHarm && withinReserve) || (purchaseOrTraffic && fromReserve))
theorem reserveWildlifeBan18Positive : reserveWildlifeBan18 false false true true true = true := rfl
example : reserveWildlifeBan18 false false true true true = true := rfl
example : reserveWildlifeBan18 false false true false true = false := rfl
```

</details>

### [湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f)

索引公布日 2025-10-11，施行日 2025-11-01。

> 第四条　县人民政府负责组织编制芙蓉镇历史文化名镇保护规划（以下简称保护规划），报省人民政府审批。
> 县人民政府负责芙蓉镇历史文化名镇保护规划的实施。
> 任何单位和个人不得擅自修改、变更或者不执行已通过的保护规划，确需调整或者变更的，应当按照原批准程序报批。

[第 4 条 · 已通过的芙蓉镇历史文化名镇保护规划 · 查看 Lean 形式化](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已通过的芙蓉镇历史文化名镇保护规划。确需调整或者变更时，应按原批准程序报批。 -/
def meetsPlanRevisionProcedure (revisionNecessary submitted originalProcedure : Bool) : Bool :=
  !revisionNecessary || (submitted && originalProcedure)

theorem originalApprovalProcedureRequired :
    meetsPlanRevisionProcedure true true false = false := by decide

example : meetsPlanRevisionProcedure true true true = true := by decide
example : meetsPlanRevisionProcedure true false true = false := by decide
```

</details>

> 第七条　建设控制地带内实行以下保护措施：
> （一）新建建筑、改建建筑建筑形式应当严格按照保护规划要求进行新建、改建，与传统建筑的风貌相协调，并依法履行报批手续；
> （二）新建、改建建筑高度、层数应当符合保护规划的要求，与传统风貌不协调的建筑，应当改造外观与历史风貌相协调，与核心保护范围有对景关系的建筑，应当控制其体量、色彩、材质，保证景观连续性；
> （三）保护规划规定的其它保护措施。

[第 7 条 · 建设控制地带内新建、改建建筑的第一项及第二项风貌措施 · 查看 Lean 形式化](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带内新建、改建建筑的第一项及第二项风貌措施。建筑形式、高度、层数应符合保护规划，并依法报批。传统风貌协调要求与对景建筑的体量、色彩、材质及景观连续性要求共同适用。 -/
def meetsConstructionControlMeasures
    (formConforms approvalFiled heightConforms floorCountConforms
      initiallyCompatible exteriorMadeCompatible facesCoreArea
      volumeControlled colorControlled materialsControlled landscapeContinuous : Bool) : Bool :=
  formConforms && approvalFiled && heightConforms && floorCountConforms &&
    (initiallyCompatible || exteriorMadeCompatible) &&
    (!facesCoreArea ||
      (volumeControlled && colorControlled && materialsControlled && landscapeContinuous))

theorem viewControlsRequiredForFacingBuildings :
    meetsConstructionControlMeasures
      true true true true true false true true true false true = false := by decide

example : meetsConstructionControlMeasures
    true true true true false true true true true true true = true := by decide
example : meetsConstructionControlMeasures
    true true true true false false false false false false false = false := by decide
```

</details>

### [湘西土家族苗族自治州花垣县矿山生态修复条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601951d8cc9f65b42)

索引公布日 2025-01-23，施行日 2025-03-01。

> 第一条　为了加强湘西土家族苗族自治州花垣县矿山生态修复，全面推进生态文明建设，促进高质量发展，根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》《湖南省地质环境保护条例》等法律法规，结合实际，制定本条例。

[第 1 条 · 制定目的 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的。本条例针对花垣县矿山生态修复，兼顾生态文明建设与高质量发展 -/
def fitsMiningRestorationPurpose (strengthensHuayuanRestoration advancesEcologicalCivilization furthersQualityDevelopment : Bool) : Bool :=
  strengthensHuayuanRestoration && advancesEcologicalCivilization && furthersQualityDevelopment

theorem fitsMiningRestorationPurposeRequiresStrengthensHuayuanRestoration (advancesEcologicalCivilization furthersQualityDevelopment : Bool) :
    fitsMiningRestorationPurpose false advancesEcologicalCivilization furthersQualityDevelopment = false := by simp [fitsMiningRestorationPurpose]

example : fitsMiningRestorationPurpose true true true = true := by decide
example : fitsMiningRestorationPurpose false true true = false := by decide
```

</details>

> 第二条　本条例适用于花垣县行政区域内矿山生态修复及其监督管理工作。
> 本条例所称矿山生态修复是指依靠自然生态调节能力或者通过人工措施干预，对因矿产资源勘查、开采及加工活动造成的地质安全隐患、土地损毁、植被破坏、水体污染等矿山生态问题进行修复。

[第 2 条 · 地域及事项适用范围 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项适用范围。花垣县内矿山生态修复及其监督管理工作适用本条例 -/
def mineRestorationOrdinanceApplies (withinHuayuan isMineRestorationOrItsOversight : Bool) : Bool :=
  withinHuayuan && isMineRestorationOrItsOversight

theorem mineRestorationOrdinanceAppliesRequiresWithinHuayuan (isMineRestorationOrItsOversight : Bool) :
    mineRestorationOrdinanceApplies false isMineRestorationOrItsOversight = false := by simp [mineRestorationOrdinanceApplies]

example : mineRestorationOrdinanceApplies true true = true := by decide
example : mineRestorationOrdinanceApplies false true = false := by decide
```

</details>

> 第三条　县人民政府建立政府主导、分级负责、部门联动、社会参与的矿山生态修复工作制度。
> 自然资源部门对矿山生态修复相关工作实施统一监督管理并组织验收。农业农村、生态环境、应急管理、林业、水利及其他有关部门按照县人民政府分工开展联合现场巡查、执法及协助验收等工作。
> 乡（镇）人民政府、街道办事处应当配合做好辖区内矿山生态修复相关工作。

[第 3 条 · 县级行政分工 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级行政分工。自然资源部门统一监督管理并组织验收，乡镇政府和街道办事处配合。 -/
def art3NaturalResourcesDuties (unifiedOversight organizedAcceptance : Bool) : Bool :=
  unifiedOversight && organizedAcceptance

theorem naturalResourcesDuties_both (oversight acceptance : Bool) :
    art3NaturalResourcesDuties oversight acceptance = true ↔
      oversight = true ∧ acceptance = true := by
  cases oversight <;> cases acceptance <;> decide

example : art3NaturalResourcesDuties true true = true := by decide
example : art3NaturalResourcesDuties true false = false := by decide
```

</details>

> 第四条　自然资源部门应当按照矿山生态环境逐步优化、损毁植被复绿、土地复垦利用、生态系统功能得到恢复和提升的原则编制国土空间生态修复专项规划，将其纳入国土空间规划总体布局。
> 出现下列情形之一的，矿山生态修复义务主体应当重新编制矿山生态保护修复方案：
> （一）原矿山的地质环境综合防治方案已超过适用年限的；
> （二）矿山的开采规模扩大、矿区范围或开采方式变更的；
> （三）采矿许可证到期的。

[第 4 条 · 重新编制修复方案 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重新编制修复方案。原综合防治方案超过适用年限、开采规模扩大、矿区范围变化、开采方式变化或采矿许可证到期任一情形，由义务主体重编 -/
def mustRewriteRestorationPlan (expiredPlan expandedScale changedArea
    changedMethod expiredPermit : Bool) : Bool :=
  expiredPlan || expandedScale || changedArea || changedMethod || expiredPermit

theorem permitExpiryTriggersNewPlan (expiredPlan expandedScale changedArea changedMethod : Bool) :
    mustRewriteRestorationPlan expiredPlan expandedScale changedArea changedMethod true = true := by
  simp [mustRewriteRestorationPlan]

example : mustRewriteRestorationPlan false false true false false = true := by decide
example : mustRewriteRestorationPlan false false false false false = false := by decide
```

</details>

> 第五条　矿山生态修复的义务主体按照下列规定确定：
> （一）经依法批准的探矿、采矿、浮选、尾矿库等生产运营活动造成矿山生态环境破坏的，运营单位为修复义务主体；
> （二）因违法行为造成矿山生态环境破坏的，造成破坏的单位或个人为修复义务主体；
> （三）由于历史原因遗留的、责任人灭失或难以确定的、因退出保护区或去产能等政策性原因关闭且明确由政府承担修复责任的废弃矿山，县人民政府为修复义务主体；
> （四）采矿权转让的，采矿权受让人应当履行原采矿权人的矿山生态修复义务。国家另有规定或者矿业权出让、转让合同另有约定的除外。

[第 5 条 · 采矿权转让后的义务 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采矿权转让后的义务。受让人原则上继续履行原采矿权人的修复义务，国家另有规定或矿业权出让、转让合同另有约定的除外 -/
def transfereeInheritsRestorationDuty (transferred nationalException contractException : Bool) : Bool :=
  transferred && !nationalException && !contractException

theorem nationalExceptionOverridesTransferDefault (transferred contractException : Bool) :
    transfereeInheritsRestorationDuty transferred true contractException = false := by
  simp [transfereeInheritsRestorationDuty]

example : transfereeInheritsRestorationDuty true false false = true := by decide
example : transfereeInheritsRestorationDuty true false true = false := by decide
```

</details>

> 第六条　县人民政府支持在生产的矿山按照绿色矿山标准进行升级改造。
> 新建的矿山应当达到绿色矿山建设标准，并满足以下条件：
> （一）矿业权人应当履行矿山生态修复义务，边开采边修复，并在矿山关闭前按规定程序向自然资源部门提交生态修复验收申请，完成矿山生态修复；
> （二）采矿权人应当依法设立矿山生态修复基金账户，按生态保护修复方案基金计提计划计提基金，专项用于矿山生态修复；自然资源部门负责与采矿权人及基金专户开户银行签订三方监管协议，明确基金计提与使用的程序、条件和违约责任等。

[第 6 条 · 新建矿山生态修复基金管理 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建矿山生态修复基金管理。采矿权人依法设基金账户，按生态保护修复方案计提计划计提并专用于生态修复 -/
def mineFundDutiesMet (accountEstablishedLawfully accrualFollowsPlan earmarkedForRestoration : Bool) : Bool :=
  accountEstablishedLawfully && accrualFollowsPlan && earmarkedForRestoration

theorem mineFundDutiesMetRequiresEarmarkedForRestoration (accountEstablishedLawfully accrualFollowsPlan : Bool) :
    mineFundDutiesMet accountEstablishedLawfully accrualFollowsPlan false = false := by simp [mineFundDutiesMet]

example : mineFundDutiesMet true true true = true := by decide
example : mineFundDutiesMet true true false = false := by decide
```

</details>

> 第七条　矿业权人和非法开采行为人等不履行矿山生态修复义务的，自然资源、农业农村、生态环境、应急管理、林业、水利等部门有权按照规定的程序和方式进行代履行：
> （一）逾期不履行的依法催告，经依法催告仍不履行的，可以直接组织或者委托第三方机构代履行；
> （二）委托第三方机构代履行的，应当通过公开竞争方式选定，但法律法规另有规定的除外；
> （三）代履行的方案、费用应当经过有资质的第三方评估确定；
> （四）代履行产生的矿山生态修复费用由负有修复义务的主体承担，拒不承担的，依照相关法律予以追偿。
> 矿业权人和非法开采行为人等不履行矿山生态修复义务，由县级以上人民政府相关部门依法予以处罚。

[第 7 条 · 委托代履行的选择程序 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托代履行的选择程序。委托第三方代履行时应公开竞争选定，法律法规另有规定的除外 -/
def mustUseCompetition (thirdPartyMandate statutoryException : Bool) : Bool :=
  thirdPartyMandate && !statutoryException

theorem delegatedRestorationNormallyRequiresCompetition :
    mustUseCompetition true false = true := by decide

example : mustUseCompetition true false = true := by decide
example : mustUseCompetition true true = false := by decide
```

</details>

> 第八条　在矿山生态修复工程中削坡减荷、消除地质灾害隐患等产生的土石料以及原地遗留的土石料，可以依法按流程无偿用于本修复工程；有剩余的，由县人民政府依法处置。
> 尾矿废石资源经省、州自然资源、应急管理等部门和县人民政府论证批准，可依法综合利用。
> 鼓励公民、法人和其他组织用科技手段对矿山的废砂进行再次生态利用。
> 鼓励矿山生态修复义务主体建设矿山公园、地质博物馆、湿地公园等多元化主题项目，推动矿山生态修复与文化、旅游等产业融合发展。

[第 8 条 · 鼓励修复义务主体建设主题项目 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励修复义务主体建设主题项目。矿山生态修复义务主体建设矿山公园、地质博物馆或湿地公园属于列明的鼓励事项 -/
inductive RestorationTheme where
  | minePark | geologyMuseum | wetlandPark | other

def isListedEncouragedTheme (responsibleEntity : Bool) (theme : RestorationTheme) : Bool :=
  responsibleEntity && (match theme with
  | .minePark | .geologyMuseum | .wetlandPark => true
  | .other => false)

theorem geologyMuseumIsEncouragedForResponsibleEntity (responsibleEntity : Bool) :
    isListedEncouragedTheme responsibleEntity .geologyMuseum = responsibleEntity := by
  simp [isListedEncouragedTheme]

example : isListedEncouragedTheme true .wetlandPark = true := by decide
example : isListedEncouragedTheme false .minePark = false := by decide
```

</details>

> 第九条　在符合国土空间总体规划、保护和改善生态环境、防治水土流失和土地荒漠化的情况下，鼓励、支持、引导单位和个人经依法批准，开发利用闲置的矿山生态修复土地和复垦废弃的建设用地；适宜开发为农用地的，优先开发成农用地。

[第 9 条 · 复垦土地优先开发为农用地 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 复垦土地优先开发为农用地。适格闲置修复土地或复垦废弃建设用地，在依法获批并符合规划和生态条件且适宜农用时，优先作农用地开发 -/
def prioritizeAgriculturalReuse (eligibleLand approved followsSpatialPlan protectsEcology preventsErosionAndDesertification suitableForAgriculture : Bool) : Bool :=
  eligibleLand && approved && followsSpatialPlan && protectsEcology && preventsErosionAndDesertification && suitableForAgriculture

theorem prioritizeAgriculturalReuseRequiresSuitableForAgriculture (eligibleLand approved followsSpatialPlan protectsEcology preventsErosionAndDesertification : Bool) :
    prioritizeAgriculturalReuse eligibleLand approved followsSpatialPlan protectsEcology preventsErosionAndDesertification false = false := by simp [prioritizeAgriculturalReuse]

example : prioritizeAgriculturalReuse true true true true true true = true := by decide
example : prioritizeAgriculturalReuse true true true true true false = false := by decide
```

</details>

> 第十条　县人民政府应当加强矿山生态修复宣传教育，增强全社会的矿山生态保护意识；建立矿山综合治理和生态修复举报机制。任何单位和个人都有权对不履行矿山生态修复责任、违法开采等行为向有关部门进行举报，接受举报的单位应当对举报人的相关信息予以保密，并及时调查核实处理。

[第 10 条 · 举报受理单位的义务 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报受理单位的义务。受理单位对举报人相关信息保密，并及时调查核实处理。 -/
def art10ComplaintHandling (confidential timelyInvestigationAndDisposition : Bool) : Bool :=
  confidential && timelyInvestigationAndDisposition

theorem complaintHandling_both (confidential timely : Bool) :
    art10ComplaintHandling confidential timely = true ↔
      confidential = true ∧ timely = true := by
  cases confidential <;> cases timely <;> decide

example : art10ComplaintHandling true true = true := by decide
example : art10ComplaintHandling false true = false := by decide
```

</details>

> 第十一条　鼓励和支持人民政府及有关部门、审判机关、检察机关与重庆市、贵州省相邻行政区域建立渝黔湘三省（市）三地锰矿集中区域环境资源执法司法保护协作联动机制，协作惩处行政边界区域破坏矿山生态的违法行为。

[第 11 条 · 跨界执法司法保护协作 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L196)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨界执法司法保护协作。鼓励人民政府及有关部门、审判机关、检察机关与重庆、贵州相邻行政区域建立锰矿集中区生态环境执法司法联动机制 -/
def encouragedMineProtectionCooperation (coveredPublicAuthority neighboringChongqingOrGuizhou manganeseMiningRegion environmentalProtectionCoordination : Bool) : Bool :=
  coveredPublicAuthority && neighboringChongqingOrGuizhou && manganeseMiningRegion && environmentalProtectionCoordination

theorem encouragedMineProtectionCooperationRequiresNeighboringChongqingOrGuizhou (coveredPublicAuthority manganeseMiningRegion environmentalProtectionCoordination : Bool) :
    encouragedMineProtectionCooperation coveredPublicAuthority false manganeseMiningRegion environmentalProtectionCoordination = false := by simp [encouragedMineProtectionCooperation]

example : encouragedMineProtectionCooperation true true true true = true := by decide
example : encouragedMineProtectionCooperation true false true true = false := by decide
```

</details>

> 第十二条　本条例自2025年3月1日起施行。

[第 12 条 · 何时开始施行 · 查看 Lean 形式化](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。对有效民用日期使用年月日整数序，界定此归档文本的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def mineEffectiveFrom (date : Nat) : Bool := decide (20250301 ≤ date)

theorem mineEffectiveFromFirstDay : mineEffectiveFrom 20250228 = false ∧ mineEffectiveFrom 20250301 = true := by
  decide

example : mineEffectiveFrom 20250301 = true := by decide
example : mineEffectiveFrom 20250228 = false := by decide
```

</details>

### [湘西土家族苗族自治州边城历史文化名镇保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9)

索引公布日 2018-10-15，施行日 2018-11-01。

> 第十条　花垣县人民政府负责组织编制保护规划，报省人民政府审批后公布。
> 任何单位和个人不得擅自修改、变更或者拒不执行已经批准的保护规划。确需调整或者变更的，按照原批准程序报批。

[第 10 条 · 第一款保护规划审批公布，第二款确需调整或变更时的报批 · 查看 Lean 形式化](湘西土家族苗族自治州边城历史文化名镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款保护规划审批公布，第二款确需调整或变更时的报批。县政府组织编制保护规划，报省政府审批后公布。确需调整或变更的，按原批准程序报批。 -/
def planningProcedure (countyOrganized provincialApprovalBeforePublication
    revisionNecessary originalApprovalProcedureFollowed : Bool) : Bool :=
  countyOrganized && provincialApprovalBeforePublication &&
    (!revisionNecessary || originalApprovalProcedureFollowed)

theorem revisionRequiresOriginalProcedure
    (countyOrganized provincialApprovalBeforePublication originalApprovalProcedureFollowed : Bool)
    (h : planningProcedure countyOrganized provincialApprovalBeforePublication
      true originalApprovalProcedureFollowed = true) :
    originalApprovalProcedureFollowed = true := by
  cases originalApprovalProcedureFollowed <;> simp_all [planningProcedure]

example : planningProcedure true true false false = true := by decide
example : planningProcedure true true true true = true := by decide
example : planningProcedure true true true false = false := by decide
```

</details>

> 第十四条　建设控制地带是指除核心保护区以外的，北至民师懂和马鞍碉山脊连线，西至清水江省界，东和南至三一九国道，最东至边城中心小学，最南至边城长途汽车站的保护范围，面积为55公顷。

[第 14 条 · 全文 · 查看 Lean 形式化](湘西土家族苗族自治州边城历史文化名镇保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。建设控制地带由法定界线限定并排除核心保护区，面积55公顷。 -/
def borderTownControlZone14 (insideNorthRidge insideWestProvinceBorder insideEastAndSouthRoadLimits insideSchoolAndStationExtents coreProtectionArea : Bool) : Bool := insideNorthRidge && insideWestProvinceBorder && insideEastAndSouthRoadLimits && insideSchoolAndStationExtents && !coreProtectionArea
theorem borderTownControlZone14Positive : borderTownControlZone14 true true true true false = true := rfl
example : borderTownControlZone14 true true true true false = true := rfl
example : borderTownControlZone14 true true true true true = false := rfl
def constructionControlAreaHectares14 : Nat := 55
example : constructionControlAreaHectares14 = 55 := rfl
```

</details>

> 第十七条　对文物保护单位和保护规划确定保护的历史建筑进行维修，应当依法办理相关审批手续。
> 古民居、老商铺等历史建筑由所有权人进行维护。所有权人确实无能力维护的，经管理机构确认后，花垣县人民政府可以从保护资金中对历史建筑的维护给予补助。

[第 17 条 · 第二款县政府对历史建筑维护给予补助的条件 · 查看 Lean 形式化](湘西土家族苗族自治州边城历史文化名镇保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款县政府对历史建筑维护给予补助的条件。古民居、老商铺等历史建筑原则上由所有权人维护。所有权人确实无能力维护且经管理机构确认后，花垣县政府可以从保护资金中给予维护补助。 -/
def maintenanceSubsidyPermitted (isHistoricBuilding ownerUnable
    managementConfirmed : Bool) : Bool :=
  isHistoricBuilding && (ownerUnable && managementConfirmed)

theorem subsidyRequiresInabilityAndConfirmation (isHistoricBuilding ownerUnable
    managementConfirmed : Bool)
    (h : maintenanceSubsidyPermitted isHistoricBuilding ownerUnable managementConfirmed = true) :
    ownerUnable = true ∧ managementConfirmed = true := by
  exact Bool.and_eq_true_iff.mp ((Bool.and_eq_true_iff.mp h).2)

example : maintenanceSubsidyPermitted true true true = true := by decide
example : maintenanceSubsidyPermitted true true false = false := by decide
example : maintenanceSubsidyPermitted true false true = false := by decide
```

</details>

### [湘西土家族苗族自治州野外用火管理若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449d3ef041060)

索引公布日 2024-12-11，施行日 2024-12-25。

> 第一条　为了有效管理野外用火行为，预防森林火灾，保护州内生态资源和人民财产安全，根据有关法律法规，制定本规定。

[第 1 条 · 制定目的 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的。野外用火管理制度的目的包括预防森林火灾并保护州内生态资源和人民财产安全 -/
def fitsWildfireRegulationPurpose (regulatesOutdoorFire preventsForestFire protectsEcology protectsProperty : Bool) : Bool :=
  regulatesOutdoorFire && preventsForestFire && protectsEcology && protectsProperty

theorem fitsWildfireRegulationPurposeRequiresProtectsProperty (regulatesOutdoorFire preventsForestFire protectsEcology : Bool) :
    fitsWildfireRegulationPurpose regulatesOutdoorFire preventsForestFire protectsEcology false = false := by simp [fitsWildfireRegulationPurpose]

example : fitsWildfireRegulationPurpose true true true true = true := by decide
example : fitsWildfireRegulationPurpose true true true false = false := by decide
```

</details>

> 第二条　本规定适用于本行政区内森林防火区、农业生产区的野外用火管理监督活动。
> 森林防火区，是指林地及距离林地边缘不少于三十米范围内的区域。具体范围由县（市）人民政府划定，并向社会公布。自然保护区、森林公园、地质公园、风景名胜区、湿地公园和国有林场及重点水源涵养林为重点森林防火区，实行全年森林防火，全年为森林防火期。其它区域为一般森林防火区。
> 农业生产区，是指城市建成区、森林防火区之外的农业生产区域。

[第 2 条 · 监督管理地域范围 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理地域范围。州内森林防火区或农业生产区的野外用火管理监督活动适用本规定 -/
inductive OutdoorManagementArea where
  | forestPrevention | agriculturalProduction | other

def outdoorRuleApplies (inPrefecture outdoorFireOversight : Bool)
    (area : OutdoorManagementArea) : Bool :=
  inPrefecture && outdoorFireOversight && (match area with
  | .forestPrevention | .agriculturalProduction => true
  | .other => false)

theorem outsidePrefectureExcluded (outdoorFireOversight : Bool) (area : OutdoorManagementArea) :
    outdoorRuleApplies false outdoorFireOversight area = false := by
  simp [outdoorRuleApplies]

example : outdoorRuleApplies true true .agriculturalProduction = true := by decide
example : outdoorRuleApplies true true .other = false := by decide
```

</details>

> 第三条　州、县（市）人民政府统一领导本行政区域内野外用火管理监督工作。
> 林业部门负责组织指导森林防火区的野外用火管理监督工作；农业农村部门负责农业生产区的野外农事用火安全监督和指导工作。
> 应急管理、公安、生态环境及其他部门在各自职责范围内负责野外用火分区、分类管理及监督等工作。

[第 3 条 · 林业与农业农村部门的指导分工 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林业与农业农村部门的指导分工。林业部门负责森林防火区，农业农村部门负责农业生产区农事用火监督指导 -/
inductive FireOversightArea where
  | forestPrevention | agriculturalActivity

inductive FireOversightDepartment where
  | forestry | agricultureAndRuralAffairs
  deriving DecidableEq

def provinceAreaDepartment (area : FireOversightArea) : FireOversightDepartment :=
  match area with
  | .forestPrevention => .forestry
  | .agriculturalActivity => .agricultureAndRuralAffairs

theorem forestAreaAssignedToForestry :
    provinceAreaDepartment .forestPrevention = .forestry := rfl

example : provinceAreaDepartment .agriculturalActivity = .agricultureAndRuralAffairs := by decide
example : provinceAreaDepartment .agriculturalActivity ≠ .forestry := by decide
```

</details>

> 第四条　乡（镇）人民政府、街道办事处负责辖区内野外用火的管理监督工作，定期组织防火演练，并在春节、清明、中元等传统节日和春种秋收野外用火集中期间开展安全野外用火宣传。
> 村（居）民委员会负责协助做好本辖区内有关野外用火管理监督工作。

[第 4 条 · 乡镇街道宣传职责 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇街道宣传职责。乡镇政府和街道办在传统节日以及春种秋收野外用火集中期间开展安全宣传 -/
def seasonalPublicityDutiesMet (traditionalFestivalPublicity springSowingPublicity autumnHarvestPublicity : Bool) : Bool :=
  traditionalFestivalPublicity && springSowingPublicity && autumnHarvestPublicity

theorem seasonalPublicityDutiesMetRequiresTraditionalFestivalPublicity (springSowingPublicity autumnHarvestPublicity : Bool) :
    seasonalPublicityDutiesMet false springSowingPublicity autumnHarvestPublicity = false := by simp [seasonalPublicityDutiesMet]

example : seasonalPublicityDutiesMet true true true = true := by decide
example : seasonalPublicityDutiesMet false true true = false := by decide
```

</details>

> 第五条　对限制（无）民事行为能力人负有监护责任的组织和个人，应当依法履行监护职责，加强对被监护人野外用火安全日常性教育和监督。

[第 5 条 · 监护职责 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L167)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护职责。负监护责任的组织个人应依法履责，并加强被监护人日常野外用火安全教育和监督 -/
def guardianEducationSupervisionMet (performsLawfulGuardianship dailyEducation dailySupervision : Bool) : Bool :=
  performsLawfulGuardianship && dailyEducation && dailySupervision

theorem guardianEducationSupervisionMetRequiresDailySupervision (performsLawfulGuardianship dailyEducation : Bool) :
    guardianEducationSupervisionMet performsLawfulGuardianship dailyEducation false = false := by simp [guardianEducationSupervisionMet]

example : guardianEducationSupervisionMet true true true = true := by decide
example : guardianEducationSupervisionMet true true false = false := by decide
```

</details>

> 第六条　单位和个人在重点森林防火区禁止野外用火，确因防治病虫鼠害、冻害、造林抚育、工程建设等特殊情况需用火的，应当经县（市）人民政府批准。
> 一般森林防火区在森林防火期内禁止野外用火，确因实际情况需要用火的，县（市）人民政府可以委托乡（镇）人民政府、街道办事处批准。

[第 6 条 · 重点森林防火区行政审批 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点森林防火区行政审批。重点森林防火区所列特殊情形需用火的，应经县市人民政府批准。模型仅核验该款治理条件 -/
def keyAreaExceptionApproved (specialNeed countyApproved : Bool) : Bool :=
  specialNeed && countyApproved

theorem keyAreaRequiresCountyApproval (specialNeed : Bool) :
    keyAreaExceptionApproved specialNeed false = false := by
  simp [keyAreaExceptionApproved]

example : keyAreaExceptionApproved true true = true := by decide
example : keyAreaExceptionApproved true false = false := by decide
```

</details>

> 第七条　单位和个人在农业生产区进行焚烧秸秆、荒草等容易引发森林火灾的农事野外用火行为，应当提前向村（居）民委员会报告。用火过程中，遵守用火规定；用火结束后，检查清理完用火现场。
> 村（居）民委员会应当将收到的用火报告送乡（镇）人民政府、街道办事处备案，并组织人员现场监督用火行为。

[第 7 条 · 村居委会收到报告后的职责 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居委会收到报告后的职责。收到农业生产区农事野外用火报告后，村居委会送交乡镇政府或街道办备案，并组织现场监督 -/
def villageReportProcessingComplete (forwardedForFiling arrangedOnSiteSupervision : Bool) : Bool :=
  forwardedForFiling && arrangedOnSiteSupervision

theorem villageReportProcessingCompleteRequiresForwardedForFiling (arrangedOnSiteSupervision : Bool) :
    villageReportProcessingComplete false arrangedOnSiteSupervision = false := by simp [villageReportProcessingComplete]

example : villageReportProcessingComplete true true = true := by decide
example : villageReportProcessingComplete false true = false := by decide
```

</details>

> 第八条　州、县（市）人民政府应当建立野外用火管理研判会商、联防联控和信息共享机制，协调责任单位、责任企业的联防联控工作。
> 县（市）、乡（镇）人民政府、街道办事处与相邻县（市）、乡（镇）人民政府、街道办事处之间应当建立野外用火联防联控和信息共享机制。
> 乡（镇）人民政府、街道办事处支持村（居）民委员会建立以户为单位的野外用火联防联控机制、组织人员开展巡林巡山巡村工作。

[第 8 条 · 分级协同 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分级协同。区分州县统筹、相邻地方协同与乡镇街道支持村居。 -/
inductive GovernmentLevel where
  | prefecture | county | township | subdistrict
  deriving DecidableEq

structure CoordinationDuties where
  consultation : Bool
  jointControl : Bool
  informationSharing : Bool
  coordinateResponsibleEntities : Bool
  neighboringJointControl : Bool
  neighboringInformationSharing : Bool
  supportVillageMechanismsAndPatrols : Bool
  deriving DecidableEq

def coordinationDuties (level : GovernmentLevel) (hasNeighbor : Bool) :
    CoordinationDuties :=
  let overall := decide (level = .prefecture ∨ level = .county)
  let localSupport := decide (level = .township ∨ level = .subdistrict)
  let neighboring := hasNeighbor && (decide (level = .county) || localSupport)
  ⟨overall, overall, overall, overall, neighboring, neighboring, localSupport⟩

theorem county_coordination (hasNeighbor : Bool) :
    coordinationDuties .county hasNeighbor =
      ⟨true, true, true, true, hasNeighbor, hasNeighbor, false⟩ := by
  cases hasNeighbor <;> decide

example : (coordinationDuties .township true).supportVillageMechanismsAndPatrols =
    true := by decide
example : (coordinationDuties .prefecture true).neighboringInformationSharing =
    false := by decide
```

</details>

> 第九条　县（市）人民政府应当制定违规野外用火举报奖励办法。明确举报方式，对公民、法人和其他组织属实的举报行为予以奖励，对野外用火管理工作有突出表现的单位和个人予以表彰。

[第 9 条 · 举报奖励与表彰 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报奖励与表彰。县级政府制定办法、明确举报方式，按举报是否属实和工作表现分别确定奖励和表彰。 -/
inductive Reporter where
  | citizen | legalPerson | otherOrganization
  deriving DecidableEq

structure AwardDuties where
  makeCountyMeasures : Bool
  specifyReportingChannels : Bool
  rewardReport : Bool
  recognizePerformance : Bool
  deriving DecidableEq

def awardDuties (report : Option Reporter) (verified outstanding : Bool) :
    AwardDuties :=
  ⟨true, true, report.isSome && verified, outstanding⟩

theorem recognition_independent_of_report (report : Option Reporter)
    (verified outstanding : Bool) :
    (awardDuties report verified outstanding).recognizePerformance = outstanding ∧
    (awardDuties report false outstanding).rewardReport = false := by
  constructor
  · rfl
  · cases report <;> rfl

example : (awardDuties (some .legalPerson) true false).rewardReport = true := by decide
example : (awardDuties (some .otherOrganization) false true).rewardReport = false := by decide
```

</details>

> 第十条　违反本法规第六条规定，未经批准擅自野外用火的，由乡（镇）人民政府、街道办事处依法处理；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。

[第 10 条 · 未经审批的违法行为处理 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L212)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经审批的违法行为处理。违反第六条擅自野外用火，由乡镇政府或街道办依法处理，造成损失的依法承担赔偿责任 -/
def compensationTriggered (violatesArticleSix causedLoss : Bool) : Bool :=
  violatesArticleSix && causedLoss

theorem lossFromArticleSixViolationTriggersCompensation (causedLoss : Bool) :
    compensationTriggered true causedLoss = causedLoss := by simp [compensationTriggered]

example : compensationTriggered true true = true := by decide
example : compensationTriggered true false = false := by decide
```

</details>

> 第十一条　本规定自2024年12月25日起施行。

[第 11 条 · 何时开始施行 · 查看 Lean 形式化](湘西土家族苗族自治州野外用火管理若干规定.lean#L226)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。对有效民用日期使用年月日整数序，界定此归档文本的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireEffectiveFrom (date : Nat) : Bool := decide (20241225 ≤ date)

theorem fireEffectiveFromFirstDay : fireEffectiveFrom 20241224 = false ∧ fireEffectiveFrom 20241225 = true := by
  decide

example : fireEffectiveFrom 20241225 = true := by decide
example : fireEffectiveFrom 20241224 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [湘西世界地质公园保护条例](原文/湘西世界地质公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 并列工作原则逐项记录](条文补录14028.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14022.lean#L10) · [第 5 条 · 机构身份与职责记录](条文补录14022.lean#L28) · [第 6 条 · 适用语境与履行义务](条文补录14031.lean#L11) · [第 7 条 · 义务中的两项关联记录](条文补录14016.lean#L12) · [第 8 条 · 同句分段核对可选行为与禁止](条文补录14024.lean#L12) · [9](湘西世界地质公园保护条例.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14022.lean#L46) · [第 11 条 · 机构身份与应办事项记录](条文补录14022.lean#L64) · [12](湘西世界地质公园保护条例.lean#L32) · [第 13 条 · 机构身份与应办事项记录](条文补录14022.lean#L82) · [第 14 条 · 工作措施与目标分列核对](条文补录14025.lean#L12) · [第 15 条 · 政策表述与事项](条文补录14026.lean#L13) · [第 16 条 · 适用语境与履行义务](条文补录14031.lean#L28) · [第 17 条 · 适用语境与行使权利](条文补录14031.lean#L45) · [第 18 条 · 处理依据转引核对](条文补录14008.lean#L11) · [第 19 条 · 处分对象及认定核对](条文补录14008.lean#L29) · [第 20 条 · 何时开始施行](条文补录14201.lean#L14) |
| [湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例](原文/湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 数量下限](条文补录101.lean#L26) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 32 条 · 过半数](条文补录101.lean#L37) · [第 33 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 34 条 · 期限余量](数值规则.lean#L11) · [第 35 条 · 日数余量](条文补录001.lean#L14) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L25) · [第 38 条 · 日数余量](条文补录001.lean#L29) · [第 39 条 · 编制文件](条文补录1601.lean#L12) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 42 条 · 并列行为核对](条文补录2301.lean#L12) · [第 43 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [44](湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例.lean#L11) · [第 45 条 · 报告报送要求](条文补录2401.lean#L11) · [第 46 条 · 期间授权分支核对](条文补录3701.lean#L54) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 49 条 · 主体许可行为](条文补录901.lean#L12) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 51 条 · 何时开始施行](条文补录001.lean#L42) |
| [湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定](原文/湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8) | 7 | [1](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L11) · [第 2 条 · 指定主体实际经办的核对](条文补录14020.lean#L10) · [第 3 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [6](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L41) · [第 7 条 · 何时开始施行](条文补录14201.lean#L28) |
| [湘西土家族苗族自治州农村村民住房建设若干规定](原文/湘西土家族苗族自治州农村村民住房建设若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14030.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L62) · [第 4 条 · 指定主体实际经办的核对](条文补录14020.lean#L27) · [第 5 条 · 授权范围和办理记录](条文补录14005.lean#L12) · [第 6 条 · 分工和事项分别核对](条文补录14010.lean#L10) · [第 7 条 · 机构身份与应办事项记录](条文补录14022.lean#L100) · [第 8 条 · 同句分段核对义务与义务](条文补录14024.lean#L30) · [9](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L11) · [10](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L32) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 列举禁令的行为命中](条文补录14013.lean#L12) · [第 13 条 · 完整前件与适用依据分支](条文补录14007.lean#L11) · [第 14 条 · 逐项履行和适用性核对](条文补录14021.lean#L12) · [第 15 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L12) · [第 16 条 · 处分对象及认定核对](条文补录14008.lean#L47) · [第 17 条 · 何时开始施行](条文补录14201.lean#L42) |
| [湘西土家族苗族自治州农村集体经济促进和管理条例](原文/湘西土家族苗族自治州农村集体经济促进和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225814401828fd3444e1069) | 36 | [1](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L59) · [2](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L73) · [3](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L87) · [4](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L112) · [5](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L126) · [6](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L144) · [7](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L158) · [8](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L172) · [9](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L194) · [10](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L208) · [11](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L229) · [12](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L244) · [13](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L263) · [14](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L279) · [15](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L293) · [16](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L312) · [17](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L326) · [18](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L340) · [19](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L354) · [20](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L368) · [21](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L382) · [22](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L396) · [23](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L410) · [24](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L423) · [25](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L11) · [26](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L27) · [27](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L437) · [28](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L452) · [29](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L469) · [30](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L486) · [31](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L501) · [32](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L516) · [33](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L544) · [34](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L567) · [35](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L586) · [36](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L600) |
| [湘西土家族苗族自治州平安建设条例](原文/湘西土家族苗族自治州平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2d1cd4d3e52) | 13 | [1](湘西土家族苗族自治州平安建设条例.lean#L54) · [2](湘西土家族苗族自治州平安建设条例.lean#L11) · [3](湘西土家族苗族自治州平安建设条例.lean#L26) · [4](湘西土家族苗族自治州平安建设条例.lean#L68) · [5](湘西土家族苗族自治州平安建设条例.lean#L82) · [6](湘西土家族苗族自治州平安建设条例.lean#L100) · [7](湘西土家族苗族自治州平安建设条例.lean#L118) · [8](湘西土家族苗族自治州平安建设条例.lean#L137) · [9](湘西土家族苗族自治州平安建设条例.lean#L158) · [10](湘西土家族苗族自治州平安建设条例.lean#L172) · [11](湘西土家族苗族自治州平安建设条例.lean#L195) · [12](湘西土家族苗族自治州平安建设条例.lean#L209) · [13](湘西土家族苗族自治州平安建设条例.lean#L223) |
| [湘西土家族苗族自治州文明行为促进条例](原文/湘西土家族苗族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14030.lean#L26) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L79) · [第 4 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L118) · [第 6 条 · 适用语境与履行义务](条文补录14031.lean#L96) · [第 7 条 · 逐年活动月份核对](条文补录14004.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14031.lean#L113) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 10 条 · 列举禁令的行为命中](条文补录14013.lean#L29) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 13 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 14 条 · 列举禁令的行为命中](条文补录14013.lean#L46) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [16](湘西土家族苗族自治州文明行为促进条例.lean#L11) · [17](湘西土家族苗族自治州文明行为促进条例.lean#L32) · [第 18 条 · 列举禁令的行为命中](条文补录14013.lean#L63) · [第 19 条 · 机构身份与应办事项记录](条文补录14022.lean#L136) · [第 20 条 · 机构身份与应办事项记录](条文补录14022.lean#L154) · [第 21 条 · 指定主体共同办理的核对](条文补录14020.lean#L44) · [第 22 条 · 完整前件与适用依据分支](条文补录14007.lean#L28) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 24 条 · 适用语境与履行义务](条文补录14031.lean#L130) · [第 25 条 · 转引依据与办理记录](条文补录14018.lean#L10) · [第 26 条 · 两项措施逐项核对](条文补录14025.lean#L31) · [第 27 条 · 机构身份与应办事项记录](条文补录14022.lean#L172) · [第 28 条 · 机构身份与应办事项记录](条文补录14022.lean#L190) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 30 条 · 同一义务下的连续要求记录](条文补录14003.lean#L11) · [第 31 条 · 机构身份与应办事项记录](条文补录14022.lean#L208) · [第 32 条 · 机构身份与应办事项记录](条文补录14022.lean#L226) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 34 条 · 适用语境与履行义务](条文补录14031.lean#L147) · [第 35 条 · 机构身份与应办事项记录](条文补录14022.lean#L244) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 37 条 · 适用语境与履行义务](条文补录14031.lean#L164) · [第 38 条 · 处理依据转引核对](条文补录14008.lean#L65) · [第 39 条 · 何时开始施行](条文补录14201.lean#L56) |
| [湘西土家族苗族自治州气象灾害防御条例](原文/湘西土家族苗族自治州气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef) | 35 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14031.lean#L181) · [第 5 条 · 适用语境与履行义务](条文补录14031.lean#L198) · [第 6 条 · 指定主体实际经办的核对](条文补录14020.lean#L61) · [第 7 条 · 适用语境与履行义务](条文补录14031.lean#L215) · [第 8 条 · 适用语境与履行义务](条文补录14031.lean#L232) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 10 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 12 条 · 同句分段核对禁止与禁止](条文补录14024.lean#L48) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [14](湘西土家族苗族自治州气象灾害防御条例.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14022.lean#L262) · [第 16 条 · 适用语境与履行义务](条文补录14031.lean#L249) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 19 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L30) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 21 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L11) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 23 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 25 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 26 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L45) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 29 条 · 指定主体实际经办的核对](条文补录14020.lean#L78) · [第 30 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [32](湘西土家族苗族自治州气象灾害防御条例.lean#L28) · [第 33 条 · 刑事责任分支](条文补录14029.lean#L13) · [第 34 条 · 处理依据转引核对](条文补录14008.lean#L83) · [35](湘西土家族苗族自治州气象灾害防御条例.lean#L60) |
| [湘西土家族苗族自治州浦市历史文化名镇保护管理条例](原文/湘西土家族苗族自治州浦市历史文化名镇保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L65) · [第 2 条 · 明列经办方与办理记录](条文补录14002.lean#L12) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L266) · [第 4 条 · 适用语境与履行义务](条文补录14031.lean#L283) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L280) · [第 6 条 · 机构身份与职责记录](条文补录14022.lean#L298) · [第 7 条 · 职责清单中适用项目的记录](条文补录14013.lean#L80) · [第 8 条 · 赔偿和致损归属核对](条文补录14008.lean#L101) · [第 9 条 · 机构身份与应办事项记录](条文补录14022.lean#L316) · [第 10 条 · 指定主体实际经办的核对](条文补录14020.lean#L95) · [第 11 条 · 列明手段与对应事项核对](条文补录14017.lean#L11) · [第 12 条 · 机构身份与职责记录](条文补录14022.lean#L334) · [第 13 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 15 条 · 计量要求的包含式上限](条文补录14019.lean#L11) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [17](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L11) · [第 18 条 · 指定事件之前的办理记录](条文补录14014.lean#L10) · [19](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L45) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 21 条 · 机构身份与应办事项记录](条文补录14022.lean#L352) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 23 条 · 机构身份与应办事项记录](条文补录14022.lean#L370) · [第 24 条 · 机构身份与应办事项记录](条文补录14022.lean#L388) · [第 25 条 · 按项核对政策支持](条文补录14015.lean#L12) · [第 26 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 28 条 · 同句分段核对义务与禁止](条文补录14024.lean#L66) · [第 29 条 · 同句分段核对义务与禁止](条文补录14024.lean#L84) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 31 条 · 履职行为处分核对](条文补录14001.lean#L12) · [第 32 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 33 条 · 处理依据转引核对](条文补录14008.lean#L119) · [第 34 条 · 逐年活动日期核对](条文补录14004.lean#L26) · [第 35 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) |
| [湘西土家族苗族自治州爱国卫生工作若干规定](原文/湘西土家族苗族自治州爱国卫生工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812) | 13 | [第 1 条 · 地域边界与适用事项比对](条文补录14030.lean#L41) · [第 2 条 · 机构身份与应办事项记录](条文补录14022.lean#L406) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 4 条 · 工作措施与目标分列核对](条文补录14025.lean#L50) · [5](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L11) · [第 6 条 · 机构身份与应办事项记录](条文补录14022.lean#L424) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 8 条 · 同一义务下的连续要求记录](条文补录14003.lean#L28) · [第 9 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [11](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L27) · [第 12 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 13 条 · 何时开始施行](条文补录14201.lean#L70) |
| [湘西土家族苗族自治州物业管理若干规定](原文/湘西土家族苗族自治州物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L83) · [第 2 条 · 机构身份与应办事项记录](条文补录14022.lean#L442) · [第 3 条 · 机构身份与应办事项记录](条文补录14022.lean#L460) · [4](湘西土家族苗族自治州物业管理若干规定.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L478) · [第 6 条 · 指定事件之前的办理记录](条文补录14014.lean#L26) · [第 7 条 · 主语或事项与履行记录](条文补录14011.lean#L12) · [第 8 条 · 适用语境与履行义务](条文补录14031.lean#L300) · [第 9 条 · 完整前件与应办分支](条文补录14007.lean#L45) · [第 10 条 · 同句分段核对禁止与义务](条文补录14024.lean#L102) · [第 11 条 · 机构身份与应办事项记录](条文补录14022.lean#L496) · [第 12 条 · 机构身份与应办事项记录](条文补录14022.lean#L514) · [13](湘西土家族苗族自治州物业管理若干规定.lean#L31) · [第 14 条 · 逐项要求的履行记录](条文补录14013.lean#L97) · [第 15 条 · 指定主体共同办理的核对](条文补录14020.lean#L112) · [第 16 条 · 机构身份与应办事项记录](条文补录14022.lean#L532) · [第 17 条 · 机构身份与应办事项记录](条文补录14022.lean#L550) · [第 18 条 · 处分对象及认定核对](条文补录14008.lean#L137) · [第 19 条 · 处理依据转引核对](条文补录14008.lean#L155) · [第 20 条 · 机构身份与应办事项记录](条文补录14022.lean#L568) · [21](施行日期.lean#L1) |
| [湘西土家族苗族自治州生物多样性保护条例](原文/湘西土家族苗族自治州生物多样性保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a) | 27 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 6 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [7](湘西土家族苗族自治州生物多样性保护条例.lean#L11) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 9 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 10 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 13 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L335) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 17 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [18](湘西土家族苗族自治州生物多样性保护条例.lean#L52) · [19](湘西土家族苗族自治州生物多样性保护条例.lean#L26) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 24 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [26](湘西土家族苗族自治州生物多样性保护条例.lean#L62) · [第 27 条 · 何时开始施行](条文补录18101.lean#L14) |
| [湘西土家族苗族自治州白云山国家级自然保护区条例](原文/湘西土家族苗族自治州白云山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235) | 23 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 指定主体实际经办的核对](条文补录14020.lean#L129) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L317) · [第 4 条 · 适用语境与履行义务](条文补录14031.lean#L334) · [第 5 条 · 适用语境与履行义务](条文补录14031.lean#L351) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 7 条 · 指定主体实际经办的核对](条文补录14020.lean#L146) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 10 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L80) · [第 12 条 · 机构身份与应办事项记录](条文补录14022.lean#L586) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [14](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L11) · [15](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L27) · [第 16 条 · 适用语境与禁止行为](条文补录14031.lean#L368) · [第 17 条 · 同句分段核对禁止与禁止](条文补录14024.lean#L120) · [18](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L72) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 20 条 · 责令事项及前提核对](条文补录14008.lean#L173) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 22 条 · 处分对象与直接责任核对](条文补录14009.lean#L11) · [第 23 条 · 指定主体实际经办的核对](条文补录14202.lean#L27) |
| [湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例](原文/湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L101) · [第 2 条 · 适用语境与履行义务](条文补录14031.lean#L385) · [第 3 条 · 机构身份与职责记录](条文补录14022.lean#L604) · [4](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L622) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [7](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L27) · [第 8 条 · 机构身份与应办事项记录](条文补录14022.lean#L640) · [第 9 条 · 机构身份与应办事项记录](条文补录14022.lean#L658) · [第 10 条 · 逐项要求的履行记录](条文补录14013.lean#L114) · [第 11 条 · 规划方案核对](条文补录14032.lean#L13) · [第 12 条 · 单项政策用词核对](条文补录14027.lean#L10) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 14 条 · 处理依据转引核对](条文补录14008.lean#L191) · [第 15 条 · 机构身份与应办事项记录](条文补录14022.lean#L676) · [第 16 条 · 指定主体实际经办的核对](条文补录14020.lean#L163) · [第 17 条 · 何时开始施行](条文补录14201.lean#L84) |
| [湘西土家族苗族自治州花垣县矿山生态修复条例](原文/湘西土家族苗族自治州花垣县矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601951d8cc9f65b42) | 12 | [1](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L55) · [2](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L69) · [3](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L11) · [4](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L84) · [5](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L104) · [6](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L123) · [7](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L140) · [8](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L159) · [9](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L182) · [10](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L29) · [11](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L196) · [12](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L210) |
| [湘西土家族苗族自治州边城历史文化名镇保护条例](原文/湘西土家族苗族自治州边城历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L119) · [第 2 条 · 明列经办方与办理记录](条文补录14002.lean#L27) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L402) · [第 4 条 · 并列工作原则逐项记录](条文补录14028.lean#L29) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L694) · [第 6 条 · 主语或事项与履行记录](条文补录14011.lean#L30) · [第 7 条 · 可选行为记录](条文补录14023.lean#L12) · [第 8 条 · 机构身份与应办事项记录](条文补录14022.lean#L712) · [第 9 条 · 机构身份与应办事项记录](条文补录14022.lean#L730) · [10](湘西土家族苗族自治州边城历史文化名镇保护条例.lean#L11) · [第 11 条 · 指定主体实际经办的核对](条文补录14020.lean#L180) · [第 12 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [14](湘西土家族苗族自治州边城历史文化名镇保护条例.lean#L63) · [第 15 条 · 逐项履行和适用性核对](条文补录14021.lean#L28) · [第 16 条 · 两处明示条件及对应事项核对](条文补录14006.lean#L12) · [17](湘西土家族苗族自治州边城历史文化名镇保护条例.lean#L33) · [第 18 条 · 特定区域内外与界线核定](条文补录31601.lean#L8) · [第 19 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 20 条 · 适用语境与履行义务](条文补录14031.lean#L419) · [第 21 条 · 同句分段核对义务与禁止](条文补录14024.lean#L138) · [第 22 条 · 列举禁令的行为命中](条文补录14013.lean#L131) · [第 23 条 · 机构身份与应办事项记录](条文补录14022.lean#L748) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 25 条 · 指定主体实际经办的核对](条文补录14020.lean#L197) · [第 26 条 · 按项核对政策支持](条文补录14015.lean#L29) · [第 27 条 · 机构身份与应办事项记录](条文补录14022.lean#L766) · [第 28 条 · 机构身份与应办事项记录](条文补录14022.lean#L784) · [第 29 条 · 处分对象及认定核对](条文补录14008.lean#L209) · [第 30 条 · 刑事责任分支](条文补录14029.lean#L26) · [第 31 条 · 何时开始施行](条文补录14201.lean#L98) |
| [湘西土家族苗族自治州野外用火管理若干规定](原文/湘西土家族苗族自治州野外用火管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449d3ef041060) | 11 | [1](湘西土家族苗族自治州野外用火管理若干规定.lean#L90) · [2](湘西土家族苗族自治州野外用火管理若干规定.lean#L104) · [3](湘西土家族苗族自治州野外用火管理若干规定.lean#L127) · [4](湘西土家族苗族自治州野外用火管理若干规定.lean#L152) · [5](湘西土家族苗族自治州野外用火管理若干规定.lean#L167) · [6](湘西土家族苗族自治州野外用火管理若干规定.lean#L181) · [7](湘西土家族苗族自治州野外用火管理若干规定.lean#L197) · [8](湘西土家族苗族自治州野外用火管理若干规定.lean#L11) · [9](湘西土家族苗族自治州野外用火管理若干规定.lean#L49) · [10](湘西土家族苗族自治州野外用火管理若干规定.lean#L212) · [11](湘西土家族苗族自治州野外用火管理若干规定.lean#L226) |
