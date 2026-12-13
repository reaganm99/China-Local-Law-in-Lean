# 厦门市地方性法规

[返回福建省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 926 / 926 个可计条号，其中 904 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [厦门市人民代表大会代表建议、批评和意见办理办法](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350)

索引公布日 2025-08-04，施行日 2025-08-04。

> 第四条　代表提出建议、批评和意见，是代表依法执行代表职务，参加管理国家事务、经济文化事业和社会事务的一项重要工作。
> 认真研究办理代表建议、批评和意见并负责答复，是有关机关、组织的法定职责，是加强同人大代表、人民群众联系的重要方式，是为人民服务、对人民负责、受人民监督的重要体现。

[第 4 条 · 代表及有关机关、组织 · 查看 Lean 形式化](厦门市人民代表大会代表建议、批评和意见办理办法.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表及有关机关、组织。提出代表建议、批评和意见属于依法执行代表职务的工作，有关机关、组织负有认真研究办理和答复的法定职责 -/
inductive RepresentativeActivity where
  | suggestion
  | criticism
  | opinion
  | other

def isRepresentativeWorkUnderArticle (activity : RepresentativeActivity) (byRepresentative : Bool) : Bool :=
  match activity with
  | .suggestion | .criticism | .opinion => byRepresentative
  | .other => false

def handlingDutyApplies (representativeSubmission relevantOrganOrOrganization : Bool) : Bool :=
  representativeSubmission && relevantOrganOrOrganization

def handlingDutyFulfilled (carefullyStudiedAndHandled replied : Bool) : Bool :=
  carefullyStudiedAndHandled && replied

theorem reply_without_study_insufficient : handlingDutyApplies true true = true ∧ handlingDutyFulfilled false true = false := by decide

example : isRepresentativeWorkUnderArticle .criticism true = true ∧ handlingDutyFulfilled true true = true := by decide
example : isRepresentativeWorkUnderArticle .opinion false = false ∧ handlingDutyApplies true false = false ∧ handlingDutyFulfilled true false = false := by decide
```

</details>

> 第八条　代表提出建议、批评和意见以及参加建议、批评和意见办理工作的情况，记入代表履职档案。

[第 8 条 · 代表履职档案 · 查看 Lean 形式化](厦门市人民代表大会代表建议、批评和意见办理办法.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表履职档案。提出建议、批评和意见及参加相关办理工作的情况分别属于履职记录范围 -/
def performanceEntries (submitted participatedInHandling : Bool) : List String :=
  (if submitted then ["提出代表建议、批评或意见"] else []) ++
  (if participatedInHandling then ["参加相关办理工作"] else [])

theorem participation_recorded_without_submission :
    performanceEntries false true = ["参加相关办理工作"] := by decide

example : performanceEntries true true = ["提出代表建议、批评或意见", "参加相关办理工作"] := by decide
example : performanceEntries false false = [] := by decide
```

</details>

> 第二十三条　承办单位对于内容相同的代表建议、批评和意见，经市人大常委会代表工作机构同意，可以合并办理，但应当分别答复每位代表。

[第 23 条 · 相同内容的代表建议、批评和意见 · 查看 Lean 形式化](厦门市人民代表大会代表建议、批评和意见办理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相同内容的代表建议、批评和意见。内容相同且经代表工作机构同意可以合并办理，合并办理时仍逐一答复 -/
def MayConsolidate (sameContent approved : Bool) : Prop :=
  sameContent = true ∧ approved = true

def RequiresIndividualReplies (consolidated : Bool) : Prop :=
  consolidated = true

theorem sameContentMayBeConsolidated (sameContent approved consolidated : Bool)
    (same : sameContent = true) (consent : approved = true) :
    MayConsolidate sameContent approved ∧
      (consolidated = true → RequiresIndividualReplies consolidated) := by
  exact ⟨⟨same, consent⟩, fun merged => merged⟩

example : MayConsolidate true true ∧ RequiresIndividualReplies true := by
  unfold MayConsolidate RequiresIndividualReplies
  decide

example : ¬ MayConsolidate true false := by
  unfold MayConsolidate
  decide
```

</details>

### [厦门市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40)

按索引 2025-06-03 公布版本，2025-06-03 施行。

> 第十五条　对于上位法已经明确规定的内容，法规草案中一般不作重复性规定。

[第 15 条 · 本市法规草案 · 查看 Lean 形式化](厦门市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市法规草案。上位法已有明确规定的内容，一般避免在法规草案中重复规定 -/
inductive DraftingDefault where
  | generallyAvoidRepetition
  | noDefaultUnderThisArticle
  deriving DecidableEq

def draftingDefault (superiorLawAlreadyExpresslyProvides : Bool) : DraftingDefault :=
  if superiorLawAlreadyExpresslyProvides then .generallyAvoidRepetition
  else .noDefaultUnderThisArticle

theorem clear_superior_rule_defaults_to_omission :
    draftingDefault true = .generallyAvoidRepetition := by decide

example : draftingDefault false = .noDefaultUnderThisArticle := by decide
example : draftingDefault false ≠ .generallyAvoidRepetition := by decide
```

</details>

> 第四十二条　列入常务委员会会议议程的法规案，应当将法规草案在报纸或者网络上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](厦门市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [厦门市企业工资支付条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f)

国家库快照版本 4028abcc61277793016128037d53452f。

> 第十条　实行非全日制工作的劳动者，小时工资由用人单位与劳动者协商确定，但不得低于本市当年度非全日制用工小时最低工资标准。

[第 10 条 · 非全日制小时工资 · 查看 Lean 形式化](厦门市企业工资支付条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非全日制小时工资。协商确定的小时工资不得低于当年度本市非全日制用工小时最低工资标准 -/
def PartTimeHourlyWageMeetsArticle (agreed : Bool) (wage hourlyFloor : Nat) : Prop :=
  agreed = true ∧ hourlyFloor ≤ wage

theorem agreedWageBelowFloorFails (agreed : Bool) (wage hourlyFloor : Nat)
    (belowFloor : wage < hourlyFloor) :
    ¬ PartTimeHourlyWageMeetsArticle agreed wage hourlyFloor := by
  intro compliant
  exact Nat.not_lt_of_ge compliant.2 belowFloor

example : PartTimeHourlyWageMeetsArticle true 25 25 := by
  unfold PartTimeHourlyWageMeetsArticle
  decide

example : ¬ PartTimeHourlyWageMeetsArticle true 24 25 := by
  unfold PartTimeHourlyWageMeetsArticle
  decide
```

</details>

> 第二十七条　用人单位可以从劳动者的工资中扣除下列费用：
> （一）用人单位与劳动者协商一致并形成书面协议或者劳动合同中约定可以从工资中扣除的费用；
> （二）劳动者造成用人单位经济损失的赔偿费用，但每月扣除的部分不得超过劳动者当月工资的百分之二十，且扣除后的余额不得低于本市当年度最低工资标准。

[第 27 条 · 第二项经济损失赔偿扣款 · 查看 Lean 形式化](厦门市企业工资支付条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项经济损失赔偿扣款。劳动者造成用人单位经济损失的赔偿费用可从工资扣除，月扣款不超过当月工资的百分之二十，扣后余额不低于当年度本市最低工资标准 -/
def LossDeductionMeetsLimits
    (workerCausedEmployerLoss : Bool) (wage deduction wageFloor : Nat) : Prop :=
  workerCausedEmployerLoss = true ∧ 5 * deduction ≤ wage ∧
    deduction + wageFloor ≤ wage

theorem deductionFailsIfBalanceBelowFloor (workerCausedEmployerLoss : Bool)
    (wage deduction wageFloor : Nat) (insufficient : wage < deduction + wageFloor) :
    ¬ LossDeductionMeetsLimits workerCausedEmployerLoss wage deduction wageFloor := by
  intro compliant
  exact Nat.not_lt_of_ge compliant.2.2 insufficient

example : LossDeductionMeetsLimits true 3000 600 2400 := by
  unfold LossDeductionMeetsLimits
  decide

example : ¬ LossDeductionMeetsLimits true 3000 600 2401 := by
  unfold LossDeductionMeetsLimits
  decide

example : ¬ LossDeductionMeetsLimits true 3000 601 2399 := by
  unfold LossDeductionMeetsLimits
  decide
```

</details>

> 第三十六条　建筑企业因被拖欠工程款导致拖欠劳动者工资的，所追回的被拖欠工程款，除法律另有规定外应当优先用于支付拖欠的劳动者工资。

[第 36 条 · 建筑企业追回的拖欠工程款 · 查看 Lean 形式化](厦门市企业工资支付条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑企业追回的拖欠工程款。工程款拖欠导致建筑企业欠薪时，追回的工程款应优先偿还欠薪，法律另有规定的除外 -/
def RequiresPriorityWagePayment
    (constructionEnterprise causallyLinkedArrears recovered legalException : Bool) : Prop :=
  constructionEnterprise = true ∧ causallyLinkedArrears = true ∧
    recovered = true ∧ legalException = false

theorem statutoryExceptionDisplacesWagePriority
    (constructionEnterprise causallyLinkedArrears recovered legalException : Bool)
    (exceptionApplies : legalException = true) :
    ¬ RequiresPriorityWagePayment constructionEnterprise causallyLinkedArrears
      recovered legalException := by
  intro obligation
  have noException := obligation.2.2.2
  rw [exceptionApplies] at noException
  cases noException

example : RequiresPriorityWagePayment true true true false := by
  unfold RequiresPriorityWagePayment
  decide

example : ¬ RequiresPriorityWagePayment true true true true := by
  unfold RequiresPriorityWagePayment
  decide
```

</details>

### [厦门市农村集体财务审计条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80)

索引公布日 2024-04-01，施行日 2024-04-01。

> 第三条　市、区农业行政主管部门负责本行政区域内的农村集体财务审计工作，其设立的农村集体财务审计机构（以下简称农村审计机构）承担具体审计事项。
> 农村集体财务审计工作接受市、区审计机关的业务指导、监督。

[第 3 条 · 具体审计事项的承办机构 · 查看 Lean 形式化](厦门市农村集体财务审计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体审计事项的承办机构。市、区农业行政主管部门设立的农村集体财务审计机构承担具体审计事项 -/
def handlesSpecificAudit (actor : String) : Bool := ["市农村集体财务审计机构", "区农村集体财务审计机构"].contains actor

theorem guidanceAgencyIsNotSpecificAuditHandler : handlesSpecificAudit "区审计机关" = false := by decide

example : handlesSpecificAudit "区农村集体财务审计机构" = true := by decide
example : handlesSpecificAudit "市审计机关" = false := by decide
```

</details>

> 第二十三条　被审计单位有本条例第二十条、第二十一条、第二十二条所列行为的，村民会议、村民代表会议可依法对其直接负责的主管人员和其他直接责任人员撤销、罢免其职务。

[第 23 条 · 村民会议、村民代表会议的撤销罢免条件 · 查看 Lean 形式化](厦门市农村集体财务审计条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民会议、村民代表会议的撤销罢免条件。被审计单位有第二十条至第二十二条所列行为时，有关会议可依法撤销或罢免直接责任人员职务 -/
def mayRemoveResponsibleOfficer (listedConduct directResponsibility properMeeting lawfulProcedure : Bool) : Bool := listedConduct && directResponsibility && properMeeting && lawfulProcedure

theorem removalRequiresDirectResponsibility (conduct meeting procedure : Bool) : mayRemoveResponsibleOfficer conduct false meeting procedure = false := by cases conduct <;> cases meeting <;> cases procedure <;> decide

example : mayRemoveResponsibleOfficer true true true true = true := by decide
example : mayRemoveResponsibleOfficer true false true true = false := by decide
```

</details>

### [厦门市华侨捐赠兴办公益事业管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490)

国家库快照版本 4028abcc6127779301612802eeba4490。

> 第十二条　华侨捐赠兴建公益事业工程项目（以下称侨捐工程）免征城市基础设施配套费和土地使用费。

[第 12 条 · 侨捐工程费用免征 · 查看 Lean 形式化](厦门市华侨捐赠兴办公益事业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 侨捐工程费用免征。华侨捐赠兴建公益事业工程免征城市基础设施配套费和土地使用费 -/
inductive ProjectFee where
  | infrastructure
  | landUse
  | other
  deriving DecidableEq

def donationProjectExemption (overseasChineseDonation publicWorksConstruction : Bool)
    (fee : ProjectFee) : Bool :=
  overseasChineseDonation && publicWorksConstruction && decide (fee ≠ .other)

theorem eligibleProjectExemptFromLandUseFee :
    donationProjectExemption true true .landUse = true := rfl

example : donationProjectExemption true true .infrastructure = true := rfl
example : donationProjectExemption true false .landUse = false := rfl
example : donationProjectExemption true true .other = false := rfl
```

</details>

### [厦门市城乡规划条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07)

索引公布日 2013-04-03。

> 第一条　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，保护历史文化和生态资源，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《福建省实施\<中华人民共和国城乡规划法\>办法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的保护与空间布局 · 查看 Lean 形式化](厦门市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的保护与空间布局。目的包括协调城乡空间布局和保护历史文化及生态资源 -/
def isArticleOneAim (goal : String) : Bool := ["协调城乡空间布局", "改善人居环境", "保护历史文化和生态资源", "促进城乡经济社会全面协调可持续发展", "加强城乡规划管理"].contains goal

theorem planningIncludesLivingEnvironment : isArticleOneAim "改善人居环境" = true := by decide

example : isArticleOneAim "保护历史文化和生态资源" = true := by decide
example : isArticleOneAim "增加税收" = false := by decide
```

</details>

> 第七条　市城乡规划主管部门应当建立规划信息公开平台，及时公布依法批准的城乡规划及相关城乡规划信息，但依法不得公开的内容除外。

[第 7 条 · 平台信息公开 · 查看 Lean 形式化](厦门市城乡规划条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平台信息公开。依法批准且依法可公开的城乡规划应及时公布 -/
def mustPublishApprovedPlan (approved confidential : Bool) : Bool := approved && !confidential

theorem publicationExceptionControls (approved : Bool) : mustPublishApprovedPlan approved true = false := by cases approved <;> decide

example : mustPublishApprovedPlan true false = true := by decide
example : mustPublishApprovedPlan true true = false := by decide
```

</details>

> 第二十七条　国家、省、市确定的重大建设项目，确需在城乡规划确定的建设用地范围以外选址的，建设单位应当委托相应资质的城乡规划编制单位出具选址可行性论证报告，经市城乡规划主管部门组织论证，报市人民政府批准后，由市城乡规划主管部门核发项目选址意见书。

[第 27 条 · 规划建设用地范围外的重大建设项目选址程序 · 查看 Lean 形式化](厦门市城乡规划条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划建设用地范围外的重大建设项目选址程序。相应资质单位的论证报告、市规划主管部门组织论证及市政府批准均属于核发前置程序 -/
def siteSelectionPrerequisites (qualifiedReport planningReview cityApproval : Bool) : Bool := qualifiedReport && planningReview && cityApproval

theorem siteOpinionRequiresCityApproval (report review : Bool) : siteSelectionPrerequisites report review false = false := by cases report <;> cases review <;> decide

example : siteSelectionPrerequisites true true true = true := by decide
example : siteSelectionPrerequisites true true false = false := by decide
```

</details>

> 第三十八条　建设单位或者个人在建设工程开工前，应当在施工现场设立建设工程规划许可公告牌，对外公示建设工程规划许可证及建设工程设计方案总平面图，并在建设工程竣工验收前，保持公告牌及其内容的完整。

[第 38 条 · 竣工验收前的施工现场公示 · 查看 Lean 形式化](厦门市城乡规划条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收前的施工现场公示。公告牌完整且含规划许可证与设计方案总平面图 -/
def completeSiteNotice (boardIntact permitShown layoutShown : Bool) : Bool := boardIntact && permitShown && layoutShown

theorem siteNoticeRequiresLayout (board permit : Bool) : completeSiteNotice board permit false = false := by cases board <;> cases permit <;> decide

example : completeSiteNotice true true true = true := by decide
example : completeSiteNotice true true false = false := by decide
```

</details>

> 第六十四条　本条例自2013年7月1日起施行。2003年5月29日厦门市第十二届人民代表大会常务委员会第四次会议通过，2003年8月1日福建省第十届人民代表大会常务委员会第四次会议批准，根据2005年4月15日厦门市第十二届人民代表大会常务委员会第十八次会议通过的《厦门市人民代表大会常务委员会关于修改\<厦门市城市规划条例\>和\<厦门市砂、石、土资源管理规定\>的决定》修正，2005年6月2日福建省第十届人民代表大会常务委员会第十七次会议批准的《厦门市城市规划条例》同时废止。

[第 64 条 · 何时开始施行 · 查看 Lean 形式化](厦门市城乡规划条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。2013年7月1日起施行，日期输入为有效公历日期的年月日编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterPlanningCommencement (yyyymmdd : Nat) : Bool := decide (20130701 ≤ yyyymmdd)

theorem planningCommencementBoundary : onOrAfterPlanningCommencement 20130701 = true ∧ onOrAfterPlanningCommencement 20130630 = false := by decide

example : onOrAfterPlanningCommencement 20130701 = true := by decide
example : onOrAfterPlanningCommencement 20130630 = false := by decide
```

</details>

### [厦门市市政工程设施管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc)

索引公布日 2019-10-02，施行日 2019-10-02。

> 第十六条　市政行政主管部门对其管理的市政工程设施，按照市政工程设施的等级、数量及养护、维修的定额，逐年核定养护、维修经费，由财政部门按有关规定核拨，并由市政行政主管部门统一安排养护、维修资金。

[第 16 条 · 市政行政主管部门管理的市政工程设施 · 查看 Lean 形式化](厦门市市政工程设施管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政行政主管部门管理的市政工程设施。市政行政主管部门据设施等级、数量及养护维修定额逐年核定经费，财政部门依规核拨，市政行政主管部门统一安排资金 -/
structure FundingProcess where
  assessedAnnuallyByMunicipalAuthority : Bool
  considersFacilityGrade : Bool
  considersFacilityQuantity : Bool
  considersMaintenanceQuota : Bool
  considersRepairQuota : Bool
  allocatedByFinanceDepartmentUnderRules : Bool
  centrallyArrangedByMunicipalAuthority : Bool

def fundingRequirementsMet (managedByMunicipalAuthority : Bool) (process : FundingProcess) : Bool :=
  !managedByMunicipalAuthority ||
    (process.assessedAnnuallyByMunicipalAuthority && process.considersFacilityGrade &&
      process.considersFacilityQuantity && process.considersMaintenanceQuota &&
      process.considersRepairQuota && process.allocatedByFinanceDepartmentUnderRules &&
      process.centrallyArrangedByMunicipalAuthority)

theorem missing_repair_quota_leaves_basis_incomplete :
    fundingRequirementsMet true ⟨true, true, true, true, false, true, true⟩ = false := by decide

example : fundingRequirementsMet true ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : fundingRequirementsMet true ⟨true, true, true, true, true, false, true⟩ = false := by decide
```

</details>

> 第二十六条　需临时占用城市道路作公共停车场(点)、集贸市场的，必须经市市政行政主管部门、市公安交通管理部门审核同意后，报市人民政府批准。
> 经批准占用城市道路作公共停车场（点）、集贸市场的，由占用单位向市市政行政主管部门交纳城市道路占用费。

[第 26 条 · 临时占用城市道路作公共停车场或集贸市场的审批 · 查看 Lean 形式化](厦门市市政工程设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时占用城市道路作公共停车场或集贸市场的审批。市政行政主管部门与公安交通管理部门均审核同意后，报市政府批准。 -/
def temporaryRoadOccupationApproved (municipalReview trafficReview cityApproval : Bool) : Bool :=
  municipalReview && trafficReview && cityApproval

theorem roadOccupationNeedsBothReviews (municipalReview trafficReview cityApproval : Bool)
    (approved : temporaryRoadOccupationApproved municipalReview trafficReview cityApproval = true) :
    municipalReview = true ∧ trafficReview = true := by
  cases municipalReview <;> cases trafficReview <;> cases cityApproval <;> simp_all [temporaryRoadOccupationApproved]

example : temporaryRoadOccupationApproved true true true = true := by decide
example : temporaryRoadOccupationApproved true false true = false := by decide
```

</details>

> 第二十八条　城市道路内的地下管线突发事故，管线管理单位可以先行破路抢修，并同时通知市政行政主管部门和公安交通管理部门。在破路后二十四小时内按照规定补办城市道路挖掘审批手续。

[第 28 条 · 城市道路内地下管线突发事故的破路抢修程序 · 查看 Lean 形式化](厦门市市政工程设施管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路内地下管线突发事故的破路抢修程序。管线管理单位须同时通知两个主管部门，并在破路后24小时内补办挖掘审批手续。 -/
def emergencyRoadRepairProcedure (municipalNotified trafficNotified : Bool)
    (filingElapsedHours : Nat) : Prop :=
  municipalNotified = true ∧ trafficNotified = true ∧ filingElapsedHours ≤ 24

theorem emergencyRoadRepairLateFiling (municipalNotified trafficNotified : Bool)
    (filingElapsedHours : Nat) (late : 24 < filingElapsedHours) :
    ¬ emergencyRoadRepairProcedure municipalNotified trafficNotified filingElapsedHours := by
  intro compliance
  exact Nat.not_lt_of_ge compliance.2.2 late

example : emergencyRoadRepairProcedure true true 24 := by unfold emergencyRoadRepairProcedure; decide
example : ¬ emergencyRoadRepairProcedure true true 25 := by unfold emergencyRoadRepairProcedure; decide
example : ¬ emergencyRoadRepairProcedure true false 12 := by unfold emergencyRoadRepairProcedure; decide
```

</details>

### [厦门市归侨侨眷权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5)

国家库快照版本 4028abcc612777930161286803f126b5。

> 第三条　各级归国华侨联合会是归侨、侨眷依法成立的人民团体，对本条例的实施实行民主监督。
> 各级归国华侨联合会和归侨、侨眷依法成立的其它社会团体，其合法拥有的财产，任何单位和个人不得侵犯；其所从事的正当活动，地方各级国家机关应予以支持。

[第 3 条 · 归国华侨联合会的民主监督 · 查看 Lean 形式化](厦门市归侨侨眷权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 归国华侨联合会的民主监督。各级归国华侨联合会对条例实施实行民主监督 -/
def conductsDemocraticOversight (legallyEstablishedFederation overseesImplementation : Bool) : Bool := legallyEstablishedFederation && overseesImplementation

theorem oversightConcernsImplementation (federation : Bool) : conductsDemocraticOversight federation false = false := by cases federation <;> decide

example : conductsDemocraticOversight true true = true := by decide
example : conductsDemocraticOversight false true = false := by decide
```

</details>

> 第十一条　离、退休的归侨、侨眷出国（境）定居后，原租住的单位自管房或者直管公房，可以由其直系亲属继续租用或者按照有关规定购买。

[第 11 条 · 出国境定居后由直系亲属续租公房 · 查看 Lean 形式化](厦门市归侨侨眷权益保障条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出国境定居后由直系亲属续租公房。归侨或侨眷离退休人员出国境定居后，直系亲属可以继续租用原单位自管房或直管公房 -/
def mayContinuePublicHousingLease (retiredReturneeOrRelative settledAbroad coveredOriginalLease directKin : Bool) : Bool := retiredReturneeOrRelative && settledAbroad && coveredOriginalLease && directKin

theorem continuingLeaseRequiresDirectKin (retired abroad lease : Bool) : mayContinuePublicHousingLease retired abroad lease false = false := by cases retired <;> cases abroad <;> cases lease <;> decide

example : mayContinuePublicHousingLease true true true true = true := by decide
example : mayContinuePublicHousingLease true true true false = false := by decide
```

</details>

> 第十三条　对回国定居并参加工作的行政、事业、企业单位的归侨离、退休人员，按照有关规定增发生活补助。

[第 13 条 · 离退休归侨生活补助 · 查看 Lean 形式化](厦门市归侨侨眷权益保障条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离退休归侨生活补助。回国定居并在行政、事业或企业单位参加工作的归侨离退休人员，按有关规定增发生活补助 -/
def qualifiesForAdditionalAllowance (settledInChina employedThere retiredReturnee meetsApplicableRules : Bool) (employerType : String) : Bool := settledInChina && employedThere && retiredReturnee && meetsApplicableRules && ["行政", "事业", "企业"].contains employerType

theorem publicInstitutionIsCovered : qualifiesForAdditionalAllowance true true true true "事业" = true := by decide

example : qualifiesForAdditionalAllowance true true true true "企业" = true := by decide
example : qualifiesForAdditionalAllowance true true false true "企业" = false := by decide
```

</details>

> 第二十三条　归侨、侨眷的侨汇收入受法律保护。任何单位和个人不得非法冻结、没收侨汇和查阅侨汇凭证，不得侵占、冒领、克扣和摊派。经办侨汇的银行应及时解付侨汇，并为归侨、侨眷兴办企业使用的侨汇投资出具来源证明。

[第 23 条 · 银行出具侨汇投资来源证明 · 查看 Lean 形式化](厦门市归侨侨眷权益保障条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 银行出具侨汇投资来源证明。经办银行应为归侨、侨眷兴办企业使用的侨汇投资出具来源证明 -/
def mustIssueRemittanceSourceProof (handlingBank protectedInvestor usedToEstablishEnterprise : Bool) : Bool := handlingBank && protectedInvestor && usedToEstablishEnterprise

theorem sourceProofRequiresEnterpriseUse (bank investor : Bool) : mustIssueRemittanceSourceProof bank investor false = false := by cases bank <;> cases investor <;> decide

example : mustIssueRemittanceSourceProof true true true = true := by decide
example : mustIssueRemittanceSourceProof true true false = false := by decide
```

</details>

> 第二十九条　本条例自公布之日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](厦门市归侨侨眷权益保障条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。档案无具体公布日期，使用已知公布日的连续日序作为施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterAnnouncement (publicationDay day : Nat) : Bool := decide (publicationDay ≤ day)

theorem announcementCommencementBoundary (previousDay : Nat) : onOrAfterAnnouncement (previousDay + 1) (previousDay + 1) = true ∧ onOrAfterAnnouncement (previousDay + 1) previousDay = false := by simp [onOrAfterAnnouncement]

example : onOrAfterAnnouncement 1 1 = true := by decide
example : onOrAfterAnnouncement 1 0 = false := by decide
```

</details>

### [厦门市教育督导条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465)

国家库快照版本 4028abcc61277793016127f44e313465。

> 第四条　教育督导范围是中等及中等以下教育。

[第 4 条 · 教育督导层级 · 查看 Lean 形式化](厦门市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育督导层级。督导范围包括中等教育及以下教育 -/
inductive EducationLevel where
  | belowSecondary
  | secondary
  | aboveSecondary

def educationInspectionCovers : EducationLevel → Bool
  | .belowSecondary | .secondary => true
  | .aboveSecondary => false

theorem secondaryEducationIsCovered : educationInspectionCovers .secondary = true := rfl

example : educationInspectionCovers .belowSecondary = true := rfl
example : educationInspectionCovers .aboveSecondary = false := rfl
```

</details>

> 第十一条　教育督导分综合督导、专项督导和随机督导。
> 综合督导是指教育督导机构对被督导单位的教育工作情况进行全面督导、评估。
> 专项督导是指教育督导机构对被督导单位的教育工作进行的单项或者多项督导检查。
> 随机督导是指教育督导机构不定期到一个地区、一个部门或者一所学校进行的随机检查和调查研究活动。

[第 11 条 · 教育督导分类 · 查看 Lean 形式化](厦门市教育督导条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育督导分类。督导机构实施全面督导评估、单项或多项督导检查，以及对地区、部门或学校不定期进行的随机检查和调查研究 -/
inductive RandomInspectionTarget where
  | region
  | department
  | school
  | other
  deriving DecidableEq

inductive EducationInspection where
  | comprehensive (allWork supervision evaluation : Bool)
  | special (items : Nat) (supervision check : Bool)
  | random (target : RandomInspectionTarget) (unscheduled randomCheck research : Bool)

def qualifiesAsEducationInspection (agency : Bool) (activity : EducationInspection) : Bool :=
  agency && (match activity with
    | .comprehensive allWork supervision evaluation => allWork && supervision && evaluation
    | .special items supervision check => decide (0 < items) && supervision && check
    | .random target unscheduled randomCheck research =>
        decide (target ≠ .other) && unscheduled && randomCheck && research)

theorem randomSchoolInspectionQualifies :
    qualifiesAsEducationInspection true (.random .school true true true) = true := rfl

example : qualifiesAsEducationInspection true (.special 2 true true) = true := rfl
example : qualifiesAsEducationInspection true (.special 0 true true) = false := rfl
example : qualifiesAsEducationInspection true (.comprehensive true true true) = true := rfl
example : qualifiesAsEducationInspection true (.random .region false true true) = false := rfl
```

</details>

> 第十五条　督学应当持督学证执行公务，在督导活动中应当做到客观公正，廉洁自律，并为被督导单位提供指导、服务和帮助。

[第 15 条 · 督学履职要求 · 查看 Lean 形式化](厦门市教育督导条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 督学履职要求。履职须持督学证，督导活动中应客观公正、廉洁自律，并提供指导、服务和帮助 -/
def inspectorDuties (certificate objective impartial clean disciplined guidance service help : Bool) :
    Bool :=
  certificate && objective && impartial && clean && disciplined && guidance && service && help

theorem certificateIsRequired (objective impartial clean disciplined guidance service help : Bool) :
    inspectorDuties false objective impartial clean disciplined guidance service help = false := rfl

example : inspectorDuties true true true true true true true true = true := rfl
example : inspectorDuties true true true true true true false true = false := rfl
```

</details>

### [厦门市最低生活保障办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc)

国家库快照版本 4028abcc612777930161285da3df1cdc。

> 第二条　具有本市户籍的城乡居民，凡共同生活的家庭成员人均收入低于本市最低生活保障标准、且符合本市最低生活保障家庭财产状况规定的，除本办法另有规定外，均有从户籍所在地人民政府获得基本生活物质帮助的权利。
> 前款所称的家庭成员包括户籍迁出本市的在校学生。

[第 2 条 · 基本生活物质帮助的一般条件 · 查看 Lean 形式化](厦门市最低生活保障办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本生活物质帮助的一般条件。具有本市户籍且共同生活家庭人均收入严格低于标准、符合家庭财产规定，并无另行规定 -/
def eligibleForBasicAssistance (localHukou meetsAssetRules specialRule : Bool) (income threshold : Nat) : Bool := localHukou && meetsAssetRules && !specialRule && decide (income < threshold)

theorem thresholdEqualityFails (threshold : Nat) : eligibleForBasicAssistance true true false threshold threshold = false := by simp [eligibleForBasicAssistance]

example : eligibleForBasicAssistance true true false 9 10 = true := by decide
example : eligibleForBasicAssistance true true false 10 10 = false := by decide
```

</details>

> 第三条　最低生活保障制度遵循保障城乡居民基本生活的原则，保障水平与经济、社会发展水平相适应的原则，坚持公开、公平、公正的原则，坚持国家保障与社会帮扶相结合、鼓励劳动自救的方针。

[第 3 条 · 公开公平公正原则 · 查看 Lean 形式化](厦门市最低生活保障办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开公平公正原则。实施最低生活保障制度须遵守公开、公平、公正原则 -/
def observesProceduralPrinciples (openProcess fairProcess impartial : Bool) : Bool := openProcess && fairProcess && impartial

theorem impartialityIsRequired (openProcess fairProcess : Bool) : observesProceduralPrinciples openProcess fairProcess false = false := by cases openProcess <;> cases fairProcess <;> decide

example : observesProceduralPrinciples true true true = true := by decide
example : observesProceduralPrinciples true true false = false := by decide
```

</details>

> 第十条　以下项目不计入家庭成员收入：
> (一)人民政府给予优抚对象享受的抚恤金、补助金，给予老年人、残疾人以及其他特定对象的定期、专项补助和慰问款物；
> (二)人民政府及其部门和有关单位对工作、学习优秀者颁发的非报酬性奖金，人民政府及其部门给予对国家、社会作出特殊贡献人员的奖励金和特殊津贴；
> (三)职工由单位统一扣缴的社会基本保险费、住房公积金，城乡居民自行缴交的职工基本养老保险费、基本医疗保险费以及居民养老保险费、医疗保险费，城乡居民基础养老金；
> (四)因劳动合同解除、终止，职工依照规定所获得的经济补偿金、生活补助费或者一次性安置费中，用于社会保险的部分；
> (五)因公(工)负伤、一般人身伤害赔偿中除生活费以外的部分，职工丧葬费以及死亡抚恤金、困难补助金；
> (六)因土地被征收而获得的补偿金中用于社会保险和购置安居性质的自住房屋等实际支出的部分；
> (七)残疾人劳动收入的百分之三十；
> (八)参加居民委员会、村民委员会组织的公益性活动所得；
> (九)军队转业、复员、退伍军人领取的一次性安置费；
> (十)老年人按照政策规定所享受的高龄补贴；
> (十一)因病生活困难而得到人民政府补助和社会捐赠中用于治病支出的部分；因就学困难得到人民政府补助和社会捐赠中用于学业开支的部分；因灾生活困难而得到人民政府补助和社会捐赠中用于住房修复开支的部分；
> (十二)其他法律、法规或者市人民政府规定不计入家庭成员收入的。

[第 10 条 · 第七项残疾人劳动收入 · 查看 Lean 形式化](厦门市最低生活保障办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项残疾人劳动收入。以原货币单位的百分之一为计量单位，计算残疾人劳动收入中不计入家庭收入的百分之三十及其余部分 -/
def disabilityIncomeSplit (earned : Nat) : Nat × Nat := (earned * 30, earned * 70)

theorem incomeSplitPreservesTotal (earned : Nat) :
    (disabilityIncomeSplit earned).1 + (disabilityIncomeSplit earned).2 = earned * 100 := by
  simpa [disabilityIncomeSplit] using (Nat.mul_add earned 30 70).symm

example : (disabilityIncomeSplit 10).1 = 300 := by decide
example : (disabilityIncomeSplit 10).1 ≠ 700 := by decide
```

</details>

> 第二十八条　在最低生活保障管理、服务工作过程中，有下列行为之一的，由上级机关或者所在单位给予批评教育，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
> (一)出具不实证明的；
> (二)对符合条件的申请人，拒不签署同意享受最低生活保障待遇意见或者不予批准的；对不符合条件的申请人，故意签署同意享受最低生活保障待遇意见的或者予以批准的；
> (三)对应当停发最低生活保障补助金而未予停发的；
> (四)擅自改变最低生活保障补助金数额的；
> (五)玩忽职守，徇私舞弊或者贪污、挪用、扣压、拖欠最低生活保障资金、最低生活保障补助金的。

[第 28 条 · 违规发放管理中上级机关或所在单位的批评教育 · 查看 Lean 形式化](厦门市最低生活保障办法.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规发放管理中上级机关或所在单位的批评教育。出具不实证明、应停发未停发、擅自改变补助金额三种行为各自触发批评教育 -/
def needsManagementCriticism (falseProof missedStop unauthorizedChange : Bool) : Bool := falseProof || missedStop || unauthorizedChange

theorem unauthorizedChangeTriggersCriticism : needsManagementCriticism false false true = true := by decide

example : needsManagementCriticism false true false = true := by decide
example : needsManagementCriticism false false false = false := by decide
```

</details>

### [厦门市海上交通安全条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6)

索引公布日 2017-11-30，施行日 2018-03-01。

> 第十九条　禁止无船名船号、无船舶证书、无船籍港的船舶以及根据国家规定应当强制报废的船舶在海上航行、作业。

[第 19 条 · 船舶在海上航行、作业的禁止情形 · 查看 Lean 形式化](厦门市海上交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶在海上航行、作业的禁止情形。船舶缺少船名船号、证书或船籍港，或者依法应强制报废的，禁止在海上航行、作业。 -/
def navigationOrOperationProhibited (hasNameAndNumber hasCertificate hasRegistryPort
    mandatoryScrapping : Bool) : Bool :=
  !hasNameAndNumber || !hasCertificate || !hasRegistryPort || mandatoryScrapping

theorem mandatoryScrappingProhibitsNavigation (hasNameAndNumber hasCertificate hasRegistryPort : Bool) :
    navigationOrOperationProhibited hasNameAndNumber hasCertificate hasRegistryPort true = true := by
  simp [navigationOrOperationProhibited]

example : navigationOrOperationProhibited true false true false = true := by decide
example : navigationOrOperationProhibited true true true false = false := by decide
```

</details>

> 第五十九条　渔政渔港监督管理机构在以渔业为主的渔港水域内，行使本条例规定的主管部门的职权，负责交通安全的监督管理，并负责沿海水域渔业船舶之间的交通事故的调查处理。

[第 59 条 · 渔政渔港管理职责 · 查看 Lean 形式化](厦门市海上交通安全条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔政渔港管理职责。在以渔业为主的渔港水域行使主管部门职权并监督交通安全；调查处理沿海水域渔业船舶相互间的交通事故。 -/
def fisheryHarborTrafficAuthority (withinFishingHarborWaters primarilyForFishing : Bool) : Bool :=
  withinFishingHarborWaters && primarilyForFishing
def fisheryAccidentInvestigationDuty (coastalWaters trafficAccident allInvolvedShipsFishing : Bool) : Bool :=
  coastalWaters && trafficAccident && allInvolvedShipsFishing
theorem fisheryTrafficAccidentJurisdictionIff (coastalWaters trafficAccident allInvolvedShipsFishing : Bool) :
    fisheryAccidentInvestigationDuty coastalWaters trafficAccident allInvolvedShipsFishing = true ↔
    coastalWaters = true ∧ trafficAccident = true ∧ allInvolvedShipsFishing = true := by
  simp [fisheryAccidentInvestigationDuty, Bool.and_eq_true, and_assoc]
example : fisheryAccidentInvestigationDuty true true true = true := by decide
example : fisheryAccidentInvestigationDuty true true false = false := by decide
example : fisheryHarborTrafficAuthority true false = false := by decide
```

</details>

> 第六十条　本条例所称休闲旅游船舶，是指核定载运十二人以下的从事海上旅游、观光、娱乐、运动等休闲活动的船舶，包括游艇、快艇、帆船、摩托艇等，但是不包括休闲渔业船舶。

[第 60 条 · 休闲旅游船舶的法定定义 · 查看 Lean 形式化](厦门市海上交通安全条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 休闲旅游船舶的法定定义。从事海上休闲活动且核定载运不超过十二人的船舶归入该定义，休闲渔业船舶除外。 -/
def leisureTourismVessel (capacity : Nat) (marineLeisure recreationalFishing : Bool) : Prop :=
  capacity ≤ 12 ∧ marineLeisure = true ∧ recreationalFishing = false

theorem recreationalFishingVesselsExcluded (capacity : Nat) (marineLeisure : Bool) :
    ¬ leisureTourismVessel capacity marineLeisure true := by
  intro classification
  cases classification.2.2

example : leisureTourismVessel 12 true false := by unfold leisureTourismVessel; decide
example : ¬ leisureTourismVessel 13 true false := by unfold leisureTourismVessel; decide
example : ¬ leisureTourismVessel 12 true true := by unfold leisureTourismVessel; decide
```

</details>

### [厦门市海域使用管理规定](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db)

索引公布日 2018-10-15，施行日 2018-11-01。

> 第十二条　使用某一固定海域从事排他性开发利用活动三个月以下的，须向市海洋行政主管部门办理临时用海登记。
> 季节性鱼苗捕捞须向市渔业行政主管部门办理申请批准手续。

[第 12 条 · 临时用海登记及季节性鱼苗捕捞审批 · 查看 Lean 形式化](厦门市海域使用管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时用海登记及季节性鱼苗捕捞审批。固定海域排他性开发利用在三个月以下须向市海洋行政主管部门登记，季节性鱼苗捕捞须向市渔业行政主管部门申请批准 -/
inductive MarineProcedure where
  | municipalMarineRegistration
  | municipalFisheryApproval

def temporaryMarineRegistration (fixedArea exclusiveDevelopment : Bool) (months : Nat) :
    Option MarineProcedure :=
  if fixedArea && exclusiveDevelopment && decide (months ≤ 3) then
    some .municipalMarineRegistration
  else none

def seasonalFryApproval (seasonalFryFishing : Bool) : Option MarineProcedure :=
  if seasonalFryFishing then some .municipalFisheryApproval else none

theorem overThreeMonthsOutsideTemporaryRegistration :
    temporaryMarineRegistration true true 4 = none := rfl

example : temporaryMarineRegistration true true 3 = some .municipalMarineRegistration := rfl
example : temporaryMarineRegistration false true 1 = none := rfl
example : seasonalFryApproval true = some .municipalFisheryApproval := rfl
example : seasonalFryApproval false = none := rfl
```

</details>

> 第十九条　海域使用金全额上缴市财政，用于海域开发建设、保护和管理。

[第 19 条 · 海域使用金上缴和用途 · 查看 Lean 形式化](厦门市海域使用管理规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海域使用金上缴和用途。海域使用金全额上缴市财政，用于海域开发建设、保护和管理 -/
inductive MarineFeeUse where
  | development
  | conservation
  | management
  | other
  deriving DecidableEq

def meetsMarineFeeRule (collected remitted : Nat) (toMunicipalTreasury : Bool)
    (purpose : MarineFeeUse) : Bool :=
  decide (collected = remitted) && toMunicipalTreasury && decide (purpose ≠ .other)

theorem protectionUseRequiresFullRemittance (collected remitted : Nat) :
    meetsMarineFeeRule collected remitted true .conservation = decide (collected = remitted) := by
  unfold meetsMarineFeeRule
  cases decide (collected = remitted) <;> rfl

example : meetsMarineFeeRule 100 100 true .management = true := rfl
example : meetsMarineFeeRule 100 99 true .development = false := rfl
example : meetsMarineFeeRule 100 100 true .other = false := rfl
```

</details>

### [厦门市海洋生态环境保护规定](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1)

索引公布日 2026-10-09，施行日 2026-11-01。

> 第十三条　禁止违法占用、损害自然岸线，包括鳌冠自然岸线、环岛路滨海沙滩岸线、鼓浪屿岛屿岸线、东屿湾岸线、同安湾西侧滨海岸线。
> 分类保护淤泥质海滩、砂质海滩等自然地形地貌与景观。

[第 13 条 · 自然岸线的违法占用和违法损害行为 · 查看 Lean 形式化](厦门市海洋生态环境保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然岸线的违法占用和违法损害行为。对自然岸线分别认定本条明示禁止的违法占用与违法损害情形。 -/
def naturalShorelineConductProhibited (naturalShoreline unlawfulOccupation unlawfulDamage : Bool) : Bool :=
  naturalShoreline && (unlawfulOccupation || unlawfulDamage)

theorem unlawfulNaturalShorelineDamageProhibited (unlawfulOccupation : Bool) :
    naturalShorelineConductProhibited true unlawfulOccupation true = true := by
  simp [naturalShorelineConductProhibited]

example : naturalShorelineConductProhibited true false true = true := by decide
example : naturalShorelineConductProhibited true true false = true := by decide
example : naturalShorelineConductProhibited false true false = false := by decide
```

</details>

> 第三十八条　本规定自2026年11月1日起施行。2009年11月26日厦门市第十三届人民代表大会常务委员会第十九次会议通过，2010年3月26日福建省第十一届人民代表大会常务委员会第十四次会议批准；根据2016年2月26日厦门市第十四届人民代表大会常务委员会第三十三次会议《关于修改〈厦门市消防管理若干规定〉等三部法规的决定》第一次修正，2016年4月1日福建省第十二届人民代表大会常务委员会第二十二次会议批准；根据2018年6月29日厦门市第十五届人民代表大会常务委员会第十四次会议《关于修改〈厦门市海域使用管理规定〉等五部法规的决定》第二次修正，2018年9月30日福建省第十三届人民代表大会常务委员会第六次会议批准的《厦门市海洋环境保护若干规定》同时废止。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [厦门市物业管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61)

索引公布日 2021-12-20，施行日 2021-12-20。

> 第二十八条　在物业管理区域内开挖、埋设或者维修供电、给排水、排污、燃气、电信等管道管线，除抢修等紧急情况外，应当与物业服务企业就开挖后的路面、绿地等恢复原状的事项签订协议后方可施工，并就协议内容及其履行情况在物业管理区域内进行公示。

[第 28 条 · 物业管理区域内管道管线施工 · 查看 Lean 形式化](厦门市物业管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域内管道管线施工。开挖、埋设或维修管线，除紧急情形外，施工前须与物业服务企业就恢复原状签约，并在区域内公示协议内容和履行情况。 -/
def article28Complies (inManagedArea qualifyingPipeWork emergency
    priorRestorationAgreement postedTerms postedPerformance : Bool) : Bool :=
  !(inManagedArea && qualifyingPipeWork) || emergency ||
    (priorRestorationAgreement && postedTerms && postedPerformance)

theorem ordinaryWorkNeedsPriorRestorationAgreement (terms performance : Bool) :
    article28Complies true true false false terms performance = false := by rfl

example : article28Complies true true false true true true = true := by decide
example : article28Complies true true false true true false = false := by decide
example : article28Complies true true true false false false = true := by decide
```

</details>

### [厦门市生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be)

索引公布日 2026-10-09，施行日 2026-10-09。

> 第七条　建立与周边地区政府间的生态环境保护协助和污染防治联动协作机制，协商污染防治以及生态环境保护重大事项，强化生态环境资源信息共享以及污染预警应急联动，共同推进区域生态环境协同保护。

[第 7 条 · 与周边地区政府的生态环境协作 · 查看 Lean 形式化](厦门市生态环境保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与周边地区政府的生态环境协作。建立环保协助及污染防治联动机制，协商污染防治和环保重大事项，强化资源信息共享与污染预警应急联动，共同推进区域协同保护 -/
structure RegionalProtection where
  protectionAndPollutionMechanism : Bool
  pollutionConsultation : Bool
  majorProtectionConsultation : Bool
  environmentalResourceInformationSharing : Bool
  pollutionWarningAndEmergencyCoordination : Bool
  jointRegionalProtection : Bool

def coversCooperationMeasures (plan : RegionalProtection) : Bool :=
  plan.protectionAndPollutionMechanism && plan.pollutionConsultation &&
  plan.majorProtectionConsultation && plan.environmentalResourceInformationSharing &&
  plan.pollutionWarningAndEmergencyCoordination && plan.jointRegionalProtection

theorem sharing_without_emergency_coordination_incomplete :
    coversCooperationMeasures ⟨true, true, true, true, false, true⟩ = false := by decide

example : coversCooperationMeasures ⟨true, true, true, true, true, true⟩ = true := by decide
example : coversCooperationMeasures ⟨true, true, true, false, true, true⟩ = false := by decide
```

</details>

> 第十条　生态环境、城市管理行政执法等部门获取的自动监测数据及其委托的已依法备案的生态环境监测机构按照规定程序获取的监测数据，可以作为生态环境执法和管理的依据。

[第 10 条 · 监测数据作为执法和管理依据 · 查看 Lean 形式化](厦门市生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监测数据作为执法和管理依据。列明部门获取的自动监测数据以及其委托的已备案机构按程序取得的数据可以作为依据 -/
def MayUseMonitoringData
    (departmentAutomatic commissioned filed followsProcedure : Bool) : Prop :=
  departmentAutomatic = true ∨
    (commissioned = true ∧ filed = true ∧ followsProcedure = true)

theorem commissionedMonitoringMayBeUsed
    (departmentAutomatic commissioned filed followsProcedure : Bool)
    (commission : commissioned = true) (filing : filed = true)
    (procedure : followsProcedure = true) :
    MayUseMonitoringData departmentAutomatic commissioned filed followsProcedure :=
  Or.inr ⟨commission, filing, procedure⟩

example : MayUseMonitoringData false true true true := by
  unfold MayUseMonitoringData
  decide

example : ¬ MayUseMonitoringData false true false true := by
  unfold MayUseMonitoringData
  decide
```

</details>

### [厦门市砂、石、土资源管理规定](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e)

索引公布日 2020-10-10，施行日 2020-10-10。

> 第三条　市资源规划管理部门是本市砂、石、土资源的主管部门。

[第 3 条 · 砂石土资源主管部门 · 查看 Lean 形式化](厦门市砂、石、土资源管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 砂石土资源主管部门。市资源规划管理部门主管本市砂石土资源 -/
inductive ResourceAuthority where
  | municipalPlanning
  | municipalFinance
  deriving DecidableEq

def overseesResources (authority : ResourceAuthority) : Prop :=
  authority = .municipalPlanning

theorem resourcePlanningHasJurisdiction : overseesResources .municipalPlanning := rfl

example : overseesResources .municipalPlanning := resourcePlanningHasJurisdiction
example : ¬ overseesResources .municipalFinance := by
  unfold overseesResources
  decide
```

</details>

> 第十八条　违反本规定，严重破坏砂、石、土资源的，由其所在单位或者其上级主管机关给予行政处分，构成犯罪的，依法追究刑事责任。

[第 18 条 · 严重破坏资源的责任 · 查看 Lean 形式化](厦门市砂、石、土资源管理规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重破坏资源的责任。违规定且严重破坏资源由所在单位或上级主管机关处分，构成犯罪时依法追究刑事责任 -/
inductive ViolationDiscipliner where
  | employingUnit
  | superiorAuthority
  | unrelatedUnit
  deriving DecidableEq

def resourceDiscipline (violates severe : Bool) (actor : ViolationDiscipliner) : Bool :=
  violates && severe && (decide (actor = .employingUnit) || decide (actor = .superiorAuthority))

def resourceCriminalReferral (violates severe crime : Bool) : Bool :=
  violates && severe && crime

theorem unitMayDisciplineSevereViolation : resourceDiscipline true true .employingUnit = true := rfl

example : resourceDiscipline true true .superiorAuthority = true := rfl
example : resourceDiscipline true false .employingUnit = false := rfl
example : resourceCriminalReferral true true true = true := rfl
example : resourceCriminalReferral true true false = false := rfl
```

</details>

> 第二十二条　砂、石、土资源监督管理人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分，构成犯罪的，依法追究刑事责任。

[第 22 条 · 资源监督管理人员失职责任 · 查看 Lean 形式化](厦门市砂、石、土资源管理规定.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资源监督管理人员失职责任。滥用职权、玩忽职守或徇私舞弊任一成立即由所在单位或上级主管机关处分，构成犯罪时依法追究刑事责任 -/
inductive SupervisorDiscipliner where
  | employingUnit
  | superiorAuthority
  | unrelatedUnit
  deriving DecidableEq

def supervisorDiscipline (abuse neglect favoritism : Bool) (actor : SupervisorDiscipliner) : Bool :=
  (abuse || neglect || favoritism) &&
    (decide (actor = .employingUnit) || decide (actor = .superiorAuthority))

def supervisorCriminalReferral (abuse neglect favoritism crime : Bool) : Bool :=
  (abuse || neglect || favoritism) && crime

theorem neglectTriggersSupervisorDiscipline :
    supervisorDiscipline false true false .superiorAuthority = true := rfl

example : supervisorDiscipline false false true .employingUnit = true := rfl
example : supervisorDiscipline true false false .unrelatedUnit = false := rfl
example : supervisorCriminalReferral true false false true = true := rfl
example : supervisorCriminalReferral true false false false = false := rfl
```

</details>

### [厦门市社会保障性住房管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f)

索引公布日 2014-08-07。

> 第十七条　符合申请条件的每一家庭只能申请一套社会保障性住房。

[第 17 条 · 家庭申请套数 · 查看 Lean 形式化](厦门市社会保障性住房管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭申请套数。每一符合条件的家庭最多申请一套社会保障性住房。 -/
def familyHousingApplicationAllowed (eligible : Bool) (units : Nat) : Bool :=
  eligible && decide (units ≤ 1)
theorem eligibleFamilyHousingCap (units : Nat) :
    familyHousingApplicationAllowed true units = true ↔ units ≤ 1 := by
  simp [familyHousingApplicationAllowed]
example : familyHousingApplicationAllowed true 1 = true := by decide
example : familyHousingApplicationAllowed true 2 = false := by decide
example : familyHousingApplicationAllowed false 1 = false := by decide
```

</details>

> 第二十七条　社会保障性住房的租金补助、租赁补贴经费，纳入相关支付单位的部门预算。

[第 27 条 · 补助预算归属 · 查看 Lean 形式化](厦门市社会保障性住房管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补助预算归属。社会保障性住房租金补助与租赁补贴经费均纳入相关支付单位部门预算。 -/
def housingSupportDepartmentBudget (rentAssistanceInPayingDepartmentBudget leaseSubsidyInPayingDepartmentBudget : Bool) : Bool :=
  rentAssistanceInPayingDepartmentBudget && leaseSubsidyInPayingDepartmentBudget

theorem housingSupportDepartmentBudgetIff (rentAssistanceInPayingDepartmentBudget leaseSubsidyInPayingDepartmentBudget : Bool) :
    housingSupportDepartmentBudget rentAssistanceInPayingDepartmentBudget leaseSubsidyInPayingDepartmentBudget = true ↔ rentAssistanceInPayingDepartmentBudget = true ∧ leaseSubsidyInPayingDepartmentBudget = true := by
  simp [housingSupportDepartmentBudget, Bool.and_eq_true]

example : housingSupportDepartmentBudget true true = true := by decide
example : housingSupportDepartmentBudget false true = false := by decide
example : housingSupportDepartmentBudget true false = false := by decide
```

</details>

> 第三十四条　社会保障性住房住户在居住期间发生收入、人口变动等情况，需调整租金补助、物业服务费补助、房型的，住户可持申请材料向街道办事处（镇人民政府）申请。

[第 34 条 · 住户申请调整程序 · 查看 Lean 形式化](厦门市社会保障性住房管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住户申请调整程序。在住期间收入、人口等变动需调整租金补助、物业服务补助或房型时，住户持材料向街道办或镇政府申请。 -/
def housingAdjustmentApplication (currentResident relevantChange adjustmentNeeded carriesMaterials
    streetOffice townGovernment : Bool) : Bool :=
  currentResident && relevantChange && adjustmentNeeded && carriesMaterials && (streetOffice || townGovernment)
theorem housingAdjustmentApplicationIff (currentResident relevantChange adjustmentNeeded carriesMaterials
    streetOffice townGovernment : Bool) :
    housingAdjustmentApplication currentResident relevantChange adjustmentNeeded carriesMaterials
      streetOffice townGovernment = true ↔ currentResident = true ∧ relevantChange = true ∧
      adjustmentNeeded = true ∧ carriesMaterials = true ∧ (streetOffice = true ∨ townGovernment = true) := by
  simp [housingAdjustmentApplication, Bool.and_eq_true, Bool.or_eq_true, and_assoc]
example : housingAdjustmentApplication true true true true false true = true := by decide
example : housingAdjustmentApplication true true true false false true = false := by decide
```

</details>

> 第四十六条　违反本条例规定，应当退出社会保障性住房或者原政府优惠政策住房而未退出的，自应当收回之日起按市场租金标准缴交租金，并可给予三个月的过渡期；过渡期满仍拒不退出的，按照应交市场租金的一倍处以罚款，并由市住房保障行政管理部门依法申请强制执行。

[第 46 条 · 社会保障性住房及原政府优惠政策住房的逾期退出后果 · 查看 Lean 形式化](厦门市社会保障性住房管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会保障性住房及原政府优惠政策住房的逾期退出后果。应当退出而未退出的，自应当收回之日起按市场标准缴租。给予过渡期后，期满仍拒不退出的，罚款为应交市场租金的一倍。 -/
def overdueHousingRentRequired (mustExit hasExited : Bool) : Bool :=
  mustExit && !hasExited

def housingExitFine (mustExit hasExited transitionExpired stillRefuses : Bool)
    (marketRentDue : Nat) : Option Nat :=
  if overdueHousingRentRequired mustExit hasExited && transitionExpired && stillRefuses
  then some marketRentDue
  else none

theorem refusalAfterTransitionFineEqualsMarketRent (mustExit hasExited : Bool) (marketRentDue : Nat)
    (overdue : overdueHousingRentRequired mustExit hasExited = true) :
    housingExitFine mustExit hasExited true true marketRentDue = some marketRentDue := by
  simp [housingExitFine, overdue]

example : housingExitFine true false true true 2000 = some 2000 := by decide
example : housingExitFine true false false true 2000 = none := by decide
example : housingExitFine true true true false 2000 = none := by decide
```

</details>

### [厦门市节约能源条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc)

索引公布日 2019-10-02，施行日 2019-10-02。

> 第十二条　对依法实行能源效率标识的产品，生产者、进口商应当在产品明显部位标注统一的能源效率标识，销售者应当向消费者解释能源效率标识的含义，不得误导消费者。

[第 12 条 · 依法实行能效标识的产品 · 查看 Lean 形式化](厦门市节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法实行能效标识的产品。生产者和进口商须在产品明显部位标注统一标识。销售者须解释其含义且不得误导。 -/
inductive Article12Role where
  | producer | importer | seller

def article12Complies (covered : Bool) (role : Article12Role)
    (prominent uniform explained misleading : Bool) : Bool :=
  !covered || (match role with
    | .producer | .importer => prominent && uniform
    | .seller => explained && !misleading)

theorem misleadingExplanationDoesNotComply (prominent uniform : Bool) :
    article12Complies true .seller prominent uniform true true = false := by rfl

example : article12Complies true .importer true true false false = true := by decide
example : article12Complies true .producer false true false false = false := by decide
```

</details>

### [厦门市风景名胜资源保护管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8)

索引公布日 2018-10-15，施行日 2018-11-01。

> 第二十四条　风景名胜资源保护范围内部队的非军事设施的新建、改建和扩建，按照本条例执行。

[第 24 条 · 风景资源条例适用范围 · 查看 Lean 形式化](厦门市风景名胜资源保护管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景资源条例适用范围。在资源保护范围内，部队非军事设施新建、改建、扩建均依本条例。 -/
inductive FacilityProject where
  | newConstruction | renovation | extension | other
  deriving DecidableEq
def protectedScenicFacilityRulesApply (withinProtectedArea militaryOwned nonMilitaryFacility : Bool)
    (project : FacilityProject) : Bool :=
  withinProtectedArea && militaryOwned && nonMilitaryFacility && (project != .other)
theorem nonMilitaryFacilityRenovationIff (withinProtectedArea militaryOwned nonMilitaryFacility : Bool) :
    protectedScenicFacilityRulesApply withinProtectedArea militaryOwned nonMilitaryFacility .renovation = true ↔
    withinProtectedArea = true ∧ militaryOwned = true ∧ nonMilitaryFacility = true := by
  simp [protectedScenicFacilityRulesApply, Bool.and_eq_true, and_assoc]
example : protectedScenicFacilityRulesApply true true true .extension = true := by decide
example : protectedScenicFacilityRulesApply true true false .extension = false := by decide
```

</details>

> 第二十五条　风景名胜资源保护范围内的景物除按照规定禁止拍摄的以外，任何单位和个人不得圈占景物，向自行拍摄的游客收费。

[第 25 条 · 圈占景物向自行拍摄游客收费 · 查看 Lean 形式化](厦门市风景名胜资源保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 圈占景物向自行拍摄游客收费。保护范围内的景物未被规定禁止拍摄时，单位和个人不得圈占景物向自行拍摄游客收费 -/
def EnclosureChargeProhibited
    (inProtectedArea photographyProhibited touristTakesOwnPhoto : Bool) : Prop :=
  inProtectedArea = true ∧ photographyProhibited = false ∧
    touristTakesOwnPhoto = true

theorem chargingBanDependsOnPhotographyRestriction
    (inProtectedArea photographyProhibited touristTakesOwnPhoto : Bool)
    (within : inProtectedArea = true) (ownPhoto : touristTakesOwnPhoto = true) :
    EnclosureChargeProhibited inProtectedArea photographyProhibited
      touristTakesOwnPhoto ↔ photographyProhibited = false := by
  constructor
  · intro prohibited
    exact prohibited.2.1
  · intro allowed
    exact ⟨within, allowed, ownPhoto⟩

example : EnclosureChargeProhibited true false true := by
  unfold EnclosureChargeProhibited
  decide

example : ¬ EnclosureChargeProhibited true true true := by
  unfold EnclosureChargeProhibited
  decide
```

</details>

### [厦门老字号保护发展办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454)

索引公布日 2016-12-06。

> 第二十三条　商务主管部门以及有关行政部门、新闻媒体加强对厦门老字号的宣传，营造保护和发展厦门老字号的良好氛围。[市]{.smallcaps}城乡规划主管部门[编制户外广告设施设置规划时，]{.smallcaps}应当对宣传推广厦门老字号予以适当安排。

[第 23 条 · 厦门老字号宣传与户外广告设施规划 · 查看 Lean 形式化](厦门老字号保护发展办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 厦门老字号宣传与户外广告设施规划。商务主管部门、有关行政部门和新闻媒体加强宣传。市城乡规划主管部门编制户外广告设施设置规划时应适当安排宣传推广。 -/
def article23Complies (commerce otherAuthorities media cityPlanning
    adequateArrangement : Bool) : Bool :=
  commerce && otherAuthorities && media && (!cityPlanning || adequateArrangement)

theorem planningWithoutPromotionDoesNotComply :
    article23Complies true true true true false = false := by decide

example : article23Complies true true true true true = true := by decide
example : article23Complies true true false false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [厦门市人民代表大会代表建议、批评和意见办理办法](原文/厦门市人民代表大会代表建议、批评和意见办理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [4](厦门市人民代表大会代表建议、批评和意见办理办法.lean#L46) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [8](厦门市人民代表大会代表建议、批评和意见办理办法.lean#L74) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 12 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 14 条 · 可选行为记录](条文补录9901.lean#L12) · [第 15 条 · 并列四项任务](条文补录1101.lean#L13) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 18 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 工作日数余量](条文补录001.lean#L14) · [第 21 条 · 义务](行为规范001.lean#L16) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [23](厦门市人民代表大会代表建议、批评和意见办理办法.lean#L11) · [第 24 条 · 清单义务适用](条文补录2001.lean#L13) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 期间履责分支核对](条文补录3701.lean#L12) · [第 27 条 · 数量上限](条文补录101.lean#L13) · [第 28 条 · 条件义务](条文补录401.lean#L41) · [第 29 条 · 工作日数余量](条文补录001.lean#L30) · [第 30 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 31 条 · 义务限定核对·用途限定](条文补录10001.lean#L12) · [第 32 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 33 条 · 报告报送要求](条文补录2401.lean#L11) · [第 34 条 · 阶段义务](条文补录501.lean#L15) · [第 35 条 · 并列三项任务](条文补录1101.lean#L26) · [第 36 条 · 如实提供](条文补录1201.lean#L13) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 38 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 39 条 · 可选行为记录](条文补录9901.lean#L31) · [第 40 条 · 何时开始施行](条文补录14203.lean#L14) |
| [厦门市人民代表大会及其常务委员会立法条例](原文/厦门市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 登记备案要求](条文补录2401.lean#L24) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L54) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [15](厦门市人民代表大会及其常务委员会立法条例.lean#L43) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 过半数](条文补录101.lean#L25) · [第 28 条 · 分句条件义务](条文补录601.lean#L27) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 31 条 · 条件义务](条文补录401.lean#L106) · [第 32 条 · 条件义务](条文补录401.lean#L119) · [第 33 条 · 条件许可行为](条文补录901.lean#L25) · [第 34 条 · 过半数](条文补录101.lean#L38) · [第 35 条 · 可选行为记录](条文补录9901.lean#L50) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 38 条 · 条件义务](条文补录401.lean#L132) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 40 条 · 阶段义务](条文补录501.lean#L28) · [第 41 条 · 报告报送要求](条文补录2401.lean#L37) · [42](厦门市人民代表大会及其常务委员会立法条例.lean#L13) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 可选决策程序](条文补录3101.lean#L82) · [第 47 条 · 可选办理方式](条文补录3101.lean#L96) · [第 48 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 49 条 · 公告发布主体](条文补录2201.lean#L25) · [第 50 条 · 日数余量](条文补录001.lean#L46) · [第 51 条 · 制定编制主体](条文补录2201.lean#L38) · [第 52 条 · 日数余量](条文补录001.lean#L59) · [第 53 条 · 可选决策程序](条文补录3101.lean#L110) · [第 54 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 55 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 56 条 · 日数余量](条文补录001.lean#L72) · [第 57 条 · 日数余量](条文补录001.lean#L87) · [第 58 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 59 条 · 日数余量](条文补录001.lean#L100) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 61 条 · 条件许可行为](条文补录901.lean#L38) · [第 62 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 63 条 · 公告发布主体](条文补录2201.lean#L51) · [第 64 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L12) · [第 65 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 66 条 · 主体许可行为](条文补录901.lean#L51) · [第 67 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 69 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 70 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 71 条 · 条件义务](条文补录401.lean#L145) · [第 72 条 · 何时开始施行](条文补录14203.lean#L31) |
| [厦门市企业工资支付条例](原文/厦门市企业工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f) | 47 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 义务与禁止](条文补录601.lean#L40) · [第 5 条 · 义务](行为规范001.lean#L30) · [第 6 条 · 条件禁止](条文补录401.lean#L158) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 8 条 · 依规办理核对](条文补录3801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L38) · [10](厦门市企业工资支付条例.lean#L11) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L42) · [第 13 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 可选行为记录](条文补录9901.lean#L69) · [第 16 条 · 法律法规转致](条文补录1001.lean#L13) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 20 条 · 阶段义务](条文补录501.lean#L54) · [第 21 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 22 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 23 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 24 条 · 条件义务](条文补录401.lean#L171) · [第 25 条 · 日数余量](条文补录001.lean#L113) · [第 26 条 · 按项核对可选方式](条文补录9301.lean#L46) · [27](厦门市企业工资支付条例.lean#L33) · [第 28 条 · 如实提供](条文补录1201.lean#L26) · [第 29 条 · 日数余量](条文补录001.lean#L126) · [第 30 条 · 制定编制主体](条文补录2201.lean#L64) · [第 31 条 · 条件禁止](条文补录401.lean#L184) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 33 条 · 条件许可行为](条文补录901.lean#L64) · [第 34 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [36](厦门市企业工资支付条例.lean#L63) · [第 37 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 38 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 39 条 · 任一情形](条文补录001.lean#L141) · [第 40 条 · 罚款上限](条文补录101.lean#L54) · [第 41 条 · 罚款区间](条文补录001.lean#L157) · [第 42 条 · 罚款区间](数值规则.lean#L25) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 45 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 47 条 · 何时开始施行](条文补录14203.lean#L48) |
| [厦门市农村集体财务审计条例](原文/厦门市农村集体财务审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](厦门市农村集体财务审计条例.lean#L11) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 5 条 · 义务](行为规范001.lean#L49) · [第 6 条 · 条件义务](条文补录401.lean#L197) · [第 7 条 · 阶段禁止](条文补录501.lean#L67) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 9 条 · 逐项职权核对](条文补录4301.lean#L12) · [第 10 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 11 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 12 条 · 数量下限](条文补录101.lean#L65) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 日数余量](条文补录001.lean#L173) · [第 15 条 · 日数余量](条文补录001.lean#L193) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 17 条 · 期限余量](数值规则.lean#L40) · [第 18 条 · 日数余量](条文补录001.lean#L207) · [第 19 条 · 义务](行为规范001.lean#L53) · [第 20 条 · 罚款区间](条文补录001.lean#L221) · [第 21 条 · 罚款区间](条文补录001.lean#L238) · [第 22 条 · 罚款区间](条文补录001.lean#L251) · [23](厦门市农村集体财务审计条例.lean#L24) · [第 24 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 27 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 29 条 · 何时开始施行](条文补录14203.lean#L62) |
| [厦门市华侨捐赠兴办公益事业管理条例](原文/厦门市华侨捐赠兴办公益事业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 5 条 · 义务](行为规范001.lean#L60) · [第 6 条 · 层级职责核对](条文补录4701.lean#L13) · [第 7 条 · 普遍禁止](条文补录701.lean#L14) · [第 8 条 · 期限余量](数值规则.lean#L53) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 条件义务](条文补录401.lean#L223) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [12](厦门市华侨捐赠兴办公益事业管理条例.lean#L11) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 日数余量](条文补录001.lean#L270) · [第 16 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 20 条 · 规划方案核对](条文补录1401.lean#L13) · [第 21 条 · 两项禁止](条文补录601.lean#L53) · [第 22 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 25 条 · 并列行为核对](条文补录2301.lean#L40) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 34 条 · 何时开始施行](条文补录14203.lean#L76) |
| [厦门市城乡规划条例](原文/厦门市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07) | 64 | [1](厦门市城乡规划条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 4 条 · 同句分段核对禁止与义务](条文补录13001.lean#L30) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L67) · [7](厦门市城乡规划条例.lean#L23) · [第 8 条 · 主体权利行使](条文补录901.lean#L77) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 10 条 · 阶段义务](条文补录501.lean#L106) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 12 条 · 组织实施主体](条文补录2201.lean#L77) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 制定编制主体](条文补录2201.lean#L90) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 16 条 · 会同分工核对](条文补录4401.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L71) · [第 18 条 · 列举情形之一](条文补录301.lean#L30) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 组织实施主体](条文补录2201.lean#L103) · [第 21 条 · 义务](行为规范001.lean#L75) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 24 条 · 条件禁止](条文补录401.lean#L236) · [第 25 条 · 数量下限](条文补录101.lean#L77) · [第 26 条 · 日数余量](条文补录001.lean#L287) · [27](厦门市城乡规划条例.lean#L35) · [第 28 条 · 日数余量](条文补录001.lean#L300) · [第 29 条 · 日数余量](条文补录001.lean#L314) · [第 30 条 · 期限余量](数值规则.lean#L67) · [第 31 条 · 数量上限](条文补录101.lean#L91) · [第 32 条 · 阶段义务](条文补录501.lean#L132) · [第 33 条 · 日数余量](条文补录001.lean#L328) · [第 34 条 · 日数余量](条文补录001.lean#L343) · [第 35 条 · 日数余量](条文补录001.lean#L358) · [第 36 条 · 分句条件义务](条文补录601.lean#L79) · [第 37 条 · 可选办理方式](条文补录3101.lean#L152) · [38](厦门市城乡规划条例.lean#L47) · [第 39 条 · 日数余量](条文补录001.lean#L374) · [第 40 条 · 日数余量](条文补录001.lean#L389) · [第 41 条 · 条件许可行为](条文补录901.lean#L90) · [第 42 条 · 条件义务](条文补录401.lean#L249) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 44 条 · 条件禁止](条文补录401.lean#L262) · [第 45 条 · 并列原则核对](条文补录1401.lean#L26) · [第 46 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 48 条 · 明确事项核对](条文补录3001.lean#L12) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 51 条 · 条件义务](条文补录401.lean#L275) · [第 52 条 · 义务](行为规范001.lean#L79) · [第 53 条 · 义务](行为规范001.lean#L83) · [第 54 条 · 并列两项任务](条文补录1101.lean#L39) · [第 55 条 · 日数余量](条文补录001.lean#L404) · [第 56 条 · 义务](行为规范001.lean#L87) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 58 条 · 全部条件](条文补录001.lean#L422) · [第 59 条 · 限期指令核对](条文补录2601.lean#L12) · [第 60 条 · 罚款区间](条文补录001.lean#L440) · [第 61 条 · 限期指令核对](条文补录2601.lean#L26) · [第 62 条 · 罚款区间](条文补录001.lean#L453) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L65) · [64](厦门市城乡规划条例.lean#L59) |
| [厦门市市政工程设施管理条例](原文/厦门市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14204.lean#L12) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 11 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 12 条 · 规划方案核对](条文补录1401.lean#L65) · [第 13 条 · 标准规范核对](条文补录1401.lean#L78) · [第 14 条 · 并列义务](条文补录401.lean#L301) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L42) · [16](厦门市市政工程设施管理条例.lean#L57) · [第 17 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 18 条 · 直接负责事项](条文补录801.lean#L56) · [第 19 条 · 办理管理主体](条文补录2201.lean#L129) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 22 条 · 义务](行为规范001.lean#L125) · [第 23 条 · 禁止行为](条文补录001.lean#L522) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 25 条 · 禁止](行为规范001.lean#L129) · [26](厦门市市政工程设施管理条例.lean#L11) · [第 27 条 · 禁止](行为规范001.lean#L133) · [28](厦门市市政工程设施管理条例.lean#L28) · [第 29 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 30 条 · 义务](行为规范001.lean#L137) · [第 31 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 32 条 · 必经手续要求](条文补录3501.lean#L27) · [第 33 条 · 禁止行为](条文补录001.lean#L540) · [第 34 条 · 条件义务](条文补录401.lean#L314) · [第 35 条 · 明确事项核对](条文补录3001.lean#L25) · [第 36 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 37 条 · 条件义务](条文补录401.lean#L327) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 39 条 · 立即办理](条文补录1201.lean#L52) · [第 40 条 · 直接负责事项](条文补录801.lean#L71) · [第 41 条 · 禁止](行为规范001.lean#L141) · [第 42 条 · 必经手续要求](条文补录3501.lean#L41) · [第 43 条 · 禁止行为](条文补录001.lean#L561) · [第 44 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 45 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 46 条 · 禁止行为](条文补录001.lean#L577) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 48 条 · 倍数罚款](条文补录101.lean#L104) · [第 49 条 · 罚款上限](条文补录101.lean#L118) · [第 50 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 51 条 · 罚款上限](条文补录101.lean#L134) · [第 52 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 53 条 · 条件许可行为](条文补录901.lean#L103) · [第 54 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 55 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 56 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 57 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 58 条 · 何时开始施行](条文补录14203.lean#L93) |
| [厦门市归侨侨眷权益保障条例](原文/厦门市归侨侨眷权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [3](厦门市归侨侨眷权益保障条例.lean#L11) · [第 4 条 · 决定审批主体](条文补录2201.lean#L142) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 6 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 7 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 8 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 9 条 · 办理场合与履行记录](条文补录10701.lean#L66) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L65) · [11](厦门市归侨侨眷权益保障条例.lean#L24) · [第 12 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [13](厦门市归侨侨眷权益保障条例.lean#L36) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 15 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 17 条 · 条件义务](条文补录401.lean#L340) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 19 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 20 条 · 任一情形](条文补录001.lean#L594) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 22 条 · 普遍禁止](条文补录701.lean#L40) · [23](厦门市归侨侨眷权益保障条例.lean#L48) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 27 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [29](厦门市归侨侨眷权益保障条例.lean#L60) |
| [厦门市教育督导条例](原文/厦门市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [4](厦门市教育督导条例.lean#L11) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 7 条 · 报告报送要求](条文补录2401.lean#L50) · [第 8 条 · 办理管理主体](条文补录2201.lean#L155) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [11](厦门市教育督导条例.lean#L30) · [第 12 条 · 并列行为核对](条文补录2301.lean#L138) · [第 13 条 · 清单许可适用](条文补录2001.lean#L55) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [15](厦门市教育督导条例.lean#L65) · [第 16 条 · 义务](行为规范001.lean#L148) · [第 17 条 · 可选申请及提议](条文补录3101.lean#L180) · [第 18 条 · 任一情形](条文补录001.lean#L612) · [第 19 条 · 任一情形](条文补录001.lean#L630) · [第 20 条 · 何时开始施行](条文补录14203.lean#L110) |
| [厦门市最低生活保障办法](原文/厦门市最低生活保障办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc) | 32 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L72) · [2](厦门市最低生活保障办法.lean#L11) · [3](厦门市最低生活保障办法.lean#L24) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L174) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 阶段义务](条文补录501.lean#L171) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [10](厦门市最低生活保障办法.lean#L36) · [第 11 条 · 列举情形之一](条文补录301.lean#L50) · [第 12 条 · 清单义务适用](条文补录2001.lean#L69) · [第 13 条 · 日数余量](条文补录001.lean#L664) · [第 14 条 · 日数余量](条文补录001.lean#L678) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 16 条 · 明示途径核对](条文补录2701.lean#L12) · [第 17 条 · 日数余量](条文补录001.lean#L692) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L178) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 21 条 · 阶段义务](条文补录501.lean#L184) · [第 22 条 · 期限余量](数值规则.lean#L110) · [第 23 条 · 并列行为核对](条文补录2301.lean#L166) · [第 24 条 · 分项义务](条文补录301.lean#L72) · [第 25 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 26 条 · 并列三项任务](条文补录1101.lean#L52) · [第 27 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [28](厦门市最低生活保障办法.lean#L62) · [第 29 条 · 倍数罚款](条文补录101.lean#L152) · [第 30 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 31 条 · 条件许可行为](条文补录901.lean#L116) · [第 32 条 · 何时开始施行](条文补录14203.lean#L141) |
| [厦门市海上交通安全条例](原文/厦门市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 4 条 · 层级履行核对](条文补录4701.lean#L28) · [第 5 条 · 并列两项任务](条文补录1101.lean#L65) · [第 6 条 · 条件义务](条文补录401.lean#L353) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 8 条 · 列举情形之一](条文补录301.lean#L89) · [第 9 条 · 并列行为核对](条文补录2301.lean#L180) · [第 10 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 11 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 13 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L185) · [第 15 条 · 行使条件与完整事项](条文补录2101.lean#L77) · [第 16 条 · 阶段义务](条文补录501.lean#L197) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 18 条 · 并列行为核对](条文补录2301.lean#L194) · [19](厦门市海上交通安全条例.lean#L11) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 21 条 · 义务](行为规范001.lean#L189) · [第 22 条 · 阶段义务](条文补录501.lean#L210) · [第 23 条 · 立即办理](条文补录1201.lean#L91) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 25 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 26 条 · 立即办理](条文补录1201.lean#L104) · [第 27 条 · 条件义务](条文补录401.lean#L366) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 29 条 · 并列两项任务](条文补录1101.lean#L78) · [第 30 条 · 阶段义务](条文补录501.lean#L223) · [第 31 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 32 条 · 义务](行为规范001.lean#L193) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 34 条 · 及时办理](条文补录1201.lean#L117) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 36 条 · 层级履行核对](条文补录4701.lean#L43) · [第 37 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 40 条 · 周期办理](条文补录1201.lean#L130) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 42 条 · 并列时效核对](条文补录2301.lean#L208) · [第 43 条 · 阶段义务](条文补录501.lean#L236) · [第 44 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 45 条 · 并列义务](条文补录401.lean#L379) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 47 条 · 加强工作](条文补录1701.lean#L12) · [第 48 条 · 条件义务](条文补录401.lean#L392) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 50 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 52 条 · 并列两项任务](条文补录1101.lean#L91) · [第 53 条 · 罚款区间](条文补录001.lean#L706) · [第 54 条 · 罚款区间](条文补录001.lean#L723) · [第 55 条 · 罚款区间](条文补录001.lean#L736) · [第 56 条 · 罚款区间](数值规则.lean#L125) · [第 57 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 58 条 · 处理依据转引核对](条文补录13701.lean#L119) · [59](厦门市海上交通安全条例.lean#L54) · [60](厦门市海上交通安全条例.lean#L27) · [第 61 条 · 何时开始施行](条文补录14203.lean#L155) |
| [厦门市海域使用管理规定](原文/厦门市海域使用管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 6 条 · 列举情形之一](条文补录301.lean#L112) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 8 条 · 可选行为记录](条文补录9901.lean#L88) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 10 条 · 期限余量](数值规则.lean#L138) · [第 11 条 · 日数余量](条文补录001.lean#L749) · [12](厦门市海域使用管理规定.lean#L11) · [第 13 条 · 事后履责分支核对](条文补录3701.lean#L152) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 15 条 · 通知告知要求](条文补录2401.lean#L63) · [第 16 条 · 日数余量](条文补录001.lean#L765) · [第 17 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 18 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [19](厦门市海域使用管理规定.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L200) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 22 条 · 直接负责事项](条文补录801.lean#L101) · [第 23 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 24 条 · 司法机关追究分支](条文补录1001.lean#L130) · [第 25 条 · 条件义务](条文补录401.lean#L405) · [第 26 条 · 条件许可行为](条文补录901.lean#L129) · [第 27 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 28 条 · 办理管理主体](条文补录2201.lean#L181) · [第 29 条 · 何时开始施行](条文补录14203.lean#L169) |
| [厦门市海洋生态环境保护规定](原文/厦门市海洋生态环境保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 原则适用核对](条文补录3801.lean#L82) · [第 3 条 · 义务](行为规范001.lean#L207) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 5 条 · 并列四项任务](条文补录1101.lean#L104) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L211) · [第 8 条 · 义务](行为规范001.lean#L215) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 11 条 · 义务](行为规范001.lean#L219) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L156) · [13](厦门市海洋生态环境保护规定.lean#L11) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 16 条 · 义务](行为规范001.lean#L223) · [第 17 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 19 条 · 加强工作](条文补录1701.lean#L25) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 加强工作](条文补录1701.lean#L51) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 24 条 · 直接负责事项](条文补录801.lean#L116) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 26 条 · 同一主体整组行为的行使权利](条文补录17001.lean#L28) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 29 条 · 并列四项任务](条文补录1101.lean#L117) · [第 30 条 · 职责分工事项](条文补录801.lean#L131) · [第 31 条 · 义务](行为规范001.lean#L227) · [第 32 条 · 义务限定核对·共同参与](条文补录10001.lean#L75) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 34 条 · 法律法规转致](条文补录1001.lean#L143) · [第 35 条 · 罚款区间](条文补录001.lean#L778) · [第 36 条 · 罚款区间](条文补录001.lean#L791) · [第 37 条 · 条件许可行为](条文补录901.lean#L142) · [38](施行日期.lean#L1) |
| [厦门市物业管理若干规定](原文/厦门市物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L135) · [第 4 条 · 分项义务](条文补录301.lean#L155) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 6 条 · 义务](行为规范001.lean#L234) · [第 7 条 · 条件义务](条文补录401.lean#L418) · [第 8 条 · 义务](行为规范001.lean#L238) · [第 9 条 · 日数余量](条文补录001.lean#L805) · [第 10 条 · 日数余量](条文补录001.lean#L819) · [第 11 条 · 数量下限](条文补录101.lean#L168) · [第 12 条 · 数量上限](条文补录101.lean#L180) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L124) · [第 14 条 · 条件义务](条文补录401.lean#L431) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 16 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 17 条 · 义务](行为规范001.lean#L242) · [第 18 条 · 组织活动](条文补录1701.lean#L64) · [第 19 条 · 义务](行为规范001.lean#L246) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L194) · [第 21 条 · 义务](行为规范001.lean#L250) · [第 22 条 · 期限余量](数值规则.lean#L154) · [第 23 条 · 义务](行为规范001.lean#L254) · [第 24 条 · 义务](行为规范001.lean#L258) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 26 条 · 条件义务](条文补录401.lean#L444) · [第 27 条 · 阶段义务](条文补录501.lean#L249) · [28](厦门市物业管理若干规定.lean#L11) · [第 29 条 · 条件义务](条文补录401.lean#L457) · [第 30 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 32 条 · 条件义务](条文补录401.lean#L470) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 34 条 · 义务](行为规范001.lean#L262) · [第 35 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 36 条 · 条件义务](条文补录401.lean#L483) · [第 37 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 38 条 · 日数余量](条文补录001.lean#L833) · [第 39 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 40 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 41 条 · 罚款区间](条文补录001.lean#L847) · [第 42 条 · 限期指令核对](条文补录2601.lean#L40) · [第 43 条 · 罚款区间](条文补录001.lean#L860) · [第 44 条 · 罚款区间](条文补录001.lean#L874) · [第 45 条 · 罚款区间](条文补录001.lean#L887) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 47 条 · 罚款区间](条文补录001.lean#L900) · [第 48 条 · 依法许可事项核对](条文补录5501.lean#L40) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 50 条 · 法律法规转致](条文补录1001.lean#L156) · [第 51 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 52 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 53 条 · 何时开始施行](条文补录14203.lean#L186) |
| [厦门市生态环境保护条例](原文/厦门市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 逐年办理](条文补录1201.lean#L143) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 指定主体实际经办的核对](条文补录14205.lean#L10) · [第 5 条 · 统筹协调职责核对](条文补录2801.lean#L52) · [第 6 条 · 并列五项任务](条文补录1101.lean#L130) · [7](厦门市生态环境保护条例.lean#L46) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L269) · [10](厦门市生态环境保护条例.lean#L11) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 12 条 · 日数余量](条文补录001.lean#L913) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 14 条 · 可选行为记录](条文补录9901.lean#L107) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 17 条 · 义务](行为规范001.lean#L273) · [第 18 条 · 加强工作](条文补录1701.lean#L77) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 20 条 · 周期办理](条文补录1201.lean#L156) · [第 21 条 · 办理程度核对](条文补录2501.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L277) · [第 23 条 · 义务](行为规范001.lean#L281) · [第 24 条 · 鼓励事项](条文补录1501.lean#L26) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 26 条 · 制定编制主体](条文补录2201.lean#L194) · [第 27 条 · 适用语境与履行义务](条文补录14207.lean#L11) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 29 条 · 直接负责事项](条文补录801.lean#L146) · [第 30 条 · 条件义务](条文补录401.lean#L496) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 32 条 · 义务](行为规范001.lean#L285) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 34 条 · 阶段义务](条文补录501.lean#L262) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 36 条 · 义务](行为规范001.lean#L289) · [第 37 条 · 义务](行为规范001.lean#L293) · [第 38 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 41 条 · 分项义务](条文补录301.lean#L174) · [第 42 条 · 分句条件义务](条文补录601.lean#L196) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 44 条 · 提前量](条文补录101.lean#L192) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 47 条 · 条件下的义务与禁止](条文补录601.lean#L209) · [第 48 条 · 并列三项任务](条文补录1101.lean#L143) · [第 49 条 · 层级履行核对](条文补录4701.lean#L73) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 51 条 · 明示应办分句的履行与缺失](条文补录31001.lean#L9) · [第 52 条 · 义务](行为规范001.lean#L297) · [第 53 条 · 义务](行为规范001.lean#L301) · [第 54 条 · 义务](行为规范001.lean#L305) · [第 55 条 · 主体权利行使](条文补录901.lean#L155) · [第 56 条 · 鼓励事项](条文补录1501.lean#L40) · [第 57 条 · 行使条件与完整事项](条文补录2101.lean#L90) · [第 58 条 · 法律法规转致](条文补录1001.lean#L169) · [第 59 条 · 罚款区间](条文补录001.lean#L927) · [第 60 条 · 罚款区间](条文补录001.lean#L944) · [第 61 条 · 罚款区间](数值规则.lean#L167) · [第 62 条 · 何时开始施行](条文补录14203.lean#L200) |
| [厦门市砂、石、土资源管理规定](原文/厦门市砂、石、土资源管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e) | 25 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 2 条 · 并列主体义务核对](条文补录5401.lean#L11) · [3](厦门市砂、石、土资源管理规定.lean#L11) · [第 4 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 5 条 · 适用语境与禁止行为](条文补录13801.lean#L62) · [第 6 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 7 条 · 办理要求中的列举方式核对](条文补录9001.lean#L26) · [第 8 条 · 会同分工核对](条文补录4401.lean#L28) · [第 9 条 · 日数余量](条文补录001.lean#L966) · [第 10 条 · 并列行为核对](条文补录2301.lean#L222) · [第 11 条 · 义务](行为规范001.lean#L312) · [第 12 条 · 义务](行为规范001.lean#L316) · [第 13 条 · 禁止](行为规范001.lean#L320) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 16 条 · 罚款区间](数值规则.lean#L180) · [第 17 条 · 已有规定转致核对](条文补录3301.lean#L40) · [18](厦门市砂、石、土资源管理规定.lean#L31) · [第 19 条 · 阶段义务](条文补录501.lean#L275) · [第 20 条 · 条件许可行为](条文补录901.lean#L168) · [第 21 条 · 分句条件义务](条文补录601.lean#L222) · [22](厦门市砂、石、土资源管理规定.lean#L55) · [第 23 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 24 条 · 办理管理主体](条文补录2201.lean#L207) · [第 25 条 · 何时开始施行](条文补录14203.lean#L214) |
| [厦门市社会保障性住房管理条例](原文/厦门市社会保障性住房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L193) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 5 条 · 并列原则核对](条文补录1401.lean#L91) · [第 6 条 · 职责分工事项](条文补录801.lean#L161) · [第 7 条 · 义务](行为规范001.lean#L327) · [第 8 条 · 及时办理](条文补录1201.lean#L169) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 13 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 14 条 · 制定编制主体](条文补录2201.lean#L220) · [第 15 条 · 任一情形](条文补录001.lean#L979) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [17](厦门市社会保障性住房管理条例.lean#L44) · [第 18 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 19 条 · 日数余量](条文补录001.lean#L997) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 21 条 · 任一情形](条文补录001.lean#L1013) · [第 22 条 · 任一情形](条文补录001.lean#L1031) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 24 条 · 机构身份与可选事项记录](条文补录14206.lean#L10) · [第 25 条 · 制定编制主体](条文补录2201.lean#L233) · [第 26 条 · 可选申请及提议](条文补录3101.lean#L208) · [27](厦门市社会保障性住房管理条例.lean#L58) · [第 28 条 · 分句条件义务](条文补录601.lean#L235) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 31 条 · 条件义务](条文补录401.lean#L509) · [第 32 条 · 义务](行为规范001.lean#L331) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L38) · [34](厦门市社会保障性住房管理条例.lean#L74) · [第 35 条 · 禁止行为与对象同案核对](条文补录7601.lean#L156) · [第 36 条 · 及时办理](条文补录1201.lean#L182) · [第 37 条 · 义务](行为规范001.lean#L335) · [第 38 条 · 日数余量](条文补录001.lean#L1047) · [第 39 条 · 条件义务](条文补录401.lean#L522) · [第 40 条 · 提前量](条文补录101.lean#L205) · [第 41 条 · 罚款区间](数值规则.lean#L199) · [第 42 条 · 罚款区间](条文补录001.lean#L1060) · [第 43 条 · 罚款区间](条文补录001.lean#L1073) · [第 44 条 · 程度条件与前段情形分开核对](条文补录14201.lean#L12) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [46](厦门市社会保障性住房管理条例.lean#L11) · [第 47 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 48 条 · 条件许可行为](条文补录901.lean#L181) · [第 49 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L30) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 51 条 · 可选申请及提议](条文补录3101.lean#L222) · [第 52 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 53 条 · 何时开始施行](条文补录14203.lean#L231) |
| [厦门市节约能源条例](原文/厦门市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 3 条 · 层级履行核对](条文补录4701.lean#L88) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 期间履责分支核对](条文补录3701.lean#L180) · [第 6 条 · 职责分工事项](条文补录801.lean#L176) · [第 7 条 · 义务](行为规范001.lean#L342) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L25) · [12](厦门市节约能源条例.lean#L11) · [第 13 条 · 指定主体共同办理的核对](条文补录13901.lean#L61) · [第 14 条 · 层级履行核对](条文补录4701.lean#L103) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 17 条 · 义务](行为规范001.lean#L346) · [第 18 条 · 义务](行为规范001.lean#L350) · [第 19 条 · 义务](行为规范001.lean#L354) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 21 条 · 并列义务](条文补录401.lean#L535) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 23 条 · 义务](行为规范001.lean#L358) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 26 条 · 规定要求核对](条文补录1401.lean#L104) · [第 27 条 · 义务](行为规范001.lean#L362) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 29 条 · 分项义务](条文补录301.lean#L209) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 31 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 33 条 · 条件禁止](条文补录401.lean#L548) · [第 34 条 · 基金或专项资金的设立记录](条文补录12001.lean#L12) · [第 35 条 · 层级履行核对](条文补录4701.lean#L118) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 37 条 · 罚款区间](条文补录001.lean#L1087) · [第 38 条 · 罚款区间](数值规则.lean#L212) · [第 39 条 · 罚款区间](条文补录001.lean#L1100) · [第 40 条 · 何时开始施行](条文补录14401.lean#L28) |
| [厦门市风景名胜资源保护管理条例](原文/厦门市风景名胜资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 分项义务](条文补录301.lean#L227) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 10 条 · 条件义务](条文补录401.lean#L561) · [第 11 条 · 禁止行为](条文补录001.lean#L1113) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 15 条 · 两项禁止](条文补录601.lean#L248) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 20 条 · 征求职责核对](条文补录2801.lean#L78) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 22 条 · 立即办理](条文补录1201.lean#L208) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [24](厦门市风景名胜资源保护管理条例.lean#L50) · [25](厦门市风景名胜资源保护管理条例.lean#L11) · [第 26 条 · 罚款区间](数值规则.lean#L225) · [第 27 条 · 法律法规转致](条文补录1001.lean#L195) · [第 28 条 · 条件许可行为](条文补录901.lean#L194) · [第 29 条 · 追责前提及认定核对](条文补录14202.lean#L11) · [第 30 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 31 条 · 何时开始施行](条文补录14203.lean#L245) |
| [厦门老字号保护发展办法](原文/厦门老字号保护发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 7 条 · 并列原则核对](条文补录1401.lean#L130) · [第 8 条 · 阶段义务](条文补录501.lean#L288) · [第 9 条 · 全部条件](条文补录001.lean#L1133) · [第 10 条 · 义务](行为规范001.lean#L369) · [第 11 条 · 办理管理主体](条文补录2201.lean#L246) · [第 12 条 · 禁止行为与对象同案核对](条文补录14801.lean#L12) · [第 13 条 · 阶段义务](条文补录501.lean#L301) · [第 14 条 · 主体许可行为](条文补录901.lean#L207) · [第 15 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 18 条 · 条件义务](条文补录401.lean#L574) · [第 19 条 · 义务](行为规范001.lean#L373) · [第 20 条 · 条件义务](条文补录401.lean#L587) · [第 21 条 · 支持事项](条文补录1501.lean#L68) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L77) · [23](厦门老字号保护发展办法.lean#L11) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 及时办理](条文补录1201.lean#L221) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 27 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 28 条 · 罚款区间](数值规则.lean#L245) · [第 29 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 30 条 · 何时开始施行](条文补录14203.lean#L262) |
| [厦门市市容环境卫生管理条例](原文/厦门市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3) | 60 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L94) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 7 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 9 条 · 义务与禁止](条文补录601.lean#L92) · [第 10 条 · 依规办理核对](条文补录3801.lean#L40) · [第 11 条 · 决定审批主体](条文补录2201.lean#L116) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 13 条 · 并列行为核对](条文补录2301.lean#L68) · [第 14 条 · 义务](行为规范001.lean#L98) · [第 15 条 · 标准规范核对](条文补录1401.lean#L39) · [第 16 条 · 清单义务适用](条文补录2001.lean#L27) · [第 17 条 · 及时办理](条文补录1201.lean#L39) · [第 18 条 · 条件义务](条文补录401.lean#L288) · [第 19 条 · 分句条件义务](条文补录601.lean#L105) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 21 条 · 禁止](行为规范001.lean#L102) · [第 22 条 · 并列行为核对](条文补录2301.lean#L82) · [第 23 条 · 禁止行为](条文补录001.lean#L466) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 27 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 29 条 · 并列原则核对](条文补录1401.lean#L52) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 32 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 34 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 35 条 · 义务](行为规范001.lean#L106) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 37 条 · 阶段义务](条文补录501.lean#L145) · [第 38 条 · 义务](行为规范001.lean#L110) · [第 39 条 · 并列行为核对](条文补录2301.lean#L96) · [第 40 条 · 并列时效核对](条文补录2301.lean#L110) · [第 41 条 · 普遍禁止](条文补录701.lean#L27) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 43 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 44 条 · 并列行为核对](条文补录2301.lean#L124) · [第 45 条 · 义务](行为规范001.lean#L114) · [第 46 条 · 义务与禁止](条文补录601.lean#L131) · [第 47 条 · 义务](行为规范001.lean#L118) · [第 48 条 · 法律法规转致](条文补录1001.lean#L78) · [第 49 条 · 任一情形](条文补录001.lean#L484) · [第 50 条 · 罚款区间](条文补录001.lean#L500) · [第 51 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 52 条 · 罚款区间](数值规则.lean#L80) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 57 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 58 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 59 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 60 条 · 何时开始施行](条文补录14401.lean#L14) |
| [厦门市无居民海岛保护与利用管理办法](原文/厦门市无居民海岛保护与利用管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338) | 19 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 2 条 · 公告发布主体](条文补录2201.lean#L168) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 7 条 · 征求职责核对](条文补录2801.lean#L39) · [第 8 条 · 并列行为核对](条文补录2301.lean#L152) · [第 9 条 · 义务](行为规范001.lean#L155) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 11 条 · 任一情形](条文补录001.lean#L647) · [第 12 条 · 批准或同意等前提](条文补录501.lean#L158) · [第 13 条 · 义务](行为规范001.lean#L159) · [第 14 条 · 义务](行为规范001.lean#L163) · [第 15 条 · 义务](行为规范001.lean#L167) · [第 16 条 · 罚款区间](数值规则.lean#L93) · [第 17 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 18 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 19 条 · 何时开始施行](条文补录14203.lean#L127) |
