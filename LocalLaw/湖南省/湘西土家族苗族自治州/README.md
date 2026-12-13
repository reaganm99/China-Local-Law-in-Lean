# 湘西土家族苗族自治州地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **408 条**，0 件条数待核。已开始 17 件，含 326 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

### [湘西土家族苗族自治州平安建设条例](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2d1cd4d3e52)

索引公布日 2024-02-22，施行日 2024-03-01。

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

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [湘西世界地质公园保护条例](原文/湘西世界地质公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 并列工作原则逐项记录](条文补录14028.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14022.lean#L10) · [第 5 条 · 机构身份与职责记录](条文补录14022.lean#L28) · [第 6 条 · 适用语境与履行义务](条文补录14031.lean#L11) · [第 7 条 · 义务中的两项关联记录](条文补录14016.lean#L12) · [第 8 条 · 同句分段核对可选行为与禁止](条文补录14024.lean#L12) · [9](湘西世界地质公园保护条例.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14022.lean#L46) · [第 11 条 · 机构身份与应办事项记录](条文补录14022.lean#L64) · [12](湘西世界地质公园保护条例.lean#L32) · [第 13 条 · 机构身份与应办事项记录](条文补录14022.lean#L82) · [第 14 条 · 工作措施与目标分列核对](条文补录14025.lean#L12) · [第 15 条 · 政策表述与事项](条文补录14026.lean#L13) · [第 16 条 · 适用语境与履行义务](条文补录14031.lean#L28) · [第 17 条 · 适用语境与行使权利](条文补录14031.lean#L45) · [第 18 条 · 处理依据转引核对](条文补录14008.lean#L11) · [第 19 条 · 处分对象及认定核对](条文补录14008.lean#L29) · [第 20 条 · 施行日](条文补录14201.lean#L14) |
| [湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例](原文/湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 数量下限](条文补录101.lean#L26) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 32 条 · 过半数](条文补录101.lean#L37) · [第 33 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 34 条 · 期限余量](数值规则.lean#L11) · [第 35 条 · 日数余量](条文补录001.lean#L14) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L25) · [第 38 条 · 日数余量](条文补录001.lean#L29) · [第 39 条 · 编制文件](条文补录1601.lean#L12) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 42 条 · 并列行为核对](条文补录2301.lean#L12) · [第 43 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [44](湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例.lean#L11) · [第 45 条 · 报告报送要求](条文补录2401.lean#L11) · [第 46 条 · 期间授权分支核对](条文补录3701.lean#L54) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 49 条 · 主体许可行为](条文补录901.lean#L12) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 51 条 · 施行日](条文补录001.lean#L42) |
| [湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定](原文/湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8) | 7 | [1](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L11) · [第 2 条 · 指定主体实际经办的核对](条文补录14020.lean#L10) · [第 3 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [6](湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定.lean#L41) · [第 7 条 · 施行日](条文补录14201.lean#L28) |
| [湘西土家族苗族自治州农村村民住房建设若干规定](原文/湘西土家族苗族自治州农村村民住房建设若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14030.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L62) · [第 4 条 · 指定主体实际经办的核对](条文补录14020.lean#L27) · [第 5 条 · 授权范围和办理记录](条文补录14005.lean#L12) · [第 6 条 · 分工和事项分别核对](条文补录14010.lean#L10) · [第 7 条 · 机构身份与应办事项记录](条文补录14022.lean#L100) · [第 8 条 · 同句分段核对义务与义务](条文补录14024.lean#L30) · [9](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L11) · [10](湘西土家族苗族自治州农村村民住房建设若干规定.lean#L32) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 列举禁令的行为命中](条文补录14013.lean#L12) · [第 13 条 · 完整前件与适用依据分支](条文补录14007.lean#L11) · [第 14 条 · 逐项履行和适用性核对](条文补录14021.lean#L12) · [第 15 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L12) · [第 16 条 · 处分对象及认定核对](条文补录14008.lean#L47) · [第 17 条 · 施行日](条文补录14201.lean#L42) |
| [湘西土家族苗族自治州农村集体经济促进和管理条例](原文/湘西土家族苗族自治州农村集体经济促进和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225814401828fd3444e1069) | 36 | [25](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L11) · [26](湘西土家族苗族自治州农村集体经济促进和管理条例.lean#L27) |
| [湘西土家族苗族自治州平安建设条例](原文/湘西土家族苗族自治州平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2d1cd4d3e52) | 13 | [2](湘西土家族苗族自治州平安建设条例.lean#L11) · [3](湘西土家族苗族自治州平安建设条例.lean#L26) |
| [湘西土家族苗族自治州文明行为促进条例](原文/湘西土家族苗族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14030.lean#L26) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L79) · [第 4 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L118) · [第 6 条 · 适用语境与履行义务](条文补录14031.lean#L96) · [第 7 条 · 逐年活动月份核对](条文补录14004.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14031.lean#L113) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 10 条 · 列举禁令的行为命中](条文补录14013.lean#L29) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 13 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 14 条 · 列举禁令的行为命中](条文补录14013.lean#L46) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [16](湘西土家族苗族自治州文明行为促进条例.lean#L11) · [17](湘西土家族苗族自治州文明行为促进条例.lean#L32) · [第 18 条 · 列举禁令的行为命中](条文补录14013.lean#L63) · [第 19 条 · 机构身份与应办事项记录](条文补录14022.lean#L136) · [第 20 条 · 机构身份与应办事项记录](条文补录14022.lean#L154) · [第 21 条 · 指定主体共同办理的核对](条文补录14020.lean#L44) · [第 22 条 · 完整前件与适用依据分支](条文补录14007.lean#L28) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 24 条 · 适用语境与履行义务](条文补录14031.lean#L130) · [第 25 条 · 转引依据与办理记录](条文补录14018.lean#L10) · [第 26 条 · 两项措施逐项核对](条文补录14025.lean#L31) · [第 27 条 · 机构身份与应办事项记录](条文补录14022.lean#L172) · [第 28 条 · 机构身份与应办事项记录](条文补录14022.lean#L190) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 30 条 · 同一义务下的连续要求记录](条文补录14003.lean#L11) · [第 31 条 · 机构身份与应办事项记录](条文补录14022.lean#L208) · [第 32 条 · 机构身份与应办事项记录](条文补录14022.lean#L226) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 34 条 · 适用语境与履行义务](条文补录14031.lean#L147) · [第 35 条 · 机构身份与应办事项记录](条文补录14022.lean#L244) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 37 条 · 适用语境与履行义务](条文补录14031.lean#L164) · [第 38 条 · 处理依据转引核对](条文补录14008.lean#L65) · [第 39 条 · 施行日](条文补录14201.lean#L56) |
| [湘西土家族苗族自治州气象灾害防御条例](原文/湘西土家族苗族自治州气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef) | 35 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14031.lean#L181) · [第 5 条 · 适用语境与履行义务](条文补录14031.lean#L198) · [第 6 条 · 指定主体实际经办的核对](条文补录14020.lean#L61) · [第 7 条 · 适用语境与履行义务](条文补录14031.lean#L215) · [第 8 条 · 适用语境与履行义务](条文补录14031.lean#L232) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 10 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 12 条 · 同句分段核对禁止与禁止](条文补录14024.lean#L48) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [14](湘西土家族苗族自治州气象灾害防御条例.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14022.lean#L262) · [第 16 条 · 适用语境与履行义务](条文补录14031.lean#L249) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 19 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L30) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 21 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L11) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 23 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 25 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 26 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L45) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 29 条 · 指定主体实际经办的核对](条文补录14020.lean#L78) · [第 30 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [32](湘西土家族苗族自治州气象灾害防御条例.lean#L28) · [第 33 条 · 刑事责任分支](条文补录14029.lean#L13) · [第 34 条 · 处理依据转引核对](条文补录14008.lean#L83) |
| [湘西土家族苗族自治州浦市历史文化名镇保护管理条例](原文/湘西土家族苗族自治州浦市历史文化名镇保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L65) · [第 2 条 · 明列经办方与办理记录](条文补录14002.lean#L12) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L266) · [第 4 条 · 适用语境与履行义务](条文补录14031.lean#L283) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L280) · [第 6 条 · 机构身份与职责记录](条文补录14022.lean#L298) · [第 7 条 · 职责清单中适用项目的记录](条文补录14013.lean#L80) · [第 8 条 · 赔偿和致损归属核对](条文补录14008.lean#L101) · [第 9 条 · 机构身份与应办事项记录](条文补录14022.lean#L316) · [第 10 条 · 指定主体实际经办的核对](条文补录14020.lean#L95) · [第 11 条 · 列明手段与对应事项核对](条文补录14017.lean#L11) · [第 12 条 · 机构身份与职责记录](条文补录14022.lean#L334) · [第 13 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 15 条 · 计量要求的包含式上限](条文补录14019.lean#L11) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [17](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L11) · [第 18 条 · 指定事件之前的办理记录](条文补录14014.lean#L10) · [19](湘西土家族苗族自治州浦市历史文化名镇保护管理条例.lean#L45) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 21 条 · 机构身份与应办事项记录](条文补录14022.lean#L352) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 23 条 · 机构身份与应办事项记录](条文补录14022.lean#L370) · [第 24 条 · 机构身份与应办事项记录](条文补录14022.lean#L388) · [第 25 条 · 按项核对政策支持](条文补录14015.lean#L12) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 28 条 · 同句分段核对义务与禁止](条文补录14024.lean#L66) · [第 29 条 · 同句分段核对义务与禁止](条文补录14024.lean#L84) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 31 条 · 履职行为处分核对](条文补录14001.lean#L12) · [第 32 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 33 条 · 处理依据转引核对](条文补录14008.lean#L119) · [第 34 条 · 逐年活动日期核对](条文补录14004.lean#L26) · [第 35 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) |
| [湘西土家族苗族自治州爱国卫生工作若干规定](原文/湘西土家族苗族自治州爱国卫生工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812) | 13 | [第 1 条 · 地域边界与适用事项比对](条文补录14030.lean#L41) · [第 2 条 · 机构身份与应办事项记录](条文补录14022.lean#L406) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 4 条 · 工作措施与目标分列核对](条文补录14025.lean#L50) · [5](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L11) · [第 6 条 · 机构身份与应办事项记录](条文补录14022.lean#L424) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 8 条 · 同一义务下的连续要求记录](条文补录14003.lean#L28) · [第 9 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [11](湘西土家族苗族自治州爱国卫生工作若干规定.lean#L27) · [第 12 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 13 条 · 施行日](条文补录14201.lean#L70) |
| [湘西土家族苗族自治州物业管理若干规定](原文/湘西土家族苗族自治州物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L83) · [第 2 条 · 机构身份与应办事项记录](条文补录14022.lean#L442) · [第 3 条 · 机构身份与应办事项记录](条文补录14022.lean#L460) · [4](湘西土家族苗族自治州物业管理若干规定.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L478) · [第 6 条 · 指定事件之前的办理记录](条文补录14014.lean#L26) · [第 7 条 · 主语或事项与履行记录](条文补录14011.lean#L12) · [第 8 条 · 适用语境与履行义务](条文补录14031.lean#L300) · [第 9 条 · 完整前件与应办分支](条文补录14007.lean#L45) · [第 10 条 · 同句分段核对禁止与义务](条文补录14024.lean#L102) · [第 11 条 · 机构身份与应办事项记录](条文补录14022.lean#L496) · [第 12 条 · 机构身份与应办事项记录](条文补录14022.lean#L514) · [13](湘西土家族苗族自治州物业管理若干规定.lean#L31) · [第 14 条 · 逐项要求的履行记录](条文补录14013.lean#L97) · [第 15 条 · 指定主体共同办理的核对](条文补录14020.lean#L112) · [第 16 条 · 机构身份与应办事项记录](条文补录14022.lean#L532) · [第 17 条 · 机构身份与应办事项记录](条文补录14022.lean#L550) · [第 18 条 · 处分对象及认定核对](条文补录14008.lean#L137) · [第 19 条 · 处理依据转引核对](条文补录14008.lean#L155) · [第 20 条 · 机构身份与应办事项记录](条文补录14022.lean#L568) · [21](施行日期.lean#L1) |
| [湘西土家族苗族自治州生物多样性保护条例](原文/湘西土家族苗族自治州生物多样性保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a) | 27 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 6 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [7](湘西土家族苗族自治州生物多样性保护条例.lean#L11) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 9 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 10 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L335) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 17 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [19](湘西土家族苗族自治州生物多样性保护条例.lean#L26) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 24 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 27 条 · 施行日](条文补录18101.lean#L14) |
| [湘西土家族苗族自治州白云山国家级自然保护区条例](原文/湘西土家族苗族自治州白云山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235) | 23 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 指定主体实际经办的核对](条文补录14020.lean#L129) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L317) · [第 4 条 · 适用语境与履行义务](条文补录14031.lean#L334) · [第 5 条 · 适用语境与履行义务](条文补录14031.lean#L351) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 7 条 · 指定主体实际经办的核对](条文补录14020.lean#L146) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 10 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L80) · [第 12 条 · 机构身份与应办事项记录](条文补录14022.lean#L586) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [14](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L11) · [15](湘西土家族苗族自治州白云山国家级自然保护区条例.lean#L27) · [第 16 条 · 适用语境与禁止行为](条文补录14031.lean#L368) · [第 17 条 · 同句分段核对禁止与禁止](条文补录14024.lean#L120) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 20 条 · 责令事项及前提核对](条文补录14008.lean#L173) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 22 条 · 处分对象与直接责任核对](条文补录14009.lean#L11) · [第 23 条 · 指定主体实际经办的核对](条文补录14202.lean#L27) |
| [湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例](原文/湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L101) · [第 2 条 · 适用语境与履行义务](条文补录14031.lean#L385) · [第 3 条 · 机构身份与职责记录](条文补录14022.lean#L604) · [4](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L622) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [7](湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例.lean#L27) · [第 8 条 · 机构身份与应办事项记录](条文补录14022.lean#L640) · [第 9 条 · 机构身份与应办事项记录](条文补录14022.lean#L658) · [第 10 条 · 逐项要求的履行记录](条文补录14013.lean#L114) · [第 11 条 · 规划方案核对](条文补录14032.lean#L13) · [第 12 条 · 单项政策用词核对](条文补录14027.lean#L10) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 14 条 · 处理依据转引核对](条文补录14008.lean#L191) · [第 15 条 · 机构身份与应办事项记录](条文补录14022.lean#L676) · [第 16 条 · 指定主体实际经办的核对](条文补录14020.lean#L163) · [第 17 条 · 施行日](条文补录14201.lean#L84) |
| [湘西土家族苗族自治州花垣县矿山生态修复条例](原文/湘西土家族苗族自治州花垣县矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601951d8cc9f65b42) | 12 | [3](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L11) · [10](湘西土家族苗族自治州花垣县矿山生态修复条例.lean#L29) |
| [湘西土家族苗族自治州边城历史文化名镇保护条例](原文/湘西土家族苗族自治州边城历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14012.lean#L119) · [第 2 条 · 明列经办方与办理记录](条文补录14002.lean#L27) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L402) · [第 4 条 · 并列工作原则逐项记录](条文补录14028.lean#L29) · [第 5 条 · 机构身份与应办事项记录](条文补录14022.lean#L694) · [第 6 条 · 主语或事项与履行记录](条文补录14011.lean#L30) · [第 7 条 · 可选行为记录](条文补录14023.lean#L12) · [第 8 条 · 机构身份与应办事项记录](条文补录14022.lean#L712) · [第 9 条 · 机构身份与应办事项记录](条文补录14022.lean#L730) · [10](湘西土家族苗族自治州边城历史文化名镇保护条例.lean#L11) · [第 11 条 · 指定主体实际经办的核对](条文补录14020.lean#L180) · [第 12 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 15 条 · 逐项履行和适用性核对](条文补录14021.lean#L28) · [第 16 条 · 两处明示条件及对应事项核对](条文补录14006.lean#L12) · [17](湘西土家族苗族自治州边城历史文化名镇保护条例.lean#L33) · [第 19 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 20 条 · 适用语境与履行义务](条文补录14031.lean#L419) · [第 21 条 · 同句分段核对义务与禁止](条文补录14024.lean#L138) · [第 22 条 · 列举禁令的行为命中](条文补录14013.lean#L131) · [第 23 条 · 机构身份与应办事项记录](条文补录14022.lean#L748) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 25 条 · 指定主体实际经办的核对](条文补录14020.lean#L197) · [第 26 条 · 按项核对政策支持](条文补录14015.lean#L29) · [第 27 条 · 机构身份与应办事项记录](条文补录14022.lean#L766) · [第 28 条 · 机构身份与应办事项记录](条文补录14022.lean#L784) · [第 29 条 · 处分对象及认定核对](条文补录14008.lean#L209) · [第 30 条 · 刑事责任分支](条文补录14029.lean#L26) · [第 31 条 · 施行日](条文补录14201.lean#L98) |
| [湘西土家族苗族自治州野外用火管理若干规定](原文/湘西土家族苗族自治州野外用火管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449d3ef041060) | 11 | [8](湘西土家族苗族自治州野外用火管理若干规定.lean#L11) · [9](湘西土家族苗族自治州野外用火管理若干规定.lean#L49) |
