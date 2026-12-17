# 深圳市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 35 件**　共归档 35 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,587 / 1,587 个可计条号，其中 1,557 条涉及具体规则，另有 30 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [深圳市义工服务条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551)

索引公布日 2005-04-13。

> 第三十五条　本条例自2005年7月1日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](深圳市义工服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文自2005年7月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def volunteerRegulationEffective (date : Nat) : Bool :=
  decide (20050701 ≤ date)

theorem volunteerRegulationEffectiveBoundary :
    volunteerRegulationEffective 20050701 = true ∧ volunteerRegulationEffective 20050630 = false := by decide

example : volunteerRegulationEffective 20050701 = true := by decide
example : volunteerRegulationEffective 20050630 = false := by decide
```

</details>

### [深圳市人民代表大会代表建议、批评和意见办理规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f)

索引公布日 2009-10-26。

> 第四条　本规定所称建议、批评和意见，是指代表向市人民代表大会（以下简称代表大会）或者市人民代表大会常务委员会（以下简称常务委员会）提出的对本市行政区域内各方面工作的书面建议、批评和意见。

[第 4 条 · 书面建议、批评和意见的范围 · 查看 Lean 形式化](深圳市人民代表大会代表建议、批评和意见办理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面建议、批评和意见的范围。核对提交人、受文机关、书面形式及市内工作范围 -/
def isCoveredSubmission (byDeputy toAssembly toStandingCommittee written concernsCityWork : Bool) : Bool :=
  byDeputy && (toAssembly || toStandingCommittee) && written && concernsCityWork

theorem oralSubmissionExcluded (deputy assembly committee cityWork : Bool) :
    isCoveredSubmission deputy assembly committee false cityWork = false := by
  simp [isCoveredSubmission]

example : isCoveredSubmission true false true true true = true := by decide
example : isCoveredSubmission true false true false true = false := by decide
```

</details>

### [深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f)

索引公布日 2001-07-22，施行日 2001-10-01。

> 第二条　深圳市人民代表大会（以下简称市人民代表大会）审查和批准深圳市国民经济和社会发展长期规划、五年计划、年度计划、年度政府投资项目计划（以下统称计划）和预算以及它们执行情况的报告。
> 在市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称常务委员会）审查和批准年度计划、政府投资项目计划和本级预算在执行过程中所必须作的部分调整方案；审查和批准本级决算。

[第 2 条 · 闭会期间常务委员会审查批准事项 · 查看 Lean 形式化](深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间常务委员会审查批准事项。闭会期间常务委员会审查批准执行中的法定部分调整方案及本级决算。 -/
def standingCommitteeRecessSubjectsCheck (necessaryAdjustmentToCoveredInstrument accountsForSameLevel : Bool) : Bool :=
  necessaryAdjustmentToCoveredInstrument || accountsForSameLevel

theorem standingCommitteeRecessSubjects (accountsForSameLevel : Bool) :
    standingCommitteeRecessSubjectsCheck true accountsForSameLevel = true := by
  simp [standingCommitteeRecessSubjectsCheck]

example : standingCommitteeRecessSubjectsCheck false true = true := by decide
example : standingCommitteeRecessSubjectsCheck false false = false := by decide
```

</details>

> 第二十条　市人民代表大会批准的计划、预算的决议和决议中同意的计划预算委员会的审查结果的报告应一并向社会公布。

[第 20 条 · 一并公布 · 查看 Lean 形式化](深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一并公布。批准计划、预算的决议与决议同意的审查结果报告应一并向社会公布。 -/
def jointPublicReleaseCheck (resolutionPublished approvedReviewReportPublished publishedTogether : Bool) : Bool :=
  resolutionPublished && approvedReviewReportPublished && publishedTogether

theorem jointPublicRelease  :
    jointPublicReleaseCheck true true true = true := by
  decide

example : jointPublicReleaseCheck true true true = true := by decide
example : jointPublicReleaseCheck true true false = false := by decide
```

</details>

> 第三十五条　本规定自2001年10月1日起施行。《深圳市人民代表大会审查和批准国民经济和社会发展计划及财政预算暂行规定》同时废止。

[第 35 条 · 施行起点 · 查看 Lean 形式化](深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。原文规定自2001年10月1日起施行并同时废止暂行规定。 -/
def budgetReviewProvisionStartCheck (yyyymmdd : Nat) : Bool :=
  decide (20011001 ≤ yyyymmdd)

theorem budgetReviewProvisionStart :
    budgetReviewProvisionStartCheck 20011001 = true ∧ budgetReviewProvisionStartCheck 20010930 = false := by decide

example : budgetReviewProvisionStartCheck 20011002 = true := by decide
example : budgetReviewProvisionStartCheck 20010930 = false := by decide
```

</details>

> 第三十六条　除特别指明外，本规定所称的计划是指国民经济和社会发展长期规划、五年计划、年度计划和政府投资项目计划。

[第 36 条 · 计划所指类别 · 查看 Lean 形式化](深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划所指类别。无特别指明时，计划包括长期规划、五年计划、年度计划和政府投资项目计划。 -/
inductive PlanCategory
  | longTerm | fiveYear | annual | publicInvestment | other

def article36DefaultPlan : PlanCategory → Bool
  | .longTerm | .fiveYear | .annual | .publicInvestment => true
  | .other => false

theorem includedPlanCategories :
    article36DefaultPlan .fiveYear = true ∧
    article36DefaultPlan .publicInvestment = true := by decide

example : article36DefaultPlan .annual = true := by decide
example : article36DefaultPlan .other = false := by decide
```

</details>

### [深圳市人民代表大会常务委员会任免国家机关工作人员条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba)

索引公布日 2022-12-08，施行日 2022-12-08。

> 第七条　[市人大常委会根据市监察委员会主任提名，任免市监察委员会副主任和委员。]{.mark}

[第 7 条 · 监督委员会人员的任免程序 · 查看 Lean 形式化](深圳市人民代表大会常务委员会任免国家机关工作人员条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督委员会人员的任免程序。市人大常委会根据市监察委员会主任提名，任免副主任和委员 -/
def supervisoryCommissionAppointment (municipalStandingCommittee nominatedBySupervisionDirector deputyDirector commissionMember : Bool) : Bool :=
  municipalStandingCommittee && nominatedBySupervisionDirector && (deputyDirector || commissionMember)

theorem supervisoryCommissionAppointmentBoundary :
    supervisoryCommissionAppointment true true true true = true ∧ supervisoryCommissionAppointment true false true true = false := by decide

example : supervisoryCommissionAppointment true true true true = true := by decide
example : supervisoryCommissionAppointment true false true true = false := by decide
```

</details>

> 第十七条　市人大常委会会议表决任免案前，市人大常委会组成人员认为有足以影响任免的问题，经主任会议决定，可以不付表决。
> 列入市人大常委会会议议程的任免案，在交付表决前，提案人要求撤回的，经主任会议同意，对该任免案的审议即行终止。

[第 17 条 · 付表决前的两类程序 · 查看 Lean 形式化](深圳市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 付表决前的两类程序。任免疑问与议程上案件的撤回分别须主任会议作出相应决定。 -/
def mayWithholdVote (beforeVote concern chairDecision : Bool) : Bool :=
  beforeVote && concern && chairDecision

def endsReview (onAgenda beforeSubmission withdrawalRequested approved : Bool) : Bool :=
  onAgenda && beforeSubmission && withdrawalRequested && approved

theorem requestAloneDoesNotEndReview (onAgenda beforeSubmission : Bool) :
    endsReview onAgenda beforeSubmission true false = false := by
  simp [endsReview]

example : endsReview true true true true = true := by decide
example : mayWithholdVote true true false = false := by decide
```

</details>

> 第二十四条　除下列职务以外，市人大常委会任命的国家机关工作人员，在市人民代表大会换届后，职务不作变动的，一般不需要提请重新任命：
> （一）市长提请决定任命的职务；
> （二）市人大常委会代表资格审查委员会主任委员、副主任委员、委员，市人大常委会各工作委员会委员。

[第 24 条 · 换届后职务未变动的一般规则 · 查看 Lean 形式化](深圳市人民代表大会常务委员会任免国家机关工作人员条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 换届后职务未变动的一般规则。排除市长提请决定任命的职务、代表资格审查委员会职务和常委会工作委员会委员。 -/
def generallyNoReappointment
    (appointedByCommittee afterTermChange unchanged mayoralNomination credentialsCommittee
      workingCommitteeMember : Bool) : Bool :=
  appointedByCommittee && afterTermChange && unchanged &&
    !(mayoralNomination || credentialsCommittee || workingCommitteeMember)

theorem mayoralNominationExcluded (a b c d e : Bool) :
    generallyNoReappointment a b c true d e = false := by
  simp [generallyNoReappointment]

example : generallyNoReappointment true true true false false false = true := by decide
example : generallyNoReappointment true true true false false true = false := by decide
```

</details>

> 第二十五条　市人大常委会任命的国家机关工作人员，因工作机构名称变更，职责范围没有变动的，不再重新任命，但是应当报市人大常委会备案。

[第 25 条 · 机构更名但职责范围不变 · 查看 Lean 形式化](深圳市人民代表大会常务委员会任免国家机关工作人员条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构更名但职责范围不变。适用时无需重新任命，仍须报常委会备案。 -/
def renameProcedure (appointedByCommittee institutionRenamed dutiesUnchanged : Bool) :
    Option (Bool × Bool) :=
  if appointedByCommittee && institutionRenamed && dutiesUnchanged then
    some (false, true)
  else none

theorem filingStillRequired :
    renameProcedure true true true = some (false, true) := by decide

example : renameProcedure true true true = some (false, true) := by decide
example : renameProcedure true true false = none := by decide
```

</details>

### [深圳市人民代表大会常务委员会关于代表议案办理规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387)

索引公布日 2004-08-16。

> 第四条　常务委员会主任会议（以下简称主任会议）领导、协调代表议案的督办工作。
> 常务委员会选举联络人事任免工作委员会是代表议案督办工作的办事部门，负责代表议案的登记、转交、联系等具体事务性工作。
> 具体督办工作由主任会议确定的专门委员会、工作委员会（以下简称督办部门）负责。

[第 4 条 · 登记、转交及联系 · 查看 Lean 形式化](深圳市人民代表大会常务委员会关于代表议案办理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记、转交及联系。由常务委员会选举联络人事任免工作委员会负责 -/
inductive MotionBody where
  | directorsMeeting | electionLiaisonAppointmentsCommittee | designatedSupervisionDepartment
  deriving DecidableEq

def handlesRegistrationTransferLiaison (body : MotionBody) : Prop :=
  body = .electionLiaisonAppointmentsCommittee

theorem directorsNotClericalOffice :
    ¬ handlesRegistrationTransferLiaison .directorsMeeting := by
  unfold handlesRegistrationTransferLiaison; decide

example : handlesRegistrationTransferLiaison .electionLiaisonAppointmentsCommittee := by
  rfl
example : ¬ handlesRegistrationTransferLiaison .designatedSupervisionDepartment := by
  unfold handlesRegistrationTransferLiaison; decide
```

</details>

> 第十条　市政府认为代表议案可以在六个月内办理完毕的，经主任会议同意，可以不提交办理方案，直接将办结报告提请常务委员会会议审议。

[第 10 条 · 直接提请审议办结报告 · 查看 Lean 形式化](深圳市人民代表大会常务委员会关于代表议案办理规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接提请审议办结报告。市政府认为六个月内办结且主任会议同意时可免交办理方案 -/
def maySubmitDirectReport (estimatedMonths : Nat) (consent : Bool) : Bool :=
  decide (estimatedMonths ≤ 6) && consent

theorem consentRequiredForDirectReport (months : Nat) :
    maySubmitDirectReport months false = false := by
  simp [maySubmitDirectReport]

example : maySubmitDirectReport 6 true = true := by decide
example : maySubmitDirectReport 7 true = false := by decide
```

</details>

> 第二十一条　本规定自公布之日起实行。

[第 21 条 · 公布日起实行 · 查看 Lean 形式化](深圳市人民代表大会常务委员会关于代表议案办理规定.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公布日起实行。以题录公布日为起点，按年月日编码比较 -/
def commencementDate : Nat := 20040816

def reachedCommencement (dateCode : Nat) : Bool :=
  decide (commencementDate ≤ dateCode)

theorem publicationDayIncluded : reachedCommencement 20040816 = true := by decide

example : reachedCommencement 20040816 = true := by decide
example : reachedCommencement 20040815 = false := by decide
```

</details>

### [深圳市人民代表大会常务委员会听证条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451)

索引公布日 2001-12-26。

> 第二条　常委会、市人民代表大会专门委员会（以下简称专门委员会）、常委会工作委员会（以下简称工作委员会）或者常委会特定问题调查委员会举行听证活动，适用本条例。
> 决定并组织听证会的常委会、专门委员会、工作委员会和特定问题调查委员会统称为听证机构。

[第 2 条 · 听证机构的共同条件 · 查看 Lean 形式化](深圳市人民代表大会常务委员会听证条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 听证机构的共同条件。法定主体决定并组织听证会时，属于本条例所称听证机构。 -/
def hearingBodyCriteriaCheck (isListedAuthority decidesHearing organizesHearing : Bool) : Bool :=
  isListedAuthority && decidesHearing && organizesHearing

theorem hearingBodyCriteria  :
    hearingBodyCriteriaCheck true true true = true := by
  decide

example : hearingBodyCriteriaCheck true true true = true := by decide
example : hearingBodyCriteriaCheck true true false = false := by decide
```

</details>

> 第十三条　有关组织和个人对确定的陈述人身份或者利害关系各方陈述人的人数有异议的，可以在听证会开始前向听证机构提出，由听证机构决定是否变更或者追加陈述人。

[第 13 条 · 提出异议的时点和事项 · 查看 Lean 形式化](深圳市人民代表大会常务委员会听证条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提出异议的时点和事项。有关组织个人可在听证开始前向听证机构提出陈述人身份或人数异议。 -/
def hearingObjectionSubmissionCheck (concernsPresenterIdentityOrNumber beforeHearingStarts submittedToHearingBody : Bool) : Bool :=
  concernsPresenterIdentityOrNumber && beforeHearingStarts && submittedToHearingBody

theorem hearingObjectionSubmission  :
    hearingObjectionSubmissionCheck true true true = true := by
  decide

example : hearingObjectionSubmissionCheck true true true = true := by decide
example : hearingObjectionSubmissionCheck true true false = false := by decide
```

</details>

### [深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4)

索引公布日 2007-08-15。

> 第三条　常务委员会选举联络人事任免工作委员会（以下简称选联任工委），是常务委员会代表工作的具体工作机构，负责代表工作的组织、协调、检查和落实，帮助代表解决执行代表职务中遇到的困难和问题。

[第 3 条 · 代表工作的具体职责 · 查看 Lean 形式化](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表工作的具体职责。选联任工委负责组织、协调、检查、落实并帮助解决代表履职困难。 -/
inductive RepresentativeDuty where
  | organize | coordinate | inspect | implement | assistRepresentatives | decideAppointment
  deriving DecidableEq

def liaisonDuties : List RepresentativeDuty :=
  [.organize, .coordinate, .inspect, .implement, .assistRepresentatives]

theorem assistanceAmongDuties : .assistRepresentatives ∈ liaisonDuties := by decide
example : .coordinate ∈ liaisonDuties := by decide
example : .decideAppointment ∉ liaisonDuties := by decide
```

</details>

> 第四条　市人民代表大会各专门委员会（以下简称专门委员会）、常务委员会各工作机构（以下简称工作机构）应当把为代表服务作为重要职责，由主任委员（主任）或者一名副主任委员（副主任）负责代表工作。

[第 4 条 · 专门委员会及工作机构的负责人员 · 查看 Lean 形式化](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门委员会及工作机构的负责人员。由主任委员或主任负责，亦可由一名副主任委员或副主任负责。 -/
def representativeWorkAssigned (chairResponsible : Bool) (deputiesResponsible : Nat) : Bool :=
  (chairResponsible && decide (deputiesResponsible = 0)) ||
    (!chairResponsible && decide (deputiesResponsible = 1))

theorem oneDeputyCanLead : representativeWorkAssigned false 1 = true := by decide
example : representativeWorkAssigned true 0 = true := by decide
example : representativeWorkAssigned false 2 = false := by decide
```

</details>

> 第五条　本规定所称的代表执行职务，是指代表出席人民代表大会会议或者列席常务委员会会议；常务委员会组成人员出席常务委员会会议；专门委员会组成人员出席专门委员会会议；代表参加市人民代表大会及其常务委员会、各专门委员会、各工作机构组织的执法检查、视察、调查等活动以及代表根据法律、法规进行的其他执行代表职务的活动。

[第 5 条 · 代表执行职务的范围 · 查看 Lean 形式化](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表执行职务的范围。会议参与依类别及资格判断，另含规定机关组织活动和其他依法履职活动。 -/
inductive RepresentativeActivity where
  | congressMeeting | observeStanding | attendStanding | specializedMeeting
  | organizedActivity | otherActivity

def countsAsRepresentativeWork
    (activity : RepresentativeActivity)
    (representative standingMember specializedMember organizedByListedBody otherwiseLawful : Bool) :
    Bool :=
  match activity with
  | .congressMeeting | .observeStanding => representative
  | .attendStanding => standingMember
  | .specializedMeeting => specializedMember
  | .organizedActivity => representative && organizedByListedBody
  | .otherActivity => representative && otherwiseLawful

theorem standingAttendanceRequiresMembership (r s o l : Bool) :
    countsAsRepresentativeWork .attendStanding r false s o l = false := by rfl
example : countsAsRepresentativeWork .observeStanding true false false false false = true := by decide
example : countsAsRepresentativeWork .organizedActivity true false false false false = false := by decide
```

</details>

> 第十八条　常务委员会要把组织代表学习和培训列入工作内容，定期举行报告会、法制讲座，组织代表学习法律、法规和执行代表职务的专业知识，提高代表的综合素质和执行代表职务的能力。

[第 18 条 · 人大常委会组织学习培训职责 · 查看 Lean 形式化](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人大常委会组织学习培训职责。将代表学习列入工作，定期报告会和法制讲座、组织学习履职知识 -/
def deputyEducationDuty (standingCommittee inWorkProgram regularTraining legalAndProfessionalKnowledge : Bool) : Bool :=
  standingCommittee && inWorkProgram && regularTraining && legalAndProfessionalKnowledge

theorem deputyEducationDutyBoundary :
    deputyEducationDuty true true true true = true ∧ deputyEducationDuty true true true false = false := by decide

example : deputyEducationDuty true true true true = true := by decide
example : deputyEducationDuty true true true false = false := by decide
```

</details>

> 第二十二条　常务委员会为代表提供专用信封和信笺，设立代表"专线电话"，建立代表室，为代表履行职责提供方便。

[第 22 条 · 履职便利责任 · 查看 Lean 形式化](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职便利责任。常委会向代表提供专用信封信笺、专线电话和代表室 -/
def deputyDutySupport (standingCommittee servingDeputies dedicatedCorrespondenceMaterials dedicatedTelephone deputyOffice : Bool) : Bool :=
  standingCommittee && servingDeputies && dedicatedCorrespondenceMaterials && dedicatedTelephone && deputyOffice

theorem deputyDutySupportBoundary :
    deputyDutySupport true true true true true = true ∧ deputyDutySupport true true true true false = false := by decide

example : deputyDutySupport true true true true true = true := by decide
example : deputyDutySupport true true true true false = false := by decide
```

</details>

### [深圳市停车场规划建设和机动车停放管理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455)

国家库镜像公布日 2019-08-22，施行日 2019-08-22。

> 第三十条　市公安交管部门应当根据道路临时停放方案，设置机动车道路临时停放路段。
> 为保障道路机动车正常行驶，市公安交管部门应当对临时停放路段每年至少评估一次，并根据道路交通状况、周边停车场增设情况，减少已有的道路临时停车位或者提出增加道路临时停车位的建议。
> 道路临时停放路段在交通繁忙时应当禁止停放机动车。

[第 30 条 · 临时停放路段评估 · 查看 Lean 形式化](深圳市停车场规划建设和机动车停放管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

> 第三十六条　查处机动车道路临时停放的违法行为由市公安交管部门的交通警察负责执行。

[第 36 条 · 道路临时停车违法查处 · 查看 Lean 形式化](深圳市停车场规划建设和机动车停放管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路临时停车违法查处。市公安交管部门交通警察负责机动车道路临时停放违法行为的查处 -/
def roadTemporaryParkingEnforcement (municipalTrafficPolice motorVehicle temporaryRoadParkingViolation : Bool) : Bool :=
  municipalTrafficPolice && motorVehicle && temporaryRoadParkingViolation

theorem roadTemporaryParkingEnforcementBoundary :
    roadTemporaryParkingEnforcement true true true = true ∧ roadTemporaryParkingEnforcement true true false = false := by decide

example : roadTemporaryParkingEnforcement true true true = true := by decide
example : roadTemporaryParkingEnforcement true true false = false := by decide
```

</details>

> 第四十二条　对住宅区停车场及其管理单位的管理和机动车的停放管理，除本章另有规定之外，按照本条例第三章、第四章的有关规定执行。

[第 42 条 · 住宅区停车场的章际适用 · 查看 Lean 形式化](深圳市停车场规划建设和机动车停放管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区停车场的章际适用。住宅区停车场及管理单位、机动车停放管理原则上按第三四章，本章另有规定从其规定 -/
def residentialParkingRulesReferral (residentialParkingManagement chapterSpecificProvision : Bool) : Bool :=
  residentialParkingManagement && !chapterSpecificProvision

theorem residentialParkingRulesReferralBoundary :
    residentialParkingRulesReferral true false = true ∧ residentialParkingRulesReferral true true = false := by decide

example : residentialParkingRulesReferral true false = true := by decide
example : residentialParkingRulesReferral true true = false := by decide
```

</details>

### [深圳市公用事业特许经营条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37)

索引公布日 2005-12-29。

> 第七条　特许经营权的授权主体是市政府。

[第 7 条 · 特许经营权授权主体 · 查看 Lean 形式化](深圳市公用事业特许经营条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特许经营权授权主体。特许经营权由市政府授权。 -/
inductive Article7Grantor where
  | municipalGovernment | regulator | operator
def isConcessionGrantor : Article7Grantor → Bool
  | .municipalGovernment => true
  | .regulator | .operator => false
theorem regulatorIsNotGrantor : isConcessionGrantor .regulator = false := by decide
example : isConcessionGrantor .municipalGovernment = true := by decide
example : isConcessionGrantor .operator = false := by decide
```

</details>

> 第三十四条　市政府因公共利益需要可以依法征用公用设施或者指令经营者承担公益服务，经营者应当予以配合，市政府应当给予经营者合理补偿。

[第 34 条 · 公共利益下的配合和补偿 · 查看 Lean 形式化](深圳市公用事业特许经营条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共利益下的配合和补偿。市政府因公共利益依法征用公用设施或指令公益服务时，经营者应配合且市政府应合理补偿。 -/
def dutiesAfterPublicInterestMeasure
    (publicInterest lawful requisition serviceOrder : Bool) : Bool × Bool :=
  let triggered := publicInterest && lawful && (requisition || serviceOrder)
  (triggered, triggered)
theorem lawfulServiceOrderTriggersDuties :
    dutiesAfterPublicInterestMeasure true true false true = (true, true) := by decide
example : dutiesAfterPublicInterestMeasure true true true false = (true, true) := by decide
example : dutiesAfterPublicInterestMeasure false true true true = (false, false) := by decide
```

</details>

> 第四十九条　监管部门对经营者进行监督管理，履行下列职责；
> （一）组织制定公共产品和服务质量标准；
> （二）监督经营者履行授权书和特许经营协议规定的义务；
> （三）受理公众对经营者的投诉；
> （四）依法查处经营者的违法行为；
> （五）对经营者的五年及年度经营计划提出意见和建议，并监督实施；
> （六）监督检查经营者提供的公共产品和服务质量；
> （七）协助价格主管部门制定价格方案；
> （八）审查经营者的年度报告；
> （九）向市政府提交对经营者的年度监督检查报告；
> （十）紧急情况时组织临时接管公用事业经营；
> （十一）法律、法规规定的其他职责。

[第 49 条 · 监管部门职责与年度监管报告 · 查看 Lean 形式化](深圳市公用事业特许经营条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管部门职责与年度监管报告。监管部门按列举事项及其他法定职责监督管理经营者，第十项以紧急情况为条件。 -/
inductive Article49Responsibility where
  | organizeQualityStandards
  | overseeAuthorizationAndAgreement
  | receivePublicComplaints
  | handleViolations
  | adviseAndOverseeOperatingPlans
  | inspectProductAndServiceQuality
  | assistWithPricePlans
  | reviewOperatorAnnualReports
  | submitAnnualInspectionReport
  | organizeTemporaryTakeover
  | otherDuty
def isAssignedArticle49Responsibility
    (duty : Article49Responsibility) (emergency legallyAssigned : Bool) : Bool :=
  match duty with
  | .organizeTemporaryTakeover => emergency
  | .otherDuty => legallyAssigned
  | .organizeQualityStandards | .overseeAuthorizationAndAgreement | .receivePublicComplaints |
    .handleViolations | .adviseAndOverseeOperatingPlans | .inspectProductAndServiceQuality |
    .assistWithPricePlans | .reviewOperatorAnnualReports | .submitAnnualInspectionReport => true
example : isAssignedArticle49Responsibility .receivePublicComplaints false false = true := by decide
example : isAssignedArticle49Responsibility .organizeTemporaryTakeover false true = false := by decide

inductive Article49AnnualReport where
  | operatorReport | regulatorInspectionReport
def fulfillsAnnualInspectionSubmission
    (report : Article49AnnualReport) (toMunicipalGovernment : Bool) : Bool :=
  match report with
  | .regulatorInspectionReport => toMunicipalGovernment
  | .operatorReport => false
theorem operatorReportDoesNotFulfillRegulatorDuty (toMunicipalGovernment : Bool) :
    fulfillsAnnualInspectionSubmission .operatorReport toMunicipalGovernment = false := by
  cases toMunicipalGovernment <;> decide
example : fulfillsAnnualInspectionSubmission .regulatorInspectionReport true = true := by decide
example : fulfillsAnnualInspectionSubmission .regulatorInspectionReport false = false := by decide
```

</details>

### [深圳市养犬管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661)

索引公布日 2018-10-29，施行日 2018-10-29。

> 第二条　本市行政区域内养犬登记、免疫检疫、户外活动及其他管理，适用本条例。
> 军用、警用犬只以及动物园、专业表演团体、科研机构等单位因工作需要饲养犬只的管理不适用本条例。

[第 2 条 · 管理的地域范围及犬只例外 · 查看 Lean 形式化](深圳市养犬管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理的地域范围及犬只例外。本市行政区域内养犬管理适用条例，军警用犬及列明单位因工作需要饲养的犬只除外 -/
def shenzhenDogRegulatoryScope (withinShenzhen dogManagement militaryOrPoliceDog listedInstitution workRelatedKeeping : Bool) : Bool :=
  withinShenzhen && dogManagement && !militaryOrPoliceDog && !(listedInstitution && workRelatedKeeping)

theorem shenzhenDogRegulatoryScopeBoundary :
    shenzhenDogRegulatoryScope true true false true false = true ∧ shenzhenDogRegulatoryScope true true true true false = false := by decide

example : shenzhenDogRegulatoryScope true true false true false = true := by decide
example : shenzhenDogRegulatoryScope true true true true false = false := by decide
```

</details>

> 第二十二条　发生狂犬病疫情的，市、区人民政府应当根据疫情划定疫点、疫区，并依法采取紧急灭犬等防治措施，养犬人应当予以配合。
> 4.  户外活动及其他管理

[第 22 条 · 疫情发生时的属地政府责任与配合 · 查看 Lean 形式化](深圳市养犬管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫情发生时的属地政府责任与配合。疫情发生时市区政府依法作出疫点疫区划定，养犬人须配合依法采取的措施 -/
def rabiesOutbreakGovernmentDuty (rabiesOutbreak municipalOrDistrictGovernment keeperSubjectToLawfulMeasure : Bool) : Bool :=
  rabiesOutbreak && (municipalOrDistrictGovernment || keeperSubjectToLawfulMeasure)

theorem rabiesOutbreakGovernmentDutyBoundary :
    rabiesOutbreakGovernmentDuty true true true = true ∧ rabiesOutbreakGovernmentDuty false true true = false := by decide

example : rabiesOutbreakGovernmentDuty true true true = true := by decide
example : rabiesOutbreakGovernmentDuty false true true = false := by decide
```

</details>

> 第三十三条　违反本条例第八条规定，未经登记擅自养犬的，由区主管部门责令限期办理登记，每只处以五百元罚款；逾期未补办登记的，每只处以二千元罚款，并可没收犬只。

[第 33 条 · 未经登记养犬的分阶段处分 · 查看 Lean 形式化](深圳市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经登记养犬的分阶段处分。按每只犬计算罚款，逾期未补办时提高罚款并可没收。 -/
def unregisteredDogFine (dogs : Nat) (pastDeadlineWithoutRegistration : Bool) : Nat :=
  dogs * (if pastDeadlineWithoutRegistration then 2000 else 500)

def confiscationPermitted (pastDeadlineWithoutRegistration : Bool) : Bool :=
  pastDeadlineWithoutRegistration

theorem lateFineFourfold (dogs : Nat) :
    unregisteredDogFine dogs true = unregisteredDogFine dogs false * 4 := by
  simp [unregisteredDogFine, Nat.mul_assoc]

example : unregisteredDogFine 2 false = 1000 := by decide
example : unregisteredDogFine 2 true ≠ 1000 ∧ confiscationPermitted true = true := by decide
```

</details>

> 第三十四条　违反本条例第九条规定，饲养烈性犬的，由区主管部门处以五千元罚款，并没收犬只。

[第 34 条 · 违反第九条饲养烈性犬 · 查看 Lean 形式化](深圳市养犬管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第九条饲养烈性犬。区主管部门处五千元罚款并没收。 -/
def prohibitedDogSanction (articleNineViolation : Bool) : Option (Nat × Bool) :=
  if articleNineViolation then some (5000, true) else none

theorem fineAndConfiscationTogether :
    prohibitedDogSanction true = some (5000, true) := by decide

example : (prohibitedDogSanction true).map Prod.fst = some 5000 := by decide
example : prohibitedDogSanction false = none := by decide
```

</details>

> 第三十五条　违反本条例第十三条、第十四条、第十五条规定，逾期未办理变更、转让登记或者补办登记的，由区主管部门限期改正，并处以二百元罚款；逾期未改正的，处以五百元罚款。

[第 35 条 · 逾期办理变更、转让或补办登记 · 查看 Lean 形式化](深圳市养犬管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期办理变更、转让或补办登记。首次责令限期改正并处二百元罚款，逾期未改正处五百元罚款。 -/
def overdueRegistrationFine (overdueRegistration missedCorrectionDeadline : Bool) :
    Option Nat :=
  if overdueRegistration then
    some (if missedCorrectionDeadline then 500 else 200)
  else none

theorem missedCorrectionFineHigher :
    (overdueRegistrationFine true false).getD 0 <
      (overdueRegistrationFine true true).getD 0 := by decide

example : overdueRegistrationFine true true = some 500 := by decide
example : overdueRegistrationFine false false = none := by decide
```

</details>

### [深圳市员工工资支付条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9)

索引公布日 2025-12-05，施行日 2025-12-05。

> 第十七条　用人单位以周、日、小时支付员工工资的，其工资折算按照每日工作八小时、每周工作四十小时、每月平均工作21.75日计算。

[第 17 条 · 周、日、小时工资折算基准 · 查看 Lean 形式化](深圳市员工工资支付条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 周、日、小时工资折算基准。按每日八小时、每周四十小时及月均二十一点七五日折算。 -/
def conversionDailyHours : Nat := 8
def conversionWeeklyHours : Nat := 40
def conversionMonthlyHundredthsOfDay : Nat := 2175

theorem weeklyHoursFiveDailyUnits :
    conversionWeeklyHours = 5 * conversionDailyHours := by decide

example : conversionMonthlyHundredthsOfDay = 2175 := by decide
example : conversionDailyHours ≠ conversionWeeklyHours := by decide
```

</details>

> 第十九条　实行综合计算工时工作制的员工，在综合计算工时周期内，员工实际工作时间达到正常工作时间后，用人单位安排员工工作的，视为延长工作时间，按照不低于员工本人正常工作时间工资的百分之一百五十支付员工加班工资。
> 用人单位安排实行综合计算工时工作制的员工在法定休假节日工作的，按照不低于员工本人正常工作时间工资的百分之三百支付员工加班工资。

[第 19 条 · 综合计算工时下的加班工资 · 查看 Lean 形式化](深圳市员工工资支付条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合计算工时下的加班工资。按安排工作的时间是否达到周期正常工时和是否为法定休假节日判断相应最低比例。 -/
def comprehensiveOvertimePercent
    (employerAssigned statutoryHoliday normalHoursReached : Bool) : Option Nat :=
  if employerAssigned then
    if statutoryHoliday then some 300
    else if normalHoursReached then some 150 else none
  else none

theorem holidayRateIndependentOfHours (reached : Bool) :
    comprehensiveOvertimePercent true true reached = some 300 := by rfl

example : comprehensiveOvertimePercent true false true = some 150 := by decide
example : comprehensiveOvertimePercent true false false = none := by decide
```

</details>

> 第二十条　用人单位安排实行不定时工作制的员工在法定休假节日工作的，按照不低于员工本人正常工作时间工资的百分之三百支付员工加班工资。

[第 20 条 · 不定时工作制的法定休假节日工资 · 查看 Lean 形式化](深圳市员工工资支付条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不定时工作制的法定休假节日工资。适用不定时工作制且用人单位安排法定休假节日工作的最低比例为百分之三百。 -/
def irregularHolidayPercent (irregular employerAssigned statutoryHoliday : Bool) : Option Nat :=
  if irregular && employerAssigned && statutoryHoliday then some 300 else none

theorem nonHolidayOutsideRule (irregular employerAssigned : Bool) :
    irregularHolidayPercent irregular employerAssigned false = none := by
  simp [irregularHolidayPercent]

example : irregularHolidayPercent true true true = some 300 := by decide
example : irregularHolidayPercent true false true = none := by decide
```

</details>

> 第三十七条　全日制就业劳动者最低工资以月最低工资为基本形式，非全日制就业劳动者最低工资以小时最低工资为基本形式。

[第 37 条 · 就业类型与最低工资单位 · 查看 Lean 形式化](深圳市员工工资支付条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就业类型与最低工资单位。全日制最低工资基本形式为月，非全日制为小时 -/
def minimumWageOrdinaryUnit (fullTimeEmployment monthlyMinimum partTimeEmployment hourlyMinimum : Bool) : Bool :=
  (fullTimeEmployment && monthlyMinimum) || (partTimeEmployment && hourlyMinimum)

theorem minimumWageOrdinaryUnitBoundary :
    minimumWageOrdinaryUnit true true true true = true ∧ minimumWageOrdinaryUnit true false true false = false := by decide

example : minimumWageOrdinaryUnit true true true true = true := by decide
example : minimumWageOrdinaryUnit true false true false = false := by decide
```

</details>

> 第四十三条　各级工会组织依法对用人单位的工资支付行为进行监督，对用人单位的违法行为有权制止并可以要求人力资源主管部门处理用人单位的违法行为。

[第 43 条 · 工会对违法工资支付的制止和请求处理 · 查看 Lean 形式化](深圳市员工工资支付条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会对违法工资支付的制止和请求处理。工会依法监督支付，对违法支付有权制止并请人力资源主管部门处理 -/
def tradeUnionWageEnforcementRequest (tradeUnion employerWagePayment unlawfulPayment : Bool) : Bool :=
  tradeUnion && employerWagePayment && unlawfulPayment

theorem tradeUnionWageEnforcementRequestBoundary :
    tradeUnionWageEnforcementRequest true true true = true ∧ tradeUnionWageEnforcementRequest true true false = false := by decide

example : tradeUnionWageEnforcementRequest true true true = true := by decide
example : tradeUnionWageEnforcementRequest true true false = false := by decide
```

</details>

### [深圳市学校安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7)

索引公布日 2014-12-31。

> 第十五条　学校周边区域在国家规定的安全距离内禁止建设、设置、放置有毒、有害、易燃、易爆、高压电以及其他危险设施、设备、物品。
> 学校周边区域废水、废气、工业固体废物、各类噪音、放射性物质等污染物的排放应当符合国家和地方标准。

[第 15 条 · 学校周边污染物排放标准（第二款） · 查看 Lean 形式化](深圳市学校安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校周边污染物排放标准（第二款）。学校周边污染物的排放须同时符合国家和地方标准。 -/
def schoolVicinityDischargeCompliant (nationalStandard localStandard : Bool) : Bool :=
  nationalStandard && localStandard

theorem national_standard_alone_is_insufficient :
    schoolVicinityDischargeCompliant true false = false := by decide

example : schoolVicinityDischargeCompliant true true = true := by decide
example : schoolVicinityDischargeCompliant false true = false := by decide
```

</details>

> 第四十六条　市教育部门应当统一制定教学实验安全操作规程。学校应当将教学实验安全操作规程张贴在实验室显著位置。
> 实验课教师应当在课前向学生说明操作规程和注意事项，并指导学生安全操作。学生在实验过程中应当遵守操作规程。

[第 46 条 · 教学实验规程的制定、张贴和遵守义务 · 查看 Lean 形式化](深圳市学校安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教学实验规程的制定、张贴和遵守义务。市教育部门统一制定规程，学校在实验室显著位置张贴，教师课前说明规程和注意事项并指导，学生在实验中遵守规程。 -/
structure ExperimentRuleDuties where
  cityIssuedUniformRules : Bool
  schoolPostedProminentlyInLab : Bool
  teacherExplainedRulesAndPrecautionsBeforeClass : Bool
  teacherProvidedSafetyGuidance : Bool
  studentsFollowedRulesDuringExperiment : Bool

def experimentRuleDutiesMet (duties : ExperimentRuleDuties) : Bool :=
  duties.cityIssuedUniformRules && duties.schoolPostedProminentlyInLab &&
    duties.teacherExplainedRulesAndPrecautionsBeforeClass &&
    duties.teacherProvidedSafetyGuidance && duties.studentsFollowedRulesDuringExperiment

theorem posting_in_a_prominent_location_is_required :
    experimentRuleDutiesMet ⟨true, false, true, true, true⟩ = false := by decide

example : experimentRuleDutiesMet ⟨true, true, true, true, true⟩ = true := by decide
example : experimentRuleDutiesMet ⟨true, true, false, true, true⟩ = false := by decide
```

</details>

> 第五十二条　气象灾害预警信号在学生上学或者放学途中生效的，校车驾驶员和随车照管人员应当将学生接载到学校暂避，但路面交通或者沿途安全情况不允许的，应当就近寻找安全场所暂避，并负责保护。

[第 52 条 · 学生通学途中气象预警的暂避地点及保护责任 · 查看 Lean 形式化](深圳市学校安全管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生通学途中气象预警的暂避地点及保护责任。驾驶员和随车照管人员在交通及沿途安全条件允许时接载学生到校暂避，否则就近寻找安全场所暂避并负责保护。 -/
inductive WeatherShelterDuty where
  | inapplicable | takeStudentsToSchool | findNearbySafePlaceAndProtect
  deriving DecidableEq

def weatherShelterDuty
    (warningTakesEffectOnSchoolTrip trafficAllows routeIsSafe : Bool) : WeatherShelterDuty :=
  if warningTakesEffectOnSchoolTrip then
    if trafficAllows && routeIsSafe then .takeStudentsToSchool
    else .findNearbySafePlaceAndProtect
  else .inapplicable

theorem unsafe_trip_requires_nearby_shelter_and_protection :
    weatherShelterDuty true true false = .findNearbySafePlaceAndProtect := by decide

example : weatherShelterDuty true true true = .takeStudentsToSchool := by decide
example : weatherShelterDuty true false true = .findNearbySafePlaceAndProtect := by decide
example : weatherShelterDuty false false false = .inapplicable := by decide
```

</details>

### [深圳市安全管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1)

索引公布日 2020-07-06，施行日 2020-07-06。

> 第二十六条　矿山、交通运输、建筑施工、危险化学品等行业的生产经营单位应当按照国家和广东省规定的标准，提取安全费用，专户储存，专项用于安全生产。

[第 26 条 · 重点行业安全费用管理 · 查看 Lean 形式化](深圳市安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点行业安全费用管理。安全费用应按国家和广东省规定标准提取，专户储存并专项用于安全生产。 -/
def Article26Rule (extractedToStandard dedicatedAccount dedicatedUse : Bool) : Bool :=
  extractedToStandard && dedicatedAccount && dedicatedUse

theorem article26_required : Article26Rule true true true = true := rfl

example : Article26Rule true true true = true := rfl
example : Article26Rule true false true = false := rfl
```

</details>

> 第三十八条　文体娱乐场所禁止燃放烟花、爆竹，禁止使用火炮。但是经市人民政府批准的除外。

[第 38 条 · 文体娱乐场所烟花爆竹行政例外 · 查看 Lean 形式化](深圳市安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文体娱乐场所烟花爆竹行政例外。对文体娱乐场所燃放烟花爆竹，市人民政府批准构成本条例所列禁止的例外。 -/
def Article38Rule (entertainmentVenue municipalApproval : Bool) : Bool :=
  entertainmentVenue && municipalApproval

theorem article38_required : Article38Rule true true = true := rfl

example : Article38Rule true true = true := rfl
example : Article38Rule true false = false := rfl
```

</details>

> 第三十九条　举办焰火晚会以及其他大型烟花爆竹燃放活动，主办单位应当向市公安机关提出申请。
> 焰火晚会以及其他大型烟花爆竹燃放活动燃放作业单位和作业人员，应当按照焰火燃放安全规程和经许可的燃放作业方案进行燃放作业。
> 对危险等级较高的焰火晚会以及其他大型烟花爆竹燃放活动，公安机关应当加强监督检查。

[第 39 条 · 大型燃放活动申请义务 · 查看 Lean 形式化](深圳市安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型燃放活动申请义务。举办焰火晚会或其他大型烟花爆竹燃放活动，由主办单位向市公安机关提出申请。 -/
def Article39Rule (organizer fireworksShow otherLargeEvent : Bool) : Bool :=
  organizer && (fireworksShow || otherLargeEvent)

theorem article39_required : Article39Rule true false true = true := rfl

example : Article39Rule true false true = true := rfl
example : Article39Rule false true true = false := rfl
```

</details>

### [深圳市实施《中华人民共和国人民调解法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b)

索引公布日 2012-02-20。

> 第二十条　本办法所称的区，含光明、坪山、龙华、大鹏新区等管理区。

[第 20 条 · 办法所称区的外延 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民调解法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办法所称区的外延。本办法所称区包括光明、坪山、龙华和大鹏新区等管理区。 -/
inductive MediationArea where
  | district | guangming | pingshan | longhua | dapeng | other
  deriving DecidableEq

def countsAsDistrict (area : MediationArea) (otherManagementArea : Bool) : Bool :=
  match area with
  | .other => otherManagementArea
  | _ => true

theorem listed_management_areas_count_as_districts :
    countsAsDistrict .guangming false = true ∧
    countsAsDistrict .pingshan false = true ∧
    countsAsDistrict .longhua false = true ∧
    countsAsDistrict .dapeng false = true := by decide

example : countsAsDistrict .other true = true := by decide
example : countsAsDistrict .other false = false := by decide
```

</details>

### [深圳市实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2)

索引公布日 2021-12-07，施行日 2021-12-07。

> 第一条　为了实施《中华人民共和国人民防空法》，结合本市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。制定依据于实施上位法并结合本市实际两项。 -/
def localImplementationCheck (implementsNationalLaw considersLocalConditions : Bool) : Bool :=
  implementsNationalLaw && considersLocalConditions

theorem localImplementation  :
    localImplementationCheck true true = true := by
  decide

example : localImplementationCheck true true = true := by decide
example : localImplementationCheck true false = false := by decide
```

</details>

> 第三条　人民防空工作应当遵循长期准备、重点建设、平战结合、防空防灾防恐一体化的原则，并与经济社会发展、城市建设和防灾救灾及处置突发事件应急要求相协调。

[第 3 条 · 与经济社会发展及城市建设相协调 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与经济社会发展及城市建设相协调。开展相关工作时须与经济社会发展和城市建设相协调。 -/
def article3DevelopmentCoordination (economicSocialAligned cityConstructionAligned : Bool) : Bool :=
  economicSocialAligned && cityConstructionAligned

theorem coordinationWithCityDevelopment (cityConstructionAligned : Bool) :
    article3DevelopmentCoordination true cityConstructionAligned = cityConstructionAligned := by
  simp [article3DevelopmentCoordination]

example : article3DevelopmentCoordination true true = true := by decide
example : article3DevelopmentCoordination true false = false := by decide
```

</details>

> 第四条　市、区人民政府和同级军事机关领导本行政区域人民防空工作。
> 市、区人民防空主管部门管理本行政区域内的人民防空工作。
> 市、区发展改革、财政、规划和自然资源、住房建设等有关部门，应当在各自职责范围内，做好人民防空工作。
> 街道办事处和依法确定的重点防护目标单位应当在人民防空主管部门指导下，指定机构和人员按照有关规定做好人民防空工作。

[第 4 条 · 街道办行政安排 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道办行政安排。街道办事处应由主管部门指导，同时指定机构和人员。 -/
def streetOfficeAssignmentCheck (underDepartmentGuidance officeAssigned personAssigned : Bool) : Bool :=
  underDepartmentGuidance && officeAssigned && personAssigned

theorem streetOfficeAssignment  :
    streetOfficeAssignmentCheck true true true = true := by
  decide

example : streetOfficeAssignmentCheck true true true = true := by decide
example : streetOfficeAssignmentCheck true true false = false := by decide
```

</details>

> 第五条　市、区人民政府应当会同同级军事机关建立军政联席会议制度，协调解决人民防空和防灾工作中的重大问题。

[第 5 条 · 联席会议制度 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联席会议制度。市区人民政府会同同级军事机关建立联席会议制度。 -/
def jointMeetingSystemCheck (governmentParticipates sameLevelMilitaryParticipates meetingSystemEstablished : Bool) : Bool :=
  governmentParticipates && sameLevelMilitaryParticipates && meetingSystemEstablished

theorem jointMeetingSystem  :
    jointMeetingSystemCheck true true true = true := by
  decide

example : jointMeetingSystemCheck true true true = true := by decide
example : jointMeetingSystemCheck true true false = false := by decide
```

</details>

> 第七条　地下空间的开发利用，应当考虑人民防空要求，兼顾人民防空功能。
> 市规划和自然资源部门在组织编制地下空间开发利用规划时，应当征求市人民防空主管部门的意见，保证地下空间利用与人民防空建设相协调。

[第 7 条 · 规划征求意见 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划征求意见。市规划和自然资源部门编制有关规划时应征求市主管部门意见。 -/
def planningConsultationCheck (municipalPlanningDepartmentPrepares municipalCivilDefenseDepartmentConsulted : Bool) : Bool :=
  municipalPlanningDepartmentPrepares && municipalCivilDefenseDepartmentConsulted

theorem planningConsultation  :
    planningConsultationCheck true true = true := by
  decide

example : planningConsultationCheck true true = true := by decide
example : planningConsultationCheck true false = false := by decide
```

</details>

> 第八条　人民防空经费由政府和社会共同负担。
> 下列人民防空经费，由市、区人民政府负担，并列入本级财政预算：
> （一）公用人民防空工程、指挥工程、疏散干道以及人民防空工程的公共连通道等工程建设、维护管理经费；
> （二）人民防空通信、警报、信息化设施建设与维护管理经费；
> （三）人民防空重大演习及专业队伍演练补助经费；
> （四）人民防空宣传教育经费；
> （五）法律、法规规定的其他经费。
> 下列人民防空经费由有关单位负担：
> （一）结合民用建筑修建防空地下室的经费或者易地建设费、按照人民防空要求进行设防的地下工程和地下空间开发项目的经费，由建设单位负担；
> （二）人民防空工程日常维护管理经费，由使用单位负担；
> （三）人民防空专业队伍训练及装备经费，由组建单位负担；
> （四）法律、法规规定的其他经费。
> 前款第一项所称民用建筑，是指除工业生产厂房及其配套设施以外的所有非生产性建筑。

[第 8 条 · 宣传教育经费 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育经费。宣传教育经费由市区人民政府负担，列入本级预算。 -/
def educationExpenseBudgetCheck (borneByGovernment includedInSameLevelBudget : Bool) : Bool :=
  borneByGovernment && includedInSameLevelBudget

theorem educationExpenseBudget  :
    educationExpenseBudgetCheck true true = true := by
  decide

example : educationExpenseBudgetCheck true true = true := by decide
example : educationExpenseBudgetCheck true false = false := by decide
```

</details>

> 第九条　人民防空建设项目属于国防工程和社会公益项目。鼓励、支持单位和个人投资建设人民防空工程及其附属工程和配套设施。建设、维护、管理及开发利用人民防空工程，有关部门应当依照有关规定，在税收、用地、用电、用水等方面给予优惠。
> 对超过应建面积标准修建防空地下室的建设单位，给予适当奖励。
> 人民防空建设的具体优惠政策和奖励措施，由市人民政府另行制定。

[第 9 条 · 优惠奖励制定机关 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优惠奖励制定机关。市政府另行制定具体优惠政策和奖励措施。 -/
def municipalIncentivesCheck (municipalGovernmentAdopts preferentialPoliciesSpecified rewardMeasuresSpecified : Bool) : Bool :=
  municipalGovernmentAdopts && preferentialPoliciesSpecified && rewardMeasuresSpecified

theorem municipalIncentives  :
    municipalIncentivesCheck true true true = true := by
  decide

example : municipalIncentivesCheck true true true = true := by decide
example : municipalIncentivesCheck true true false = false := by decide
```

</details>

> 第十一条　市、区人民政府应当制定人民防空信息化建设规划，并纳入市、区信息化建设总体规划，按照国家统一标准，建设人民防空信息系统和信息数据库。各相关部门的信息实行资源共享、互联互通。
> 金融、信息、通信、教育、科研等单位应当将重要信息库或者数据库纳入重点防护目标管理，并按照市人民防空主管部门的要求，进行灾害备份工作。

[第 11 条 · 规划纳入关系 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划纳入关系。市区政府制定的信息化建设规划应纳入本级总体规划。 -/
def informationPlanIncorporationCheck (governmentMakesPlan includedInSameLevelOverallPlan : Bool) : Bool :=
  governmentMakesPlan && includedInSameLevelOverallPlan

theorem informationPlanIncorporation  :
    informationPlanIncorporationCheck true true = true := by
  decide

example : informationPlanIncorporationCheck true true = true := by decide
example : informationPlanIncorporationCheck true false = false := by decide
```

</details>

> 第十三条　地下交通干线和供水、排水、供电、供气、通信等地下管道的共同沟等地下工程以及地下空间开发利用项目的建设，应当符合人民防空相关规范的要求。

[第 13 条 · 地下空间开发利用项目的规范适用 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下空间开发利用项目的规范适用。地下空间开发利用项目建设须符合本条所指规范。 -/
def article13ScopeCompliance (isUndergroundDevelopment compliantWithApplicableStandards : Bool) : Bool :=
  !isUndergroundDevelopment || compliantWithApplicableStandards

theorem undergroundDevelopmentStandardDuty (compliant : Bool) :
    article13ScopeCompliance true compliant = compliant := by
  simp [article13ScopeCompliance]

example : article13ScopeCompliance true true = true := by decide
example : article13ScopeCompliance true false = false := by decide
```

</details>

> 第十四条　市、区人民政府应当会同本级军事机关组织拟订本行政区域防空袭方案及实施计划，经上级人民政府和军事机关批准后实施。

[第 14 条 · 批准程序 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准程序。拟订方案和计划后应经上级人民政府和军事机关批准方可实施。 -/
def approvalPrerequisitesCheck (higherGovernmentApproved higherMilitaryAuthorityApproved : Bool) : Bool :=
  higherGovernmentApproved && higherMilitaryAuthorityApproved

theorem approvalPrerequisites  :
    approvalPrerequisitesCheck true true = true := by
  decide

example : approvalPrerequisitesCheck true true = true := by decide
example : approvalPrerequisitesCheck true false = false := by decide
```

</details>

> 第十五条　人民防空工程包括下列工程：
> （一）公用人民防空工程、指挥工程、疏散干道以及人民防空工程的公共连通道等工程；
> （二）工业和信息化、公安、民政、生态环境、住房建设、交通运输、卫生健康、医疗保障、城管和综合执法、通信、供电等部门和单位按照人民防空工程建设规划，结合地面建筑修建或者单独修建的医疗救护、专业队掩蔽、配套工程等专用人民防空工程；
> （三）防空地下室、单位自行修建的本单位人员与物资掩蔽工程；
> （四）按照人民防空要求进行设防的地下工程和地下空间开发项目。

[第 15 条 · 公用工程的法律分类 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公用工程的法律分类。公用人民防空工程属于本办法所指人民防空工程。 -/
inductive Article15Category
  | publicWorks
  | outsideListedCategories

def article15PublicWorksCoverage : Article15Category → Bool
  | .publicWorks => true
  | .outsideListedCategories => false

theorem publicWorksCategory :
    article15PublicWorksCoverage .publicWorks = true := by decide

example : article15PublicWorksCoverage .publicWorks = true := by decide
example : article15PublicWorksCoverage .outsideListedCategories = false := by decide
```

</details>

> 第十六条　按照规定应当建设人民防空工程的民用建筑工程、地下工程和地下空间开发项目的建设单位在向规划和自然资源部门申请办理建设工程规划许可证时，应当提前或者同步向人民防空主管部门申请办理人民防空工程报建审核。

[第 16 条 · 报建审核申请时点 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L203)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报建审核申请时点。应建该类工程项目的报建审核申请应提前或同步提交。 -/
def filingByPlanningApplicationCheck (applicationSubmitted noLaterThanPlanningApplication : Bool) : Bool :=
  applicationSubmitted && noLaterThanPlanningApplication

theorem filingByPlanningApplication  :
    filingByPlanningApplicationCheck true true = true := by
  decide

example : filingByPlanningApplicationCheck true true = true := by decide
example : filingByPlanningApplicationCheck true false = false := by decide
```

</details>

> 第十七条　人民防空工程建设规划确定的设防区域内建设项目，应当执行规划确定的人民防空工程建设标准。其他建设项目应当按照下列标准，修建符合人民防空规范要求的防空地下室或者防空工程：
> （一）新建十层以上或者基础埋深超过三米的九层以下民用建筑，不低于地面首层建筑面积；
> （二）新建基础埋深小于三米的九层以下民用建筑，不低于地面以上总建筑面积的百分之五；
> （三）建筑面积大于八百平方米的地下空间开发项目，不低于地下总建筑面积的百分之五十。
> 地铁、隧道等地下交通干线，供水、排水、供电、供气、通信等地下管道的共同沟应当按照人民防空规范全线设防。
> 具备条件的人民防空工程，应当与附近人民防空通道相连接。

[第 17 条 · 建设项目行政标准分流节选 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L512)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目行政标准分流节选。设防规划区执行规划标准；其他适用建设项目按分类法定标准办理；地下交通和共同沟依规范，具备条件时按规定衔接。 -/
def civilDefensePlanningCompliance (inPlannedDefenseArea followsPlanningStandard followsOtherApplicableStandard
    coveredUndergroundNetwork meetsNetworkRules feasibleConnection connected : Bool) : Bool :=
  (if inPlannedDefenseArea then followsPlanningStandard else followsOtherApplicableStandard) &&
  (!coveredUndergroundNetwork || meetsNetworkRules) && (!feasibleConnection || connected)
theorem plannedCivilDefenseConstructionCompliance (followsPlanningStandard followsOtherApplicableStandard : Bool) :
    civilDefensePlanningCompliance true followsPlanningStandard followsOtherApplicableStandard false false false false = true ↔
    followsPlanningStandard = true := by simp [civilDefensePlanningCompliance]
example : civilDefensePlanningCompliance true true false false false false false = true := by decide
example : civilDefensePlanningCompliance true false true false false false false = false := by decide
example : civilDefensePlanningCompliance false false true true false false false = false := by decide
```

</details>

> 第十八条　按照本办法第十七条第一款第一项、第二项规定应当修建防空地下室的，因下列情形之一不能与地面建筑或者地下建筑同时修建的，建设单位应当向人民防空主管部门申请易地建设：
> （一）桩基承台顶面埋深小于三米或者低于地下室空间净高规定的；
> （二）应建防空工程的面积小于地面建筑首层建筑面积且结构和基础难以处理的；
> （三）建在流砂、暗河或者基岩埋深小于三米等地段的项目，因地质条件不适宜修建的；
> （四）因建设地段房屋或者地下管道设施密集，防空地下室不能施工或者难以保证施工安全的。

[第 18 条 · 易地建设申请义务 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L218)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设申请义务。适用第十七条第一款指定情形且因法定原因不能同时修建的，建设单位应提出易地建设申请。 -/
def relocationApplicationTriggerCheck (coveredBySpecifiedItems statutoryReasonPreventsSimultaneousConstruction : Bool) : Bool :=
  coveredBySpecifiedItems && statutoryReasonPreventsSimultaneousConstruction

theorem relocationApplicationTrigger  :
    relocationApplicationTriggerCheck true true = true := by
  decide

example : relocationApplicationTriggerCheck true true = true := by decide
example : relocationApplicationTriggerCheck true false = false := by decide
```

</details>

> 第二十条　易地建设申请经人民防空主管部门批准后，建设单位应当在取得建设工程规划许可证之前，按照规定标准缴纳易地建设费，并全额缴入财政部门指定的账户。
> 易地建设费的具体标准，由市人民防空主管部门按照国家和广东省的有关规定提出方案，经财政、价格主管部门审核，报市人民政府批准后实施。

[第 20 条 · 批准后缴费程序 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L237)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准后缴费程序。批准后应在取得规划许可前按标准全额缴入指定财政账户。 -/
def relocationPaymentCheck (applicationApproved paidBeforePlanningPermit fullStandardAmount designatedFinanceAccount : Bool) : Bool :=
  applicationApproved && paidBeforePlanningPermit && fullStandardAmount && designatedFinanceAccount

theorem relocationPayment  :
    relocationPaymentCheck true true true true = true := by
  decide

example : relocationPaymentCheck true true true true = true := by decide
example : relocationPaymentCheck true true true false = false := by decide
```

</details>

> 第二十二条　符合易地建设条件，经人民防空主管部门批准的下列项目，可以减免易地建设费：
> （一）新建幼儿园、学校教学楼、养老院及为残疾人修建的生活服务设施等民用建筑，减半收取；
> （二）临时民用建筑和不增加面积的危房翻新改造商品住宅项目，予以免收；
> （三）因遭受水灾、火灾或者其他不可抗拒的灾害造成损坏后按原面积修复的民用建筑，予以免收。

[第 22 条 · 免收的项目类别 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L253)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免收的项目类别。已获易地建设批准的临时民用建筑或不增加面积的危房翻新改造商品住宅属于免收范围。 -/
def approvedProjectExemptionCheck (temporaryCivilBuilding qualifyingNoExpansionRenovation : Bool) : Bool :=
  temporaryCivilBuilding || qualifyingNoExpansionRenovation

theorem approvedProjectExemption (qualifyingNoExpansionRenovation : Bool) :
    approvedProjectExemptionCheck true qualifyingNoExpansionRenovation = true := by
  simp [approvedProjectExemptionCheck]

example : approvedProjectExemptionCheck false true = true := by decide
example : approvedProjectExemptionCheck false false = false := by decide
```

</details>

> 第二十三条　实行易地建设的人民防空工程，由人民防空主管部门统一按照全市人民防空工程建设专项规划或者计划以及有关政府投资基本建设项目管理程序易地修建。

[第 23 条 · 易地修建组织程序 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L271)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地修建组织程序。主管部门统一组织，依专项规划或计划及政府投资项目管理程序易地修建。 -/
def centralizedRelocationProcedureCheck (departmentOrganizes followsSpecialPlanOrProgram followsPublicInvestmentProcedure : Bool) : Bool :=
  departmentOrganizes && followsSpecialPlanOrProgram && followsPublicInvestmentProcedure

theorem centralizedRelocationProcedure  :
    centralizedRelocationProcedureCheck true true true = true := by
  decide

example : centralizedRelocationProcedureCheck true true true = true := by decide
example : centralizedRelocationProcedureCheck true true false = false := by decide
```

</details>

> 第二十四条　人民防空指挥工程的设计、招标、施工、监理、竣工验收等，应当遵守国家有关保密规定。

[第 24 条 · 招标与竣工验收的保密责任 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L286)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招标与竣工验收的保密责任。指挥工程招标、竣工验收均应遵守国家有关保密规定。 -/
def article24Confidentiality (tenderCompliant acceptanceCompliant : Bool) : Bool :=
  tenderCompliant && acceptanceCompliant

theorem confidentialityAtAcceptance (acceptanceCompliant : Bool) :
    article24Confidentiality true acceptanceCompliant = acceptanceCompliant := by
  simp [article24Confidentiality]

example : article24Confidentiality true true = true := by decide
example : article24Confidentiality true false = false := by decide
```

</details>

> 第二十五条　人民防空工程防护设备的生产和安装，按照国家规定实行定点企业资格认定许可制度。禁止非定点企业生产和安装防护设备。
> 定点企业应当按照国家有关部门批准的图纸和标准组织生产和安装，未经国家有关部门鉴定的防护设备和非定点企业生产的防护设备，不得在人民防空工程中使用。

[第 25 条 · 企业资格制度 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L301)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业资格制度。从事生产或安装须具备国家规定的定点企业资格。 -/
def designatedEnterpriseQualificationCheck (coveredProductionOrInstallation designatedEnterprise : Bool) : Bool :=
  coveredProductionOrInstallation && designatedEnterprise

theorem designatedEnterpriseQualification  :
    designatedEnterpriseQualificationCheck true true = true := by
  decide

example : designatedEnterpriseQualificationCheck true true = true := by decide
example : designatedEnterpriseQualificationCheck true false = false := by decide
```

</details>

> 第二十六条　人民防空工程应当由具有人民防空工程设计资质的设计单位，按照国家规定的标准和要求设计。

[第 26 条 · 设计资质 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L317)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设计资质。设计单位应具备相应工程设计资质并依国家标准和要求设计。 -/
def designQualificationCheck (qualifiedDesignEntity followsNationalDesignRequirements : Bool) : Bool :=
  qualifiedDesignEntity && followsNationalDesignRequirements

theorem designQualification  :
    designQualificationCheck true true = true := by
  decide

example : designQualificationCheck true true = true := by decide
example : designQualificationCheck true false = false := by decide
```

</details>

> 第二十八条　人民防空工程实行竣工验收制度。人民防空指挥工程和公用人民防空工程竣工后，由人民防空主管部门按照国家有关规定组织竣工验收。
> 其他人民防空工程竣工后，由建设单位按照国家有关规定组织建设工程竣工验收，人民防空工程质量监管部门或建设工程质量安全监督机构依法实施监督。平战结合的人民防空工程，应当按照规定制定平战转换方案，备好器材、构件等，与工程同步验收。建设单位应当在建设工程联合竣工验收后，向人民防空主管部门进行竣工验收告知性备案。

[第 28 条 · 竣工告知性备案 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L332)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工告知性备案。建设单位在联合竣工验收后向主管部门办理告知性备案。 -/
def completionNotificationFilingCheck (filedByDeveloper afterJointAcceptance filedWithCivilDefenseDepartment : Bool) : Bool :=
  filedByDeveloper && afterJointAcceptance && filedWithCivilDefenseDepartment

theorem completionNotificationFiling  :
    completionNotificationFilingCheck true true true = true := by
  decide

example : completionNotificationFilingCheck true true true = true := by decide
example : completionNotificationFilingCheck true true false = false := by decide
```

</details>

> 第二十九条　建设单位在人民防空工程建设过程中，应当建立人民防空工程档案，并纳入建设工程档案，在办理竣工验收时移交档案管理部门。

[第 29 条 · 工程档案移交 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L348)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程档案移交。建设单位建立档案并纳入建设工程档案，在竣工验收时移交档案管理部门。 -/
def archiveHandoverCheck (archiveCreated includedInConstructionArchive handedToArchiveAuthorityAtAcceptance : Bool) : Bool :=
  archiveCreated && includedInConstructionArchive && handedToArchiveAuthorityAtAcceptance

theorem archiveHandover  :
    archiveHandoverCheck true true true = true := by
  decide

example : archiveHandoverCheck true true true = true := by decide
example : archiveHandoverCheck true true false = false := by decide
```

</details>

> 第三十五条　人民防空工程和设施，在不影响防空效能的条件下，应当合理开发利用。
> 市、区人民政府应当发挥人民防空工程和设施在防灾救灾防恐和处置突发事件中的作用。现有人民防空资源可以满足防灾救灾需要的，市、区人民政府不得投资新建功能相同或者相类似的其他工程。
> 人民防空主管部门、住房建设部门、水务部门、城市管理和综合执法部门应当依照职责加强对已建人民防空工程的监督管理，确保已建人民防空工程的平战效能，不符合规定的，应当组织改造完善。

[第 35 条 · 防灾救灾重复投资限制 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L363)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防灾救灾重复投资限制。已有资源满足防灾救灾需要时，市区政府不得投资新建功能相同或类似的工程。 -/
def duplicateInvestmentBarCheck (existingResourcesMeetDisasterReliefNeeds proposedGovernmentInvestment sameOrSimilarFunction : Bool) : Bool :=
  existingResourcesMeetDisasterReliefNeeds && proposedGovernmentInvestment && sameOrSimilarFunction

theorem duplicateInvestmentBar  :
    duplicateInvestmentBarCheck true true true = true := by
  decide

example : duplicateInvestmentBarCheck true true true = true := by decide
example : duplicateInvestmentBarCheck true true false = false := by decide
```

</details>

> 第三十八条　人民防空主管部门安装人民防空通信、警报设施，需要占用有关单位或者个人所属的建筑物、附属物或者需要与电源、电话等相连接时，有关单位、个人应当给予配合，不得拒绝和阻挠。

[第 38 条 · 有关单位个人配合义务 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L380)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关单位个人配合义务。主管部门安装设施且涉及相关方所属建筑物、附属物或需要接入时，有关单位或个人负有配合义务。 -/
def ownerCooperationTriggerCheck (departmentInstallation affectedPropertyOrConnection : Bool) : Bool :=
  departmentInstallation && affectedPropertyOrConnection

theorem ownerCooperationTrigger  :
    ownerCooperationTriggerCheck true true = true := by
  decide

example : ownerCooperationTriggerCheck true true = true := by decide
example : ownerCooperationTriggerCheck true false = false := by decide
```

</details>

> 第三十九条　人民防空专业队伍应当按照防空袭方案确定的比例组建和扩编。
> 下列单位应当在市、区人民防空主管部门的指导下，编制人民防空专业队伍组建方案，报本级政府批准后组织实施：
> （一）住房建设、交通运输、水务、城管和综合执法、供电、供气等部门和单位组建抢险抢修队，承担公共设施的抢险抢修等任务；
> （二）卫生健康、医疗保障等部门和单位组建医疗救护队，承担医疗救护和疾病预防控制等任务；
> （三）公安机关组建治安队，承担治安保卫、交通管理等任务；
> （四）应急管理部门组建消防救援队，承担灭火救援等任务；
> （五）交通运输等部门和单位组建运输队，承担运输人员、物资等任务；
> （六）公安、生态环境、卫生健康、应急管理、核电等部门和单位组建防化防疫队，承担对核、化学、生物武器袭击的监测、侦察、化验、消毒、洗消等任务；
> （七）通信主管部门协调各基础电信运营企业组建通信队，承担通信保障等任务。
> 市人民政府应当根据需要协调组织有关单位组建新型人民防空专业队伍，承担人员搜救、平战转换、信息与网络防护和伪装设障等任务。
> 人民防空专业队伍所需的装备、器材和经费由组建单位提供；特殊专用装备和训练器材，由市、区人民防空主管部门提供。

[第 39 条 · 组建方案审批程序 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L395)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组建方案审批程序。编制组建方案后报本级政府批准，再组织实施。 -/
def formationPlanApprovalCheck (planPreparedUnderGuidance sameLevelGovernmentApproved implementationAfterApproval : Bool) : Bool :=
  planPreparedUnderGuidance && sameLevelGovernmentApproved && implementationAfterApproval

theorem formationPlanApproval  :
    formationPlanApprovalCheck true true true = true := by
  decide

example : formationPlanApprovalCheck true true true = true := by decide
example : formationPlanApprovalCheck true true false = false := by decide
```

</details>

> 第四十条　人民防空专业队伍平时由负责组建的单位训练、管理，接受人民防空主管部门和军事机关有关部门的业务指导。组建单位应当明确专门机构和责任人，负责人民防空专业队伍的训练和管理工作。
> 人民防空主管部门和组建单位可以根据需要组织短期脱产训练或者演练，组建单位应当为训练和演练以及执行任务提供相应条件，并保证参加人员在脱产训练、演练期间的工资、奖金、福利和其他待遇与在岗期间等同。

[第 40 条 · 脱产训练待遇 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L420)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 脱产训练待遇。参加人员脱产训练或演练期间工资、奖金、福利和其他待遇须与在岗期间等同。 -/
def trainingCompensationParityCheck (wagesPreserved bonusesPreserved benefitsPreserved otherTreatmentPreserved : Bool) : Bool :=
  wagesPreserved && bonusesPreserved && benefitsPreserved && otherTreatmentPreserved

theorem trainingCompensationParity  :
    trainingCompensationParityCheck true true true true = true := by
  decide

example : trainingCompensationParityCheck true true true true = true := by decide
example : trainingCompensationParityCheck true true true false = false := by decide
```

</details>

> 第四十一条　人民防空主管部门应当对人民防空专业队伍的组建、训练情况进行监督检查，并可以组织单项或者综合演习。
> 人民防空专业队伍平时纳入应急救援体系，担负抢险救灾任务；战时担负人民防空任务，由市人民防空指挥机构统一指挥。

[第 41 条 · 监督检查范围 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L436)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查范围。主管部门应监督检查专业队伍的组建和训练情况。 -/
def oversightScopeCheck (formationInspected trainingInspected : Bool) : Bool :=
  formationInspected && trainingInspected

theorem oversightScope  :
    oversightScopeCheck true true = true := by
  decide

example : oversightScopeCheck true true = true := by decide
example : oversightScopeCheck true false = false := by decide
```

</details>

> 第四十二条　鼓励义工等志愿者队伍在战争、恐怖袭击、重大自然灾害和其他突发事件发生时，协同、配合人民防空专业队伍进行应急救援、秩序维持和灾后恢复重建等工作。

[第 42 条 · 重大自然灾害志愿服务 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L452)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大自然灾害志愿服务。重大自然灾害发生时鼓励志愿者队伍配合专业队伍参与应急救援。 -/
def disasterVolunteerEncouragementCheck (majorNaturalDisasterOccurred volunteersCoordinateWithProfessionalTeams emergencyReliefWork : Bool) : Bool :=
  majorNaturalDisasterOccurred && volunteersCoordinateWithProfessionalTeams && emergencyReliefWork

theorem disasterVolunteerEncouragement  :
    disasterVolunteerEncouragementCheck true true true = true := by
  decide

example : disasterVolunteerEncouragementCheck true true true = true := by decide
example : disasterVolunteerEncouragementCheck true true false = false := by decide
```

</details>

> 第四十五条　人民防空防恐和防灾救灾知识教育分别由下列单位组织实施：
> （一）在校学生由教育部门负责；
> （二）国家机关公务员由市、区公务员管理部门负责；
> （三）社会团体、企业事业人员由所在单位负责；
> （四）其他人员由各街道办事处负责。

[第 45 条 · 在校生教育分工 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L467)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在校生教育分工。在校学生有关知识教育由教育部门组织实施。 -/
def studentEducationResponsibilityCheck (currentStudent educationDepartmentOrganizes : Bool) : Bool :=
  currentStudent && educationDepartmentOrganizes

theorem studentEducationResponsibility  :
    studentEducationResponsibilityCheck true true = true := by
  decide

example : studentEducationResponsibilityCheck true true = true := by decide
example : studentEducationResponsibilityCheck true false = false := by decide
```

</details>

> 第四十八条　违反国家有关规定承揽人民防空工程设计、监理的，由住房建设部门依法处罚。
> 结建式人防工程土建、排水防涝、环境卫生等日常维护管理方面的违法行为由住房建设、水务、城市管理和综合执法部门依法处罚。

[第 48 条 · 设计监理执法权 · 查看 Lean 形式化](深圳市实施《中华人民共和国人民防空法》办法.lean#L486)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设计监理执法权。违反国家规定承揽工程设计或监理的由住房建设部门依法处罚。 -/
def designSupervisionEnforcementCheck (violatesNationalRulesInDesignOrSupervisionContracting housingConstructionDepartmentEnforces : Bool) : Bool :=
  violatesNationalRulesInDesignOrSupervisionContracting && housingConstructionDepartmentEnforces

theorem designSupervisionEnforcement  :
    designSupervisionEnforcementCheck true true = true := by
  decide

example : designSupervisionEnforcementCheck true true = true := by decide
example : designSupervisionEnforcementCheck true false = false := by decide
```

</details>

### [深圳市实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01)

索引公布日 2008-06-27。

> 第四十二条　市、区总工会所属的职工文化教育和疗养、休养设施按照国家有关规定参照同类公益设施管理。

[第 42 条 · 总工会公共福利设施管理依据 · 查看 Lean 形式化](深圳市实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总工会公共福利设施管理依据。市区总工会所属职工文化教育疗养休养设施按国家规定参照同类公益设施管理 -/
def tradeUnionFacilitiesAdministration (municipalOrDistrictUnionFacility staffCultureEducation staffRecuperation : Bool) : Bool :=
  municipalOrDistrictUnionFacility && (staffCultureEducation || staffRecuperation)

theorem tradeUnionFacilitiesAdministrationBoundary :
    tradeUnionFacilitiesAdministration true true true = true ∧ tradeUnionFacilitiesAdministration false true true = false := by decide

example : tradeUnionFacilitiesAdministration true true true = true := by decide
example : tradeUnionFacilitiesAdministration false true true = false := by decide
```

</details>

> 第五十三条　用人单位未及时足额拨缴工会经费、建会筹备金的，除应当及时补交应缴金额外，还应当自应缴之日起按照中国人民银行规定的同期借贷逾期罚息标准支付利息。

[第 53 条 · 用人单位拨缴经费逾期利息 · 查看 Lean 形式化](深圳市实施《中华人民共和国工会法》办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位拨缴经费逾期利息。未及时足额拨缴经费筹备金的用人单位须补交，并自应缴之日起按同期逾期罚息标准付息 -/
def overdueUnionContributionInterest (employer unionDues preparationFund onTime paidInFull : Bool) : Bool :=
  employer && (unionDues || preparationFund) && (!onTime || !paidInFull)

theorem overdueUnionContributionInterestBoundary :
    overdueUnionContributionInterest true true true true false = true ∧ overdueUnionContributionInterest true true true true true = false := by decide

example : overdueUnionContributionInterest true true true true false = true := by decide
example : overdueUnionContributionInterest true true true true true = false := by decide
```

</details>

### [深圳市市、区人民代表大会常务委员会执法检查条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c)

索引公布日 2019-10-14，施行日 2019-10-14。

> 第二十四条　市、区人大常委会的执法检查报告及审议意见，人民政府、人民法院或者人民检察院对其研究处理情况的报告，向本级人民代表大会代表通报并向社会公布。

[第 24 条 · 执法检查相关报告及审议意见公开 · 查看 Lean 形式化](深圳市市、区人民代表大会常务委员会执法检查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法检查相关报告及审议意见公开。条例所列执法检查材料应同时通报本级人大代表并向社会公布。 -/
def Article24Rule (notifiedRepresentatives published : Bool) : Bool :=
  notifiedRepresentatives && published

theorem article24_required : Article24Rule true true = true := rfl

example : Article24Rule true true = true := rfl
example : Article24Rule true false = false := rfl
```

</details>

### [深圳市建设工程质量管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384)

索引公布日 2021-12-07，施行日 2021-12-07。

> 第六条　建设、勘察、设计、施工、监理单位及有关从业人员依法对工程质量负责，工程质量检测单位（以下简称检测单位）对检测数据的真实性和合法性负责。

[第 6 条 · 工程质量及检测数据职责 · 查看 Lean 形式化](深圳市建设工程质量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程质量及检测数据职责。建设、勘察、设计、施工、监理单位及有关从业人员对工程质量负责，检测单位对检测数据真实性和合法性负责。 -/
inductive Article6Role where
  | developer | surveyor | designer | builder | supervisor | practitioner | tester
def isNamedArticle6ProjectQualityRole : Article6Role → Bool
  | .developer | .surveyor | .designer | .builder | .supervisor | .practitioner => true
  | .tester => false
example : isNamedArticle6ProjectQualityRole .surveyor = true := by decide
example : isNamedArticle6ProjectQualityRole .tester = false := by decide

def testingDataMeetsArticle6 (authentic lawful : Bool) : Bool :=
  authentic && lawful
theorem unlawfulDataFailsArticle6 (authentic : Bool) :
    testingDataMeetsArticle6 authentic false = false := by cases authentic <;> decide
example : testingDataMeetsArticle6 true true = true := by decide
example : testingDataMeetsArticle6 false true = false := by decide
```

</details>

> 第五十二条　检测人员对检测数据的准确性、真实性负责；审核批准人对检测报告的合法性负责。

[第 52 条 · 检测人员与审核批准人的责任 · 查看 Lean 形式化](深圳市建设工程质量管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检测人员与审核批准人的责任。检测人员对数据准确性和真实性负责，审核批准人对报告合法性负责。 -/
def testingPersonnelMeetsArticle52 (accurate authentic : Bool) : Bool :=
  accurate && authentic
def combinedDutiesMeetArticle52 (accurate authentic lawfulReport : Bool) : Bool :=
  testingPersonnelMeetsArticle52 accurate authentic && lawfulReport
theorem unlawfulReportFailsArticle52 (accurate authentic : Bool) :
    combinedDutiesMeetArticle52 accurate authentic false = false := by
  cases accurate <;> cases authentic <;> decide
example : combinedDutiesMeetArticle52 true true true = true := by decide
example : combinedDutiesMeetArticle52 false true true = false := by decide
```

</details>

> 第七十三条　建设工程从业人员在工程建设活动中未按照规定履行职责的，不服从管理，违反有关规章制度或者操作规程的，由所在单位给予批评教育，按照有关规章制度给予处分。

[第 73 条 · 建设工程从业人员处分 · 查看 Lean 形式化](深圳市建设工程质量管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程从业人员处分。在工程建设活动中存在未按规定履职、不服从管理或违反制度规程的，所在单位进行批评教育并依制度处分。 -/
def unitResponseRequired
    (inConstructionActivity missedDuty disobeyed breachedRules breachedProcedure : Bool) : Bool :=
  inConstructionActivity && (missedDuty || disobeyed || breachedRules || breachedProcedure)
theorem procedureBreachTriggersUnitResponse :
    unitResponseRequired true false false false true = true := by decide
example : unitResponseRequired true true false false false = true := by decide
example : unitResponseRequired true false false false false = false := by decide
```

</details>

> 第八十二条　本条例自2003年7月1日起。

[第 82 条 · 原文日期边界 · 查看 Lean 形式化](深圳市建设工程质量管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文日期边界。原文记载起点2003年7月1日。 -/
def onOrAfterOriginalDateArticle82 (dateCode : Nat) : Bool :=
  decide (20030701 ≤ dateCode)
theorem originalDateBoundaryArticle82 :
    (onOrAfterOriginalDateArticle82 20030701, onOrAfterOriginalDateArticle82 20030630) =
      (true, false) := by decide
example : onOrAfterOriginalDateArticle82 20030701 = true := by decide
example : onOrAfterOriginalDateArticle82 20030630 = false := by decide
```

</details>

### [深圳市法律援助条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293)

索引公布日 2008-12-29。

> 第四条　市、区人民政府司法行政部门（以下简称市、区司法行政部门）负责组织实施本行政区域内的法律援助工作，并对法律援助机构及其活动进行监督管理。

[第 4 条 · 组织实施和监督管理机关 · 查看 Lean 形式化](深圳市法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织实施和监督管理机关。本行政区域的法律援助由同级司法行政部门组织实施并监督管理 -/
inductive AidLevel where
  | city | district

inductive JusticeAdministration where
  | cityDepartment | districtDepartment
  deriving DecidableEq

def aidOrganizingAndSupervisingDepartment : AidLevel → JusticeAdministration
  | .city => .cityDepartment
  | .district => .districtDepartment

theorem districtJusticeAdministrationResponsible :
    aidOrganizingAndSupervisingDepartment .district = .districtDepartment := rfl

example : aidOrganizingAndSupervisingDepartment .city = .cityDepartment := rfl
example : aidOrganizingAndSupervisingDepartment .city ≠ .districtDepartment := by decide
```

</details>

> 第五条　设立市、区法律援助协调指导委员会。
> 法律援助协调指导委员会由司法、公安、劳动等行政部门和人民法院、人民检察院以及工会、共青团、妇联、律师协会等社会团体组成，负责协调、指导本行政区域内的法律援助工作。
> 法律援助协调指导委员会办公室设在司法行政部门，负责处理委员会的日常事务。

[第 5 条 · 协调指导委员会办公室 · 查看 Lean 形式化](深圳市法律援助条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协调指导委员会办公室。办公室设在司法行政部门，负责日常事务 -/
inductive OfficeHost where
  | justiceAdministration | peoplesCourt
  deriving DecidableEq

def hostsLegalAidCommitteeOffice (host : OfficeHost) : Prop :=
  host = .justiceAdministration

theorem courtDoesNotHostOffice : ¬ hostsLegalAidCommitteeOffice .peoplesCourt := by
  unfold hostsLegalAidCommitteeOffice; decide

example : hostsLegalAidCommitteeOffice .justiceAdministration := rfl
example : ¬ hostsLegalAidCommitteeOffice .peoplesCourt := by unfold hostsLegalAidCommitteeOffice; decide
```

</details>

> 第八条　提供无偿法律服务的法律援助经费纳入同级人民政府财政预算，专款专用，依法接受财政、审计部门监督。

[第 8 条 · 法律援助经费 · 查看 Lean 形式化](深圳市法律援助条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助经费。无偿法律服务经费列入同级预算，专款专用并受财政和审计监督 -/
def meetsAidFundingRequirements (sameLevelBudget dedicated fiscalOversight auditOversight : Bool) :
    Bool :=
  sameLevelBudget && dedicated && fiscalOversight && auditOversight

theorem divertedFundsFail (budget fiscal audit : Bool) :
    meetsAidFundingRequirements budget false fiscal audit = false := by
  simp [meetsAidFundingRequirements]

example : meetsAidFundingRequirements true true true true = true := by decide
example : meetsAidFundingRequirements true true true false = false := by decide
```

</details>

> 第三十五条　法律援助机构从名册中指派法律援助人员承办具体法律援助事项。
> 申请人可以在名册中选择法律援助人员，经法律援助机构与法律援助人员协商后，指派该法律援助人员承办。

[第 35 条 · 申请人从名册选择 · 查看 Lean 形式化](深圳市法律援助条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请人从名册选择。所选人员须在名册中，机构与该人员协商后指派 -/
def meetsChosenProviderProcedure (onRoster consulted : Bool) : Bool :=
  onRoster && consulted

theorem consultationPrecedesAssignment (onRoster : Bool) :
    meetsChosenProviderProcedure onRoster false = false := by
  simp [meetsChosenProviderProcedure]

example : meetsChosenProviderProcedure true true = true := by decide
example : meetsChosenProviderProcedure false true = false := by decide
```

</details>

> 第五十一条　辅助性法律援助除适用本章规定外，还应当适用本条例除第三十九、第四十条、第四十一条之外的其他相关规定。

[第 51 条 · 辅助性法律援助的排除条款 · 查看 Lean 形式化](深圳市法律援助条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辅助性法律援助的排除条款。其他相关条款可适用，但第三十九至四十一条除外 -/
def appliesAsRelatedProvision (article : Nat) (related : Bool) : Bool :=
  related && !(decide (39 ≤ article) && decide (article ≤ 41))

theorem excludedArticlesDoNotApply (article : Nat) (related : Bool)
    (first : 39 ≤ article) (last : article ≤ 41) :
    appliesAsRelatedProvision article related = false := by
  simp [appliesAsRelatedProvision, first, last]

example : appliesAsRelatedProvision 42 true = true := by decide
example : appliesAsRelatedProvision 40 true = false := by decide
```

</details>

### [深圳市海上交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第四条　市人民政府依据有关法律、法规建立的海上搜救机构（以下简称海救机构）负责海上交通事故和险情应急救援的组织、协调和指挥。
> 海救机构由海事、公安、交通运输、卫生健康、应急管理、海洋综合执法、海警等部门以及其他相关单位组成，其日常工作由海事部门具体负责。

[第 4 条 · 海上搜救机构日常工作 · 查看 Lean 形式化](深圳市海上交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海上搜救机构日常工作。海事部门负责机构日常工作 -/
inductive RescueDepartment where
  | maritime | transport
  deriving DecidableEq

def handlesDailyRescueOfficeWork (department : RescueDepartment) : Prop :=
  department = .maritime

theorem transportDoesNotHandleDailyWork :
    ¬ handlesDailyRescueOfficeWork .transport := by unfold handlesDailyRescueOfficeWork; decide

example : handlesDailyRescueOfficeWork .maritime := rfl
example : ¬ handlesDailyRescueOfficeWork .transport := by unfold handlesDailyRescueOfficeWork; decide
```

</details>

> 第三十条　船长是船舶的安全责任人，全面负责船舶航行、停泊和作业的安全。
> 船长在处理有关海上交通安全事务方面具有独立判断和决定权，但是有可能损害公共利益和海洋环境的情形除外。

[第 30 条 · 船长独立判断和决定权的例外 · 查看 Lean 形式化](深圳市海上交通安全条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船长独立判断和决定权的例外。以条文所述可能损害公共利益和海洋环境的情形为例外 -/
def hasIndependentSafetyDecisionAuthority (potentialHarmException : Bool) : Bool :=
  !potentialHarmException

theorem harmExceptionExcludesIndependentDecision :
    hasIndependentSafetyDecisionAuthority true = false := rfl

example : hasIndependentSafetyDecisionAuthority false = true := rfl
example : hasIndependentSafetyDecisionAuthority true = false := rfl
```

</details>

> 第三十三条　海事部门应当依照有关法律、法规的规定以及海洋功能区划、航道发展规划、港口总体布局规划，并结合海上交通安全需要，划定、调整或者撤销掉头区、警戒区、避航区、停泊区、作业区、航路、锚地、推荐航线以及其他与通航安全有关的交通管制区，与航道有关的，应当征求航道管理部门的意见，并向社会公布。

[第 33 条 · 征求意见和公布程序 · 查看 Lean 形式化](深圳市海上交通安全条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征求意见和公布程序。涉航道须征求航道管理部门意见，均须向社会公布 -/
def meetsZoneNoticeProcedure (concernsChannel consulted published : Bool) : Bool :=
  (!concernsChannel || consulted) && published

theorem channelConsultationRequired (published : Bool) :
    meetsZoneNoticeProcedure true false published = false := rfl

example : meetsZoneNoticeProcedure true true true = true := by decide
example : meetsZoneNoticeProcedure false false false = false := by decide
```

</details>

### [深圳市涉案物品价格鉴证条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad)

索引公布日 2002-08-16。

> 第五条　市政府价格主管部门（以下简称主管部门）对价格鉴证工作进行监督、管理和指导。

[第 5 条 · 价格鉴证主管机关 · 查看 Lean 形式化](深圳市涉案物品价格鉴证条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 价格鉴证主管机关。市政府价格主管部门承担监督、管理和指导职责。 -/
inductive Article5Duty where
  | supervision | administration | guidance | certification
def municipalPriceAuthorityAssigned : Article5Duty → Bool
  | .supervision | .administration | .guidance => true
  | .certification => false
theorem priceAuthorityAllDuties :
    municipalPriceAuthorityAssigned .supervision &&
    municipalPriceAuthorityAssigned .administration &&
    municipalPriceAuthorityAssigned .guidance = true := by decide
example : municipalPriceAuthorityAssigned .guidance = true := by decide
example : municipalPriceAuthorityAssigned .certification = false := by decide
```

</details>

> 第十七条　下列物品不予价格鉴证：
> （一）毒品、淫秽物品、枪支弹药、管制刀具等违禁品；
> （二）馆藏三级以上珍贵文物；
> （三）国家规定的重点保护动植物及其制品；
> （四）国家规定的其他不需要进行价格鉴证的物品。

[第 17 条 · 馆藏珍贵文物 · 查看 Lean 形式化](深圳市涉案物品价格鉴证条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 馆藏珍贵文物。馆藏三级以上珍贵文物不予价格鉴证。 -/
def excludedCollection (heldInCollection : Bool) (grade : Nat) : Bool :=
  heldInCollection && decide (1 ≤ grade ∧ grade ≤ 3)
theorem gradeThreeCollectionExcluded : excludedCollection true 3 = true := by decide
example : excludedCollection true 1 = true := by decide
example : excludedCollection false 3 = false := by decide
example : excludedCollection true 4 = false := by decide
```

</details>

> 第三十二条　原鉴证结论与复核鉴证结论相抵触的无效。

[第 32 条 · 鉴证结论冲突 · 查看 Lean 形式化](深圳市涉案物品价格鉴证条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鉴证结论冲突。与复核鉴证结论相抵触的原鉴证结论无效。 -/
def originalValidityAfterReview (otherwiseValid conflicts : Bool) : Bool :=
  otherwiseValid && !conflicts
theorem conflictOverridesOriginalValidity (otherwiseValid : Bool) :
    originalValidityAfterReview otherwiseValid true = false := by cases otherwiseValid <;> decide
example : originalValidityAfterReview true false = true := by decide
example : originalValidityAfterReview false false = false := by decide
```

</details>

### [深圳市生态公益林条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112)

索引公布日 2019-04-12，施行日 2019-04-12。

> 第二十一条　市林业主管部门和各区人民政府负责组织、协调所管理的生态公益林林区病虫害的防治工作，负责建立森林病虫害的调查、预测和预报制度。国有林场、集体经济组织、林业工作站及有关经营单位，应当积极配合森林病虫害防治机构开展森林病虫害调查和防治工作。

[第 21 条 · 市林业主管部门与区政府的管理职责 · 查看 Lean 形式化](深圳市生态公益林条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市林业主管部门与区政府的管理职责。两个主体对各自管理的生态公益林林区负有组织协调职责。 -/
def Article21Rule (managedArea competentAuthority : Bool) : Bool :=
  managedArea && competentAuthority

theorem article21_required : Article21Rule true true = true := rfl

example : Article21Rule true true = true := rfl
example : Article21Rule false true = false := rfl
```

</details>

> 第二十二条　建设与改造生态公益林应当选用林木良种，按照混交林的标准合理搭配树种，禁止使用带有危险性病虫害的林木种苗进行育苗或者造林；造林设计方案应当具有相应的森林病虫害防治措施；对新造幼龄林、中龄林及其他应当封山育林的地区，由当地区人民政府组织实施。

[第 22 条 · 封山育林组织主体 · 查看 Lean 形式化](深圳市生态公益林条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 封山育林组织主体。对位于本地区且应当封山育林的地区，由当地区人民政府组织实施。 -/
def Article22Rule (inDistrict closureRequired : Bool) : Bool :=
  inDistrict && closureRequired

theorem article22_required : Article22Rule true true = true := rfl

example : Article22Rule true true = true := rfl
example : Article22Rule true false = false := rfl
```

</details>

> 第二十三条　海关应当加强对进境林木种苗、木材和竹材的检疫，防止境外森林病虫害传入；森林病虫害防治机构应当依法对林木种苗、木材和竹材进行产地和调运检疫，一旦发现新传入的危险性病虫害，应当及时采取封锁和扑灭措施。

[第 23 条 · 检疫职责主体与对象 · 查看 Lean 形式化](深圳市生态公益林条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫职责主体与对象。进境林木种苗、木材和竹材由海关负责加强检疫。 -/
def Article23Rule (entry coveredMaterial : Bool) : Bool :=
  entry && coveredMaterial

theorem article23_required : Article23Rule true true = true := rfl

example : Article23Rule true true = true := rfl
example : Article23Rule false true = false := rfl
```

</details>

> 第二十四条　发生森林病虫害疫情时，各级人民政府和森林病虫害防治机构应当根据疫情危害程度，及时组织有关单位和个人采取扑灭措施，防止疫情蔓延，并按照国家规定逐级上报；使用灭虫剂或者其他药剂的，应当遵守有关规定，防止环境污染，保证人畜安全，减少杀伤有益生物。

[第 24 条 · 疫情逐级报告 · 查看 Lean 形式化](深圳市生态公益林条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫情逐级报告。发生森林病虫害疫情时，各级人民政府及森林病虫害防治机构应按国家规定逐级上报。 -/
def Article24Rule (outbreak reportingAuthority : Bool) : Bool :=
  outbreak && reportingAuthority

theorem article24_required : Article24Rule true true = true := rfl

example : Article24Rule true true = true := rfl
example : Article24Rule false true = false := rfl
```

</details>

> 第二十五条　市、区林业主管部门依照法律、法规的规定保护、管理陆生野生动植物资源，其所属的野生动植物保护管理机构依照规定的职能协助主管部门做好陆生野生动植物的保护、管理工作，并接受主管部门的委托对违反规定的行为实施行政处罚。

[第 25 条 · 所属机构受委托实施行政处罚 · 查看 Lean 形式化](深圳市生态公益林条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所属机构受委托实施行政处罚。所属保护管理机构受主管部门委托，对违反规定的行为实施行政处罚。 -/
def Article25Rule (affiliated entrusted violation : Bool) : Bool :=
  affiliated && entrusted && violation

theorem article25_required : Article25Rule true true true = true := rfl

example : Article25Rule true true true = true := rfl
example : Article25Rule true false true = false := rfl
```

</details>

> 第三十二条　市、区林业主管部门依照本条例规定，责令违法者补种林木或者除治、扑灭森林病虫害，被责令人拒不履行或者履行不符合要求的，由市、区林业主管部门委托相关单位代为履行，所需费用由违法者承担。

[第 32 条 · 补种林木代履行费用 · 查看 Lean 形式化](深圳市生态公益林条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补种林木代履行费用。林业主管部门责令违法者补种，拒绝履行或履行不合要求时委托代履行，费用由违法者承担。 -/
def Article32Rule (plantingOrder refusal deficient : Bool) : Bool :=
  plantingOrder && (refusal || deficient)

theorem article32_required : Article32Rule true false true = true := rfl

example : Article32Rule true false true = true := rfl
example : Article32Rule false true true = false := rfl
```

</details>

> 第三十四条　本条例自2002年10月1[日起]{.mark}施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](深圳市生态公益林条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文载明自2002年10月1日施行，按年月日顺序编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def Article34OnOrAfterStart (date : Nat) : Bool :=
  20021001 ≤ date

theorem article34_start : Article34OnOrAfterStart 20021001 = true := rfl

example : Article34OnOrAfterStart 20021001 = true := rfl
example : Article34OnOrAfterStart 20020930 = false := rfl
```

</details>

### [深圳市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c)

索引公布日 2020-07-03，施行日 2020-09-01。

> 第三十条　生活垃圾收集、运输单位或者个人应当执行相关技术规范和操作规程，并遵守下列规定：
> （一）根据生活垃圾的种类、数量、作业时间等要求，配备相应的运输车辆、安全设备和作业人员；
> （二）保持运输车辆密闭、整洁，并喷涂分类标识；
> （三）为运输车辆安装定位和监控系统，并与生活垃圾分类管理信息平台联网；
> （四）按照规定的时间、频次、路线和要求分类收集、运输生活垃圾；
> （五）公开联系电话，建立管理台账，记录生活垃圾来源、种类、数量、去向等情况，并定期向区主管部门报告；
> （六）依法安全收集、运输已分类的生活垃圾，制定应急预案并向区主管部门备案。

[第 30 条 · 收运主体的台账及定期报告义务 · 查看 Lean 形式化](深圳市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收运主体的台账及定期报告义务。收运主体应公开联系电话，记录垃圾来源、种类、数量和去向，定期向区主管部门报告。 -/
def Article30Rule (contactPublic ledgerComplete periodicDistrictReport : Bool) : Bool :=
  contactPublic && ledgerComplete && periodicDistrictReport

theorem article30_required : Article30Rule true true true = true := rfl

example : Article30Rule true true true = true := rfl
example : Article30Rule true true false = false := rfl
```

</details>

> 第三十八条　绿化垃圾处理单位应当将绿化垃圾枝叶粉碎后通过堆肥或者作为生物质燃料等方式资源化利用，有使用价值的较大树干可以在除去枝叶后直接进行资源化利用。

[第 38 条 · 较大树干的直接资源化利用 · 查看 Lean 形式化](深圳市生活垃圾分类管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 较大树干的直接资源化利用。有使用价值的较大树干可以在去除枝叶后直接资源化利用。 -/
def Article38Rule (largeTrunk usable branchesRemoved : Bool) : Bool :=
  largeTrunk && usable && branchesRemoved

theorem article38_required : Article38Rule true true true = true := rfl

example : Article38Rule true true true = true := rfl
example : Article38Rule true true false = false := rfl
```

</details>

### [深圳市畜禽屠宰与检疫检验管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7)

索引公布日 2020-07-06，施行日 2020-07-06。

> 第一条　为了加强畜禽屠宰与检疫检验管理，防止畜禽传染病的传播，减少畜禽产品中有害物质对人体的危害，保障人体健康和生命安全，根据有关法律、法规，结合深圳市实际，制定本条例。

[第 1 条 · 立法目的中的管理和民生事项 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的管理和民生事项。条例以加强畜禽屠宰和检疫检验管理、保障人体健康和生命安全为制定目的。 -/
def regulatoryPurposeCheck (strengthenManagement protectHealthAndLife : Bool) : Bool :=
  strengthenManagement && protectHealthAndLife

theorem regulatoryPurpose  :
    regulatoryPurposeCheck true true = true := by
  decide

example : regulatoryPurposeCheck true true = true := by decide
example : regulatoryPurposeCheck true false = false := by decide
```

</details>

> 第二条　本市行政区域内的畜禽屠宰与检疫检验适用本条例。
> 畜禽及其产品的进出口检疫检验和畜禽食品的卫生检验，依照有关法律、法规的规定执行。

[第 2 条 · 地域与事项范围 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与事项范围。深圳市行政区域内的屠宰与检疫检验适用本条例，特别事项依相关法律法规。 -/
def localRegulatoryScopeCheck (withinShenzhen coveredSlaughterOrInspection outsideSpecialReferences : Bool) : Bool :=
  withinShenzhen && coveredSlaughterOrInspection && outsideSpecialReferences

theorem localRegulatoryScope  :
    localRegulatoryScopeCheck true true true = true := by
  decide

example : localRegulatoryScopeCheck true true true = true := by decide
example : localRegulatoryScopeCheck true true false = false := by decide
```

</details>

> 第三条　本条例所称畜，是指猪、牛、羊及其他家畜；禽，是指鸡、鸭、鹅及其他家禽；畜禽产品，是指未经加工的畜禽的肉、脏器、骨、头、蹄、血液、皮张等。
> 本条例所称检疫，是指依法对畜禽及其产品是否染上或者携带检疫对象所进行的检查；检验，是指依法对畜禽及其产品是否含有盐酸克伦特罗(俗称瘦肉精)及其他有害成分进行的检测。
> 本条例所称其他有害成分，是指国家规定的食品动物禁用的兽药和其他物质。

[第 3 条 · 法规用语畜和禽 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规用语畜和禽。猪牛羊和其他家畜为畜，鸡鸭鹅和其他家禽为禽。 -/
inductive AnimalClass
  | livestock
  | poultry
  deriving DecidableEq

inductive NamedAnimal
  | pig | cattle | sheep | otherLivestock
  | chicken | duck | goose | otherPoultry

def classOfAnimal : NamedAnimal → AnimalClass
  | .pig | .cattle | .sheep | .otherLivestock => .livestock
  | .chicken | .duck | .goose | .otherPoultry => .poultry

theorem livestockAndPoultryClassification :
    classOfAnimal .pig = .livestock ∧ classOfAnimal .chicken = .poultry := by decide

example : classOfAnimal .duck = .poultry := by decide
example : classOfAnimal .sheep ≠ .poultry := by decide
```

</details>

> 第四条　市、区市场监管部门主管本行政区域内的畜禽检疫检验工作，负责畜禽屠宰加工行业的管理、制定行业发展规划、操作规程和技术要求、市场内畜禽及其产品加工、销售的监督管理和对私设屠宰场（点）、非法屠宰畜禽行为的查处工作；市、区动物卫生监督机构负责畜禽检疫检验和监督工作。
> 市、区公安、规划和自然资源、生态环境、住房建设、卫生健康等部门，按照各自职能，做好有关畜禽屠宰与检疫检验的管理工作。
> 各街道办事处、居民委员会等应当配合有关部门，做好有关畜禽屠宰与检疫检验的管理工作。

[第 4 条 · 监管职责分配 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管职责分配。市区市场监管部门主管，街道办事处及居民委员会应配合有关部门。 -/
def administrativeCoordinationCheck (marketRegulatorLeads streetOfficeCooperates residentsCommitteeCooperates : Bool) : Bool :=
  marketRegulatorLeads && streetOfficeCooperates && residentsCommitteeCooperates

theorem administrativeCoordination  :
    administrativeCoordinationCheck true true true = true := by
  decide

example : administrativeCoordinationCheck true true true = true := by decide
example : administrativeCoordinationCheck true true false = false := by decide
```

</details>

> 第五条　畜的屠宰及其检疫检验实行定点屠宰、集中检疫检验和屠宰、检疫检验、经营三分开的原则。

[第 5 条 · 屠宰检验管理原则 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 屠宰检验管理原则。对畜实行定点屠宰、集中检疫检验，屠宰、检疫检验和经营实行分离。 -/
def slaughterAdministrationPrinciplesCheck (designatedSlaughter centralizedInspection threeActivitiesSeparated : Bool) : Bool :=
  designatedSlaughter && centralizedInspection && threeActivitiesSeparated

theorem slaughterAdministrationPrinciples  :
    slaughterAdministrationPrinciplesCheck true true true = true := by
  decide

example : slaughterAdministrationPrinciplesCheck true true true = true := by decide
example : slaughterAdministrationPrinciplesCheck true true false = false := by decide
```

</details>

> 第八条　畜屠宰场应当具备下列条件：
> （一）选址、建设应当符合城市规划、环境保护及防疫要求；
> （二）场区结构布局合理，屠宰工艺流程应当符合屠宰检疫检验要求；具有与屠宰量相适应的候宰间、屠宰间、病畜隔离间、急宰间和肉品预冷车间等基本设施。上述设施应当光照充足，通风良好。其中屠宰间、急宰间、肉品预冷车间内的墙壁、操作台应当贴上白色光滑、易清洗的建筑材料；
> （三）水源充足，水质符合国家规定的饮用水标准；
> （四）有污物、污水无害化处理、处置设施；
> （五）有健全的卫生和消毒管理制度；
> （六）运载工具和盛器应当符合卫生防疫要求；
> （七）畜屠宰从业人员身体健康，并持有健康证明；
> （八）法律、法规规定的其他条件。

[第 8 条 · 选址建设规定中的城市规划与环保条件 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选址建设规定中的城市规划与环保条件。屠宰场选址建设须符合城市规划及环境保护要求。 -/
def planningAndEnvironmentalPrerequisitesCheck (compliesWithCityPlanning compliesWithEnvironmentalRequirements : Bool) : Bool :=
  compliesWithCityPlanning && compliesWithEnvironmentalRequirements

theorem planningAndEnvironmentalPrerequisites  :
    planningAndEnvironmentalPrerequisitesCheck true true = true := by
  decide

example : planningAndEnvironmentalPrerequisitesCheck true true = true := by decide
example : planningAndEnvironmentalPrerequisitesCheck true false = false := by decide
```

</details>

> 第九条　畜屠宰场建成后，由市人民政府按照《生猪屠宰管理条例》的规定组织有关部门进行审查，审查合格的，颁发定点屠宰证，由市、区动物卫生监督机构发给《动物防疫合格证》；未取得《动物防疫合格证》的，不得开业或者投产使用。

[第 9 条 · 开业前证件条件 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开业前证件条件。畜屠宰场应具备动物防疫合格证方可开业或投产。 -/
def operationDocumentGateCheck (slaughterFacility hasAnimalPreventionCertificate : Bool) : Bool :=
  slaughterFacility && hasAnimalPreventionCertificate

theorem operationDocumentGate  :
    operationDocumentGateCheck true true = true := by
  decide

example : operationDocumentGateCheck true true = true := by decide
example : operationDocumentGateCheck true false = false := by decide
```

</details>

> 第十二条　禁止健康畜与病畜混宰。对病畜，应当根据疫病性质按照国家有关规定进行处理；发现人畜共患烈性传染病时，应当在二十四小时内报告市、区市场监管部门和卫生健康部门，并按照国家有关规定进行处理。

[第 12 条 · 报告程序 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告程序。触发报告义务时，应于二十四小时内报告市场监管和卫生健康部门。 -/
def timelyJointReportingCheck (withinTwentyFourHours marketRegulatorNotified healthDepartmentNotified : Bool) : Bool :=
  withinTwentyFourHours && marketRegulatorNotified && healthDepartmentNotified

theorem timelyJointReporting  :
    timelyJointReportingCheck true true true = true := by
  decide

example : timelyJointReportingCheck true true true = true := by decide
example : timelyJointReportingCheck true true false = false := by decide
```

</details>

> 第十六条　市、区动物卫生监督机构应当严格按照国家有关规定，派出动物检疫员到畜屠宰现场进行屠宰检疫检验工作。
> 经检疫检验合格的，由动物卫生监督机构在畜胴体上加盖验讫印章并出具畜产品检疫合格证明，由屠宰场出具肉品品质检验合格证；经检疫检验不合格的，该抽样批的畜和畜产品应当予以封存、销毁。

[第 16 条 · 合格后出具凭证 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合格后出具凭证。经检疫检验合格时，动物卫生监督机构出具检疫合格证明，屠宰场出具肉品品质检验合格证。 -/
def passingInspectionDocumentsCheck (inspectionPassed quarantineDocumentIssuedByAuthority qualityDocumentIssuedBySlaughterhouse : Bool) : Bool :=
  inspectionPassed && quarantineDocumentIssuedByAuthority && qualityDocumentIssuedBySlaughterhouse

theorem passingInspectionDocuments  :
    passingInspectionDocumentsCheck true true true = true := by
  decide

example : passingInspectionDocumentsCheck true true true = true := by decide
example : passingInspectionDocumentsCheck true true false = false := by decide
```

</details>

> 第十七条　动物检疫员应当具有相应的专业知识，并取得省农业农村部门统一考核、颁发的动物检疫员证书，实行持证上岗。
> 动物检疫员应当按照国家有关规定履行其职责。

[第 17 条 · 持证上岗条件 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持证上岗条件。动物检疫员须具备相应专业知识和省农业农村部门统一考核颁发的证书。 -/
def inspectorCredentialsCheck (relevantProfessionalKnowledge certificateFromProvincialAuthority : Bool) : Bool :=
  relevantProfessionalKnowledge && certificateFromProvincialAuthority

theorem inspectorCredentials  :
    inspectorCredentialsCheck true true = true := by
  decide

example : inspectorCredentialsCheck true true = true := by decide
example : inspectorCredentialsCheck true false = false := by decide
```

</details>

> 第十九条　畜产品上市应当提供有效的验讫印章、检疫合格证明和肉品品质检验合格证；未经检疫检验或者检疫检验不合格的畜产品，不得加工、销售。
> 由市外运入本市的畜产品应当向市动物卫生监督机构报验，并接受监督。具体报验办法由市市场监管部门另行制定。
> 任何组织和个人不得对已检疫检验合格的畜及其产品灌注泥沙、水或者其他物质。

[第 19 条 · 上市凭证 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上市凭证。畜产品上市应提供有效验讫印章、检疫合格证明及肉品品质检验合格证。 -/
def marketDocumentsCheck (validInspectionStamp validQuarantineCertificate validQualityCertificate : Bool) : Bool :=
  validInspectionStamp && validQuarantineCertificate && validQualityCertificate

theorem marketDocuments  :
    marketDocumentsCheck true true true = true := by
  decide

example : marketDocumentsCheck true true true = true := by decide
example : marketDocumentsCheck true true false = false := by decide
```

</details>

> 第二十二条　进入屠宰场（点）的禽应当提供产地县级以上动物卫生监督机构出具的产地检疫证明。

[第 22 条 · 进场证明 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L202)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进场证明。进入屠宰场点的禽应提供产地县级以上动物卫生监督机构出具的产地检疫证明。 -/
def poultryEntryDocumentCheck (certificateIdentifiesOrigin issuerIsOriginAuthorityAtCountyLevelOrAbove : Bool) : Bool :=
  certificateIdentifiesOrigin && issuerIsOriginAuthorityAtCountyLevelOrAbove

theorem poultryEntryDocument  :
    poultryEntryDocumentCheck true true = true := by
  decide

example : poultryEntryDocumentCheck true true = true := by decide
example : poultryEntryDocumentCheck true false = false := by decide
```

</details>

> 第二十五条　禽的屠宰与检疫检验，本章没有规定的，参照本条例第二、三章有关规定执行。

[第 25 条 · 章节参照条件 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L217)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 章节参照条件。属于禽屠宰或检疫检验且本章没有规定时，参照第二、三章相关规定。 -/
def chapterCrossReferenceCheck (concernsPoultrySlaughterOrInspection currentChapterLacksProvision : Bool) : Bool :=
  concernsPoultrySlaughterOrInspection && currentChapterLacksProvision

theorem chapterCrossReference  :
    chapterCrossReferenceCheck true true = true := by
  decide

example : chapterCrossReferenceCheck true true = true := by decide
example : chapterCrossReferenceCheck true false = false := by decide
```

</details>

> 第三十四条　违反本条例第二十二条规定，屠宰无检疫证明的禽的，由市、区动物卫生监督机构责令改正，处同类检疫合格动物、动物产品货值金额百分之十以上百分之五十以下罚款。

[第 34 条 · 行政罚款比例 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L232)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政罚款比例。屠宰无检疫证明的禽的，按同类合格动物或动物产品货值的百分之十至百分之五十罚款。 -/
def article34FineWithinRange (value fine : Nat) : Bool :=
  decide (10 * value ≤ 100 * fine ∧ 100 * fine ≤ 50 * value)

theorem fineRateEndpoints (value : Nat) :
    article34FineWithinRange (100 * value) (10 * value) = true ∧
    article34FineWithinRange (100 * value) (50 * value) = true := by
  unfold article34FineWithinRange
  constructor <;> simp only [decide_eq_true_eq] <;> omega

example : article34FineWithinRange 100 30 = true := by decide
example : article34FineWithinRange 100 51 = false := by decide
```

</details>

> 第三十九条　本条例自2004年7月1日起施行。
> PAGE

[第 39 条 · 何时开始施行 · 查看 Lean 形式化](深圳市畜禽屠宰与检疫检验管理条例.lean#L249)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文规定自2004年7月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def slaughterOrdinanceStartCheck (yyyymmdd : Nat) : Bool :=
  decide (20040701 ≤ yyyymmdd)

theorem slaughterOrdinanceStart :
    slaughterOrdinanceStartCheck 20040701 = true ∧ slaughterOrdinanceStartCheck 20040630 = false := by decide

example : slaughterOrdinanceStartCheck 20040702 = true := by decide
example : slaughterOrdinanceStartCheck 20040630 = false := by decide
```

</details>

### [深圳市职业训练条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270)

索引公布日 2003-05-16。

> 第九条　市、区劳动行政管理部门（以下简称劳动部门）是本行政区域内职业训练工作的主管部门，负责本条例的实施。

[第 9 条 · 行政区域内职业训练主管和条例实施职责 · 查看 Lean 形式化](深圳市职业训练条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域内职业训练主管和条例实施职责。市、区劳动行政管理部门负责其本行政区域内职业训练工作及条例实施。 -/
inductive TrainingAuthority where
  | municipalLabor | districtLabor | other
  deriving DecidableEq

def trainingSupervision (authority : TrainingAuthority) (withinRegion : Bool) : Bool :=
  withinRegion && (authority == .municipalLabor || authority == .districtLabor)

def ordinanceImplementation (authority : TrainingAuthority) (withinRegion : Bool) : Bool :=
  trainingSupervision authority withinRegion

theorem district_labor_department_has_both_duties :
    trainingSupervision .districtLabor true = true ∧
    ordinanceImplementation .districtLabor true = true := by decide

example : trainingSupervision .municipalLabor true = true := by decide
example : ordinanceImplementation .districtLabor false = false := by decide
example : trainingSupervision .other true = false := by decide
```

</details>

> 第二十八条　政府兴办的职业训练机构和公共实训基地所需的经费纳入市、区财政预算。

[第 28 条 · 政府兴办职业训练机构和公共实训基地的所需经费 · 查看 Lean 形式化](深圳市职业训练条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府兴办职业训练机构和公共实训基地的所需经费。符合举办主体及机构类别的所需经费纳入市、区财政预算。 -/
inductive TrainingFacility where
  | trainingInstitution | publicTrainingBase | other
  deriving DecidableEq

def belongsInTrainingBudget
    (governmentEstablished neededExpense : Bool) (facility : TrainingFacility) : Bool :=
  governmentEstablished && neededExpense &&
    (facility == .trainingInstitution || facility == .publicTrainingBase)

theorem public_training_base_cost_is_budgeted :
    belongsInTrainingBudget true true .publicTrainingBase = true := by decide

example : belongsInTrainingBudget true true .trainingInstitution = true := by decide
example : belongsInTrainingBudget false true .publicTrainingBase = false := by decide
```

</details>

### [深圳市节约用水条例](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第十七条　新建、扩建、改建建设项目的首次用水计划，在节约用水设施验收合格后按照设计用水量核定。

[第 17 条 · 新建、扩建、改建项目首次用水计划的核定 · 查看 Lean 形式化](深圳市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、扩建、改建项目首次用水计划的核定。节水设施验收合格后，按照设计用水量核定首次用水计划。 -/
inductive ConstructionProject where
  | newBuild | expansion | renovation | other
  deriving DecidableEq

def initialWaterPlan
    (project : ConstructionProject) (conservationFacilitiesAccepted : Bool)
    (designWaterVolume : Nat) : Option Nat :=
  if conservationFacilitiesAccepted && project != .other then some designWaterVolume else none

theorem accepted_renovation_uses_design_water_volume (volume : Nat) :
    initialWaterPlan .renovation true volume = some volume := rfl

example : initialWaterPlan .expansion true 80 = some 80 := by decide
example : initialWaterPlan .newBuild false 80 = none := by decide
example : initialWaterPlan .other true 80 = none := by decide
```

</details>

### [深圳市食用农产品安全条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第八条　从事动物饲养、经营和动物产品生产、经营活动应当依法向动物防疫监督机构申请动物防疫合格证。

[第 8 条 · 动物防疫合格证申请 · 查看 Lean 形式化](深圳市食用农产品安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 动物防疫合格证申请。动物饲养、经营或动物产品生产、经营者应向动物防疫监督机构申请动物防疫合格证。 -/
def diseaseCertificateApplicationRequired
    (raising tradingAnimals producingAnimalProducts tradingAnimalProducts : Bool) : Bool :=
  raising || tradingAnimals || producingAnimalProducts || tradingAnimalProducts
theorem animalProductTradeRequiresApplication :
    diseaseCertificateApplicationRequired false false false true = true := by decide
example : diseaseCertificateApplicationRequired true false false false = true := by decide
example : diseaseCertificateApplicationRequired false false false false = false := by decide
```

</details>

> 第十一条　畜禽屠宰场的环境卫生、屠宰加工过程和废弃物的处置，应当符合相关卫生标准和技术规范的要求。
> 动物养殖场、畜禽屠宰场发现经检疫不合格或者病死、死因不明的动物及其产品、染疫动物的排泄物，应当送交指定场所进行无害化处理。
> 其他农产品生产场所发现有前款情形的，生产者应当在动物防疫监督机构的指导下进行无害化处理，或者送交指定场所进行无害化处理。

[第 11 条 · 屠宰场标准合规条件 · 查看 Lean 形式化](深圳市食用农产品安全条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 屠宰场标准合规条件。屠宰场的环境卫生、加工过程与废弃物处置均应符合卫生标准及技术规范。 -/
def slaughterhouseMeetsArticle11FirstParagraph
    (environment processing waste : Bool) : Bool :=
  environment && processing && waste
theorem wasteComplianceIsRequired (environment processing : Bool) :
    slaughterhouseMeetsArticle11FirstParagraph environment processing false = false := by
  cases environment <;> cases processing <;> decide
example : slaughterhouseMeetsArticle11FirstParagraph true true true = true := by decide
example : slaughterhouseMeetsArticle11FirstParagraph false true true = false := by decide
```

</details>

> 第十八条　进入各类农产品经营场所的农产品，供货人应当提供每批次农产品的合格证明或者相关检验、检疫合格证明，以及证明农产品来源的票证，并保存原件或者复印件。

[第 18 条 · 农产品入场票证 · 查看 Lean 形式化](深圳市食用农产品安全条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农产品入场票证。每批须有合格证明或者相关检验、检疫合格证明，同时提供来源票证并留存原件或复印件。 -/
def batchDocumentsMeetArticle18
    (batchCertificate inspectionCertificate originDocument originalKept copyKept : Bool) : Bool :=
  (batchCertificate || inspectionCertificate) && originDocument && (originalKept || copyKept)
theorem missingOriginDocumentFailsArticle18
    (batchCertificate inspectionCertificate originalKept copyKept : Bool) :
    batchDocumentsMeetArticle18 batchCertificate inspectionCertificate false originalKept copyKept =
      false := by cases batchCertificate <;> cases inspectionCertificate <;>
        cases originalKept <;> cases copyKept <;> decide
example : batchDocumentsMeetArticle18 false true true false true = true := by decide
example : batchDocumentsMeetArticle18 true false true false false = false := by decide
```

</details>

> 第二十七条　违反本条例第八条规定，未依法取得动物防疫合格证从事动物饲养、经营和动物产品生产、经营活动的，由动物防疫监督机构依照有关法律法规规定处罚。

[第 27 条 · 无证经营的处罚机关 · 查看 Lean 形式化](深圳市食用农产品安全条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无证经营的处罚机关。未依法取得证件且从事本条所列活动的，由动物防疫监督机构依法处罚。 -/
def article27EnforcementTriggered (coveredActivity hasCertificate : Bool) : Bool :=
  coveredActivity && !hasCertificate
theorem certificatePrecludesArticle27Trigger (coveredActivity : Bool) :
    article27EnforcementTriggered coveredActivity true = false := by cases coveredActivity <;> decide
example : article27EnforcementTriggered true false = true := by decide
example : article27EnforcementTriggered false false = false := by decide
```

</details>

### [深圳市茅洲河流域协同保护规定](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0)

索引公布日 2025-10-23。

> 第二十条　本规定自2026年1月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [深圳市义工服务条例](原文/深圳市义工服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 6 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 并列三项任务](条文补录1101.lean#L13) · [第 9 条 · 全部条件](条文补录001.lean#L14) · [第 10 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 14 条 · 义务](行为规范001.lean#L19) · [第 15 条 · 办理场合与履行记录](条文补录10701.lean#L12) · [第 16 条 · 明确事项核对](条文补录3001.lean#L12) · [第 17 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 18 条 · 义务与禁止](条文补录601.lean#L14) · [第 19 条 · 分句条件义务](条文补录601.lean#L27) · [第 20 条 · 条件义务](条文补录401.lean#L15) · [第 21 条 · 周期办理](条文补录1201.lean#L13) · [第 22 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 23 条 · 清单义务适用](条文补录2001.lean#L13) · [第 24 条 · 阶段义务](条文补录501.lean#L28) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 26 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L23) · [第 28 条 · 义务](行为规范001.lean#L27) · [第 29 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L11) · [第 30 条 · 无偿办理](条文补录1201.lean#L26) · [第 31 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L28) · [第 33 条 · 条件权利行使](条文补录901.lean#L12) · [第 34 条 · 分句条件义务](条文补录601.lean#L40) · [35](深圳市义工服务条例.lean#L11) · [第 36 条 · 完整前件与适用依据分支](条文补录14203.lean#L11) |
| [深圳市人民代表大会代表建议、批评和意见办理规定](原文/深圳市人民代表大会代表建议、批评和意见办理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 并列行为核对](条文补录2301.lean#L12) · [第 3 条 · 明确事项核对](条文补录3001.lean#L25) · [4](深圳市人民代表大会代表建议、批评和意见办理规定.lean#L11) · [第 5 条 · 组织实施主体](条文补录2201.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L34) · [第 7 条 · 义务](行为规范001.lean#L38) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 9 条 · 分项义务](条文补录301.lean#L14) · [第 10 条 · 日数余量](条文补录001.lean#L32) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 12 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 13 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L42) · [第 16 条 · 义务](行为规范001.lean#L46) · [第 17 条 · 义务](行为规范001.lean#L50) · [第 18 条 · 办理程度核对](条文补录2501.lean#L13) · [第 19 条 · 义务与禁止](条文补录601.lean#L53) · [第 20 条 · 条件义务](条文补录401.lean#L41) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 日数余量](条文补录001.lean#L47) · [第 23 条 · 分句条件义务](条文补录601.lean#L66) · [第 24 条 · 主体许可行为](条文补录901.lean#L25) · [第 25 条 · 义务](行为规范001.lean#L54) · [第 26 条 · 义务](行为规范001.lean#L58) · [第 27 条 · 主体许可行为](条文补录901.lean#L38) · [第 28 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 29 条 · 全部条件](条文补录001.lean#L61) · [第 30 条 · 阶段义务](条文补录501.lean#L41) · [第 31 条 · 条件义务](条文补录401.lean#L67) · [第 32 条 · 义务](行为规范001.lean#L62) · [第 33 条 · 条件义务](条文补录401.lean#L80) · [第 34 条 · 义务](行为规范001.lean#L66) · [第 35 条 · 义务](行为规范001.lean#L70) · [第 36 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L74) · [第 39 条 · 条件许可行为](条文补录901.lean#L51) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 41 条 · 可选行为记录](条文补录9901.lean#L12) · [第 42 条 · 何时开始施行](条文补录14204.lean#L14) |
| [深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定](原文/深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 6 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 7 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 8 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 9 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 10 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 12 条 · 听取职责核对](条文补录2801.lean#L13) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 19 条 · 阶段义务](条文补录501.lean#L54) · [20](深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.lean#L27) · [第 21 条 · 阶段义务](条文补录501.lean#L67) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 24 条 · 阶段义务](条文补录501.lean#L80) · [第 25 条 · 义务](行为规范001.lean#L81) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 28 条 · 阶段义务](条文补录501.lean#L93) · [第 29 条 · 及时办理](条文补录1201.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L85) · [第 31 条 · 阶段义务](条文补录501.lean#L106) · [第 32 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 34 条 · 期限余量](数值规则.lean#L24) · [35](深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.lean#L42) · [36](深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.lean#L56) · [第 37 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 38 条 · 明示承办与办理环节](条文补录14202.lean#L10) |
| [深圳市人民代表大会常务委员会任免国家机关工作人员条例](原文/深圳市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 4 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 6 条 · 条件义务](条文补录401.lean#L93) · [7](深圳市人民代表大会常务委员会任免国家机关工作人员条例.lean#L77) · [第 8 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 9 条 · 指定主体实际经办的核对](条文补录14403.lean#L27) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 11 条 · 备案报送与收件事实](条文补录14806.lean#L13) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 条件义务](条文补录401.lean#L106) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 16 条 · 条件义务](条文补录401.lean#L119) · [17](深圳市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11) · [第 18 条 · 过半数](条文补录101.lean#L13) · [第 19 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 20 条 · 条件许可行为](条文补录901.lean#L64) · [第 21 条 · 阶段义务](条文补录501.lean#L119) · [第 22 条 · 办理管理主体](条文补录2201.lean#L25) · [第 23 条 · 层级履行核对](条文补录4701.lean#L13) · [24](深圳市人民代表大会常务委员会任免国家机关工作人员条例.lean#L30) · [25](深圳市人民代表大会常务委员会任免国家机关工作人员条例.lean#L50) · [第 26 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 27 条 · 条件义务](条文补录401.lean#L132) · [第 28 条 · 逐年办理](条文补录1201.lean#L52) · [第 29 条 · 条件义务](条文补录401.lean#L145) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 31 条 · 机关与会议行为对应](条文补录29201.lean#L26) · [第 32 条 · 主体许可行为](条文补录901.lean#L77) · [第 33 条 · 分项义务](条文补录301.lean#L37) · [第 34 条 · 书面方式](条文补录1201.lean#L65) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 36 条 · 何时开始施行](条文补录14402.lean#L14) |
| [深圳市人民代表大会常务委员会关于代表议案办理规定](原文/深圳市人民代表大会常务委员会关于代表议案办理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [4](深圳市人民代表大会常务委员会关于代表议案办理规定.lean#L11) · [第 5 条 · 期限余量](数值规则.lean#L37) · [第 6 条 · 义务](行为规范001.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L96) · [第 8 条 · 听取职责核对](条文补录2801.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L100) · [10](深圳市人民代表大会常务委员会关于代表议案办理规定.lean#L34) · [第 11 条 · 条件义务](条文补录401.lean#L158) · [第 12 条 · 义务](行为规范001.lean#L104) · [第 13 条 · 报告报送要求](条文补录2401.lean#L11) · [第 14 条 · 报告报送要求](条文补录2401.lean#L24) · [第 15 条 · 分句条件义务](条文补录601.lean#L105) · [第 16 条 · 周期办理](条文补录1201.lean#L78) · [第 17 条 · 阶段义务](条文补录501.lean#L132) · [第 18 条 · 义务](行为规范001.lean#L108) · [第 19 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L11) · [第 20 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [21](深圳市人民代表大会常务委员会关于代表议案办理规定.lean#L49) |
| [深圳市人民代表大会常务委员会听证条例](原文/深圳市人民代表大会常务委员会听证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](深圳市人民代表大会常务委员会听证条例.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 6 条 · 任一情形](条文补录001.lean#L78) · [第 7 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 8 条 · 主体许可行为](条文补录901.lean#L90) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 比例下限](条文补录101.lean#L29) · [第 11 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [13](深圳市人民代表大会常务委员会听证条例.lean#L27) · [第 14 条 · 条件义务](条文补录401.lean#L184) · [第 15 条 · 义务](行为规范001.lean#L115) · [第 16 条 · 分句条件义务](条文补录601.lean#L118) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 决定审批主体](条文补录2201.lean#L38) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [第 24 条 · 可选行为记录](条文补录9901.lean#L31) · [第 25 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 26 条 · 选项和选项分句分别核对](条文补录10301.lean#L28) · [第 27 条 · 可选行为记录](条文补录9901.lean#L50) · [第 28 条 · 可选事项正反记录核对](条文补录9701.lean#L72) · [第 29 条 · 义务与禁止](条文补录601.lean#L144) · [第 30 条 · 任一情形](条文补录001.lean#L96) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 32 条 · 义务](行为规范001.lean#L119) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 35 条 · 并列行为核对](条文补录2301.lean#L40) · [第 36 条 · 期限余量](数值规则.lean#L50) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 38 条 · 义务限定核对·用途限定](条文补录10001.lean#L33) · [第 39 条 · 何时开始施行](条文补录14204.lean#L28) |
| [深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定](原文/深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 义务](行为规范001.lean#L126) · [3](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L11) · [4](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L27) · [5](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L40) · [第 6 条 · 条件许可行为](条文补录901.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L130) · [第 8 条 · 期限余量](数值规则.lean#L69) · [第 9 条 · 条件许可行为](条文补录901.lean#L116) · [第 10 条 · 直接负责事项](条文补录801.lean#L26) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 12 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 13 条 · 阶段义务](条文补录501.lean#L145) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [18](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L75) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L134) · [第 21 条 · 分句条件义务](条文补录601.lean#L157) · [22](深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.lean#L89) · [第 23 条 · 职责分配中的具体承办事项](条文补录21501.lean#L31) · [第 24 条 · 义务](行为规范001.lean#L138) · [第 25 条 · 义务](行为规范001.lean#L142) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 27 条 · 数量下限](条文补录101.lean#L43) · [第 28 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 30 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 31 条 · 处分对象及认定核对](条文补录14401.lean#L11) · [第 32 条 · 何时开始施行](条文补录14402.lean#L31) |
| [深圳市停车场规划建设和机动车停放管理条例](原文/深圳市停车场规划建设和机动车停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L188) · [第 8 条 · 阶段义务](条文补录501.lean#L171) · [第 9 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 10 条 · 分句条件义务](条文补录601.lean#L183) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L12) · [第 12 条 · 条件禁止](条文补录401.lean#L223) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 工作日数余量](条文补录001.lean#L145) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 19 条 · 禁止](行为规范001.lean#L192) · [第 20 条 · 分句条件义务](条文补录601.lean#L209) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 22 条 · 制定编制主体](条文补录2201.lean#L90) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 24 条 · 义务](行为规范001.lean#L196) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 27 条 · 并列两项任务](条文补录1101.lean#L26) · [第 28 条 · 数量下限](条文补录101.lean#L130) · [第 29 条 · 阶段义务](条文补录501.lean#L184) · [30](深圳市停车场规划建设和机动车停放管理条例.lean#L12) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 32 条 · 禁止](行为规范001.lean#L200) · [第 33 条 · 义务](行为规范001.lean#L204) · [第 34 条 · 数量上限](条文补录101.lean#L147) · [第 35 条 · 分项义务](条文补录301.lean#L74) · [36](深圳市停车场规划建设和机动车停放管理条例.lean#L43) · [第 37 条 · 分句条件义务](条文补录601.lean#L235) · [第 38 条 · 阶段义务](条文补录501.lean#L197) · [第 39 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L110) · [42](深圳市停车场规划建设和机动车停放管理条例.lean#L57) · [第 43 条 · 条件义务](条文补录401.lean#L249) · [第 44 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 45 条 · 倍数罚款](条文补录101.lean#L160) · [第 46 条 · 罚款区间](条文补录001.lean#L164) · [第 47 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 48 条 · 罚款区间](条文补录001.lean#L177) · [第 49 条 · 罚款上限](条文补录101.lean#L175) · [第 50 条 · 罚款区间](条文补录001.lean#L194) · [第 51 条 · 罚款区间](条文补录001.lean#L207) · [第 52 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 54 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 55 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 56 条 · 何时开始施行](条文补录14204.lean#L56) |
| [深圳市公用事业特许经营条例](原文/深圳市公用事业特许经营条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 4 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [7](深圳市公用事业特许经营条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L211) · [第 9 条 · 完整前件与可选分支](条文补录13201.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L262) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 12 条 · 清单许可适用](条文补录2001.lean#L55) · [第 13 条 · 全部条件](条文补录001.lean#L220) · [第 14 条 · 义务](行为规范001.lean#L215) · [第 15 条 · 期限余量](数值规则.lean#L98) · [第 16 条 · 分项义务](条文补录301.lean#L92) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 18 条 · 数量上限](条文补录101.lean#L188) · [第 19 条 · 事后履责分支核对](条文补录3701.lean#L124) · [第 20 条 · 主体许可行为](条文补录901.lean#L129) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 按项核对可选方式](条文补录9301.lean#L114) · [第 23 条 · 并列行为核对](条文补录2301.lean#L82) · [第 24 条 · 批准或同意等前提](条文补录501.lean#L210) · [第 25 条 · 登记备案要求](条文补录2401.lean#L37) · [第 26 条 · 公示公开要求](条文补录2401.lean#L50) · [第 27 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 30 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 31 条 · 并列行为核对](条文补录2301.lean#L96) · [第 32 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 33 条 · 登记备案要求](条文补录2401.lean#L63) · [34](深圳市公用事业特许经营条例.lean#L25) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 36 条 · 分句条件义务](条文补录601.lean#L248) · [第 37 条 · 及时办理](条文补录1201.lean#L117) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 39 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L219) · [第 42 条 · 义务](行为规范001.lean#L223) · [第 43 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 45 条 · 比例下限](条文补录101.lean#L199) · [第 46 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 47 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [49](深圳市公用事业特许经营条例.lean#L39) · [第 50 条 · 义务](行为规范001.lean#L227) · [第 51 条 · 义务](行为规范001.lean#L231) · [第 52 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 53 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 54 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 55 条 · 任一情形](条文补录001.lean#L238) · [第 56 条 · 条件义务](条文补录401.lean#L275) · [第 57 条 · 条件许可行为](条文补录901.lean#L142) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 59 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 60 条 · 直接适用与事项核对](条文补录14201.lean#L11) |
| [深圳市养犬管理条例](原文/深圳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661) | 48 | [第 1 条 · 制定目的中多项目标核对](条文补录12201.lean#L47) · [2](深圳市养犬管理条例.lean#L71) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 6 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 11 条 · 主体许可行为](条文补录901.lean#L155) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 13 条 · 日数余量](条文补录001.lean#L260) · [第 14 条 · 日数余量](条文补录001.lean#L273) · [第 15 条 · 期限余量](数值规则.lean#L111) · [第 16 条 · 日数余量](条文补录001.lean#L286) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 18 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 19 条 · 条件义务](条文补录401.lean#L288) · [第 20 条 · 明确适用的标准或规范](条文补录25501.lean#L25) · [第 21 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [22](深圳市养犬管理条例.lean#L86) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 25 条 · 主体许可行为](条文补录901.lean#L168) · [第 26 条 · 条件义务](条文补录401.lean#L301) · [第 27 条 · 明示途径核对](条文补录2701.lean#L25) · [第 28 条 · 立即办理](条文补录1201.lean#L130) · [第 29 条 · 登记备案要求](条文补录2401.lean#L76) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L238) · [33](深圳市养犬管理条例.lean#L11) · [34](深圳市养犬管理条例.lean#L29) · [35](深圳市养犬管理条例.lean#L43) · [第 36 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 37 条 · 任一情形](条文补录001.lean#L300) · [第 38 条 · 立即办理](条文补录1201.lean#L143) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 40 条 · 罚款区间](条文补录001.lean#L316) · [第 41 条 · 条件许可行为](条文补录901.lean#L181) · [第 42 条 · 罚款区间](条文补录001.lean#L329) · [第 43 条 · 罚款区间](条文补录001.lean#L342) · [第 44 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 47 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L62) · [第 48 条 · 何时开始施行](条文补录14402.lean#L45) |
| [深圳市员工工资支付条例](原文/深圳市员工工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 适用语境与禁止行为](条文补录14404.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L252) · [第 6 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 7 条 · 职责分工事项](条文补录801.lean#L56) · [第 8 条 · 义务](行为规范001.lean#L256) · [第 9 条 · 义务](行为规范001.lean#L260) · [第 10 条 · 数量上限](条文补录101.lean#L265) · [第 11 条 · 数量上限](条文补录101.lean#L277) · [第 12 条 · 数量上限](条文补录101.lean#L290) · [第 13 条 · 期限余量](数值规则.lean#L137) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 15 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [17](深圳市员工工资支付条例.lean#L11) · [第 18 条 · 任一情形](条文补录001.lean#L414) · [19](深圳市员工工资支付条例.lean#L26) · [20](深圳市员工工资支付条例.lean#L45) · [第 21 条 · 条件义务](条文补录401.lean#L379) · [第 22 条 · 条件义务](条文补录401.lean#L392) · [第 23 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 24 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 25 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L11) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 27 条 · 任一情形](条文补录001.lean#L430) · [第 28 条 · 分句条件义务](条文补录601.lean#L287) · [第 29 条 · 可选事项明示除外核对](条文补录8601.lean#L83) · [第 30 条 · 适用语境与履行义务](条文补录14404.lean#L28) · [第 31 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L28) · [第 32 条 · 分句条件义务](条文补录601.lean#L300) · [第 33 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 35 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 36 条 · 并列义务](条文补录401.lean#L405) · [37](深圳市员工工资支付条例.lean#L70) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 39 条 · 义务](行为规范001.lean#L264) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L268) · [第 42 条 · 阶段义务](条文补录501.lean#L249) · [43](深圳市员工工资支付条例.lean#L84) · [第 44 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 45 条 · 任一情形](条文补录001.lean#L448) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 47 条 · 条件权利行使](条文补录901.lean#L246) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 49 条 · 依法许可事项核对](条文补录5501.lean#L26) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 51 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 52 条 · 罚款区间](条文补录001.lean#L465) · [第 53 条 · 罚款区间](条文补录001.lean#L481) · [第 54 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 55 条 · 条件许可行为](条文补录901.lean#L259) · [第 56 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 58 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 59 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 60 条 · 何时开始施行](条文补录14402.lean#L59) |
| [深圳市学校安全管理条例](原文/深圳市学校安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 分项义务](条文补录301.lean#L135) · [第 6 条 · 分项义务](条文补录301.lean#L157) · [第 7 条 · 分项义务](条文补录301.lean#L176) · [第 8 条 · 分项义务](条文补录301.lean#L193) · [第 9 条 · 分项义务](条文补录301.lean#L210) · [第 10 条 · 普遍义务](条文补录701.lean#L14) · [第 11 条 · 义务](行为规范001.lean#L275) · [第 12 条 · 义务](行为规范001.lean#L279) · [第 13 条 · 并列两项任务](条文补录1101.lean#L52) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [15](深圳市学校安全管理条例.lean#L11) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 18 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 19 条 · 及时办理](条文补录1201.lean#L156) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 21 条 · 条件义务](条文补录401.lean#L418) · [第 22 条 · 分句条件义务](条文补录601.lean#L339) · [第 23 条 · 条件禁止](条文补录401.lean#L431) · [第 24 条 · 义务](行为规范001.lean#L283) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 26 条 · 义务](行为规范001.lean#L287) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 29 条 · 工作日数余量](条文补录001.lean#L498) · [第 30 条 · 条件禁止](条文补录401.lean#L444) · [第 31 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 32 条 · 并列义务](条文补录401.lean#L457) · [第 33 条 · 义务](行为规范001.lean#L291) · [第 34 条 · 前件合读与禁止行为](条文补录15301.lean#L209) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 38 条 · 义务](行为规范001.lean#L295) · [第 39 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 40 条 · 条件下的义务与禁止](条文补录601.lean#L352) · [第 41 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 43 条 · 义务](行为规范001.lean#L299) · [第 44 条 · 数量下限](条文补录101.lean#L301) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [46](深圳市学校安全管理条例.lean#L26) · [第 47 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 48 条 · 制定文件](条文补录1601.lean#L25) · [第 49 条 · 条件义务](条文补录401.lean#L470) · [第 50 条 · 并列义务](条文补录401.lean#L483) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [52](深圳市学校安全管理条例.lean#L50) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 54 条 · 及时办理](条文补录1201.lean#L182) · [第 55 条 · 阶段义务](条文补录501.lean#L262) · [第 56 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 57 条 · 期限余量](数值规则.lean#L150) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 60 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 62 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 63 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 64 条 · 可选行为逐份记录核对](条文补录9101.lean#L84) · [第 65 条 · 何时开始施行](条文补录14204.lean#L84) |
| [深圳市安全管理条例](原文/深圳市安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 4 条 · 并列义务](条文补录401.lean#L496) · [第 5 条 · 义务](行为规范001.lean#L306) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 11 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 13 条 · 职责分工事项](条文补录801.lean#L86) · [第 14 条 · 义务](行为规范001.lean#L310) · [第 15 条 · 分句条件义务](条文补录601.lean#L378) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 21 条 · 义务](行为规范001.lean#L314) · [第 22 条 · 期限余量](数值规则.lean#L164) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L281) · [第 24 条 · 条件禁止](条文补录401.lean#L522) · [第 25 条 · 义务](行为规范001.lean#L318) · [26](深圳市安全管理条例.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L535) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 29 条 · 禁止](行为规范001.lean#L322) · [第 30 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 33 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 34 条 · 工作日数余量](条文补录001.lean#L514) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 36 条 · 鼓励事项](条文补录1501.lean#L12) · [第 37 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [38](深圳市安全管理条例.lean#L24) · [39](深圳市安全管理条例.lean#L37) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 41 条 · 立即办理](条文补录1201.lean#L195) · [第 42 条 · 清单义务适用](条文补录2001.lean#L69) · [第 43 条 · 义务](行为规范001.lean#L326) · [第 44 条 · 义务](行为规范001.lean#L330) · [第 45 条 · 加强工作](条文补录1701.lean#L12) · [第 46 条 · 并列行为核对](条文补录2301.lean#L152) · [第 47 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 48 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 49 条 · 登记备案要求](条文补录2401.lean#L128) · [第 50 条 · 并列义务](条文补录401.lean#L548) · [第 51 条 · 立即办理](条文补录1201.lean#L208) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 53 条 · 罚款区间](条文补录001.lean#L536) · [第 54 条 · 罚款区间](条文补录001.lean#L549) · [第 55 条 · 罚款区间](条文补录001.lean#L562) · [第 56 条 · 限期指令核对](条文补录2601.lean#L12) · [第 57 条 · 罚款区间](条文补录001.lean#L576) · [第 58 条 · 罚款区间](条文补录001.lean#L589) · [第 59 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 60 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 61 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L83) · [第 62 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 63 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 64 条 · 何时开始施行](条文补录14204.lean#L98) |
| [深圳市实施《中华人民共和国人民调解法》办法](原文/深圳市实施《中华人民共和国人民调解法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b) | 23 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L65) · [第 2 条 · 制定编制主体](条文补录2201.lean#L116) · [第 3 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 4 条 · 支持职责核对](条文补录2801.lean#L78) · [第 5 条 · 分项义务](条文补录301.lean#L227) · [第 6 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 7 条 · 制定编制主体](条文补录2201.lean#L129) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L222) · [第 11 条 · 期限余量](数值规则.lean#L179) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 13 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 14 条 · 阶段义务](条文补录501.lean#L275) · [第 15 条 · 数量下限](条文补录101.lean#L313) · [第 16 条 · 条件义务](条文补录401.lean#L561) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 18 条 · 条件许可行为](条文补录901.lean#L272) · [第 19 条 · 并列义务](条文补录401.lean#L574) · [20](深圳市实施《中华人民共和国人民调解法》办法.lean#L11) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 22 条 · 条件义务](条文补录401.lean#L587) · [第 23 条 · 何时开始施行](条文补录14204.lean#L112) |
| [深圳市实施《中华人民共和国人民防空法》办法](原文/深圳市实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2) | 55 | [1](深圳市实施《中华人民共和国人民防空法》办法.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L250) · [3](深圳市实施《中华人民共和国人民防空法》办法.lean#L26) · [4](深圳市实施《中华人民共和国人民防空法》办法.lean#L41) · [5](深圳市实施《中华人民共和国人民防空法》办法.lean#L59) · [第 6 条 · 并列义务](条文补录401.lean#L600) · [7](深圳市实施《中华人民共和国人民防空法》办法.lean#L74) · [8](深圳市实施《中华人民共和国人民防空法》办法.lean#L90) · [9](深圳市实施《中华人民共和国人民防空法》办法.lean#L117) · [第 10 条 · 义务](行为规范001.lean#L337) · [11](深圳市实施《中华人民共和国人民防空法》办法.lean#L134) · [第 12 条 · 同一事项的多项并列要求](条文补录32002.lean#L8) · [13](深圳市实施《中华人民共和国人民防空法》办法.lean#L150) · [14](深圳市实施《中华人民共和国人民防空法》办法.lean#L165) · [15](深圳市实施《中华人民共和国人民防空法》办法.lean#L180) · [16](深圳市实施《中华人民共和国人民防空法》办法.lean#L203) · [17](深圳市实施《中华人民共和国人民防空法》办法.lean#L512) · [18](深圳市实施《中华人民共和国人民防空法》办法.lean#L218) · [第 19 条 · 工作日数余量](条文补录001.lean#L602) · [20](深圳市实施《中华人民共和国人民防空法》办法.lean#L237) · [第 21 条 · 制定编制主体](条文补录2201.lean#L142) · [22](深圳市实施《中华人民共和国人民防空法》办法.lean#L253) · [23](深圳市实施《中华人民共和国人民防空法》办法.lean#L271) · [24](深圳市实施《中华人民共和国人民防空法》办法.lean#L286) · [25](深圳市实施《中华人民共和国人民防空法》办法.lean#L301) · [26](深圳市实施《中华人民共和国人民防空法》办法.lean#L317) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [28](深圳市实施《中华人民共和国人民防空法》办法.lean#L332) · [29](深圳市实施《中华人民共和国人民防空法》办法.lean#L348) · [第 30 条 · 可选行为记录](条文补录9901.lean#L88) · [第 31 条 · 分句条件义务](条文补录601.lean#L417) · [第 32 条 · 条件权利行使](条文补录901.lean#L285) · [第 33 条 · 条件义务](条文补录401.lean#L613) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L430) · [35](深圳市实施《中华人民共和国人民防空法》办法.lean#L363) · [第 36 条 · 行政区域与归属范围](条文补录32001.lean#L8) · [第 37 条 · 分句条件义务](条文补录601.lean#L443) · [38](深圳市实施《中华人民共和国人民防空法》办法.lean#L380) · [39](深圳市实施《中华人民共和国人民防空法》办法.lean#L395) · [40](深圳市实施《中华人民共和国人民防空法》办法.lean#L420) · [41](深圳市实施《中华人民共和国人民防空法》办法.lean#L436) · [42](深圳市实施《中华人民共和国人民防空法》办法.lean#L452) · [第 43 条 · 并列义务](条文补录401.lean#L626) · [第 44 条 · 义务](行为规范001.lean#L341) · [45](深圳市实施《中华人民共和国人民防空法》办法.lean#L467) · [第 46 条 · 并列两项任务](条文补录1101.lean#L78) · [第 47 条 · 罚款区间](数值规则.lean#L198) · [48](深圳市实施《中华人民共和国人民防空法》办法.lean#L486) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 50 条 · 罚款区间](条文补录001.lean#L616) · [第 51 条 · 罚款区间](条文补录001.lean#L632) · [第 52 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 53 条 · 条件义务](条文补录401.lean#L639) · [第 54 条 · 制定文件](条文补录1601.lean#L64) · [第 55 条 · 何时开始施行](条文补录14204.lean#L126) |
| [深圳市实施《中华人民共和国工会法》办法](原文/深圳市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 4 条 · 办理程度核对](条文补录2501.lean#L52) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L236) · [第 7 条 · 条件义务](条文补录401.lean#L652) · [第 8 条 · 分句条件义务](条文补录601.lean#L469) · [第 9 条 · 并列义务](条文补录401.lean#L665) · [第 10 条 · 直接负责事项](条文补录801.lean#L101) · [第 11 条 · 条件义务](条文补录401.lean#L678) · [第 12 条 · 任一情形](条文补录001.lean#L651) · [第 13 条 · 数量下限](条文补录101.lean#L325) · [第 14 条 · 条件许可行为](条文补录901.lean#L298) · [第 15 条 · 条件义务](条文补录401.lean#L691) · [第 16 条 · 并列分句核对禁止与禁止](条文补录16501.lean#L30) · [第 17 条 · 清单职权适用](条文补录2001.lean#L83) · [第 18 条 · 分项义务](条文补录301.lean#L266) · [第 19 条 · 分项义务](条文补录301.lean#L295) · [第 20 条 · 分句条件义务](条文补录601.lean#L482) · [第 21 条 · 办理程度核对](条文补录2501.lean#L65) · [第 22 条 · 周期办理](条文补录1201.lean#L221) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 24 条 · 义务](行为规范001.lean#L348) · [第 25 条 · 义务事项明示除外核对](条文补录8601.lean#L101) · [第 26 条 · 督促职责核对](条文补录2801.lean#L91) · [第 27 条 · 条件许可行为](条文补录901.lean#L311) · [第 28 条 · 可选行为记录](条文补录9901.lean#L107) · [第 29 条 · 阶段义务](条文补录501.lean#L288) · [第 30 条 · 期限余量](数值规则.lean#L211) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 34 条 · 条件义务](条文补录401.lean#L704) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L352) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 39 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 40 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 41 条 · 按项核对办理要求](条文补录9301.lean#L148) · [42](深圳市实施《中华人民共和国工会法》办法.lean#L11) · [第 43 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 44 条 · 禁止事项正反记录核对](条文补录9701.lean#L272) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 46 条 · 可选行为及其限定核对](条文补录7601.lean#L156) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 48 条 · 及时办理](条文补录1201.lean#L234) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 50 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 52 条 · 任一情形](条文补录001.lean#L668) · [53](深圳市实施《中华人民共和国工会法》办法.lean#L25) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 55 条 · 可选行为记录](条文补录9901.lean#L126) · [第 56 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 57 条 · 何时开始施行](条文补录14204.lean#L140) |
| [深圳市市、区人民代表大会常务委员会执法检查条例](原文/深圳市市、区人民代表大会常务委员会执法检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 两条可选路径核对](条文补录5301.lean#L81) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 4 条 · 并列义务](条文补录401.lean#L717) · [第 5 条 · 制定文件](条文补录1601.lean#L90) · [第 6 条 · 主体许可行为](条文补录901.lean#L324) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 8 条 · 工作日数余量](条文补录001.lean#L686) · [第 9 条 · 条件义务](条文补录401.lean#L730) · [第 10 条 · 阶段义务](条文补录501.lean#L301) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L250) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L264) · [第 13 条 · 清单职责适用](条文补录2001.lean#L97) · [第 14 条 · 分项义务](条文补录301.lean#L319) · [第 15 条 · 期限余量](数值规则.lean#L225) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 17 条 · 社会公开](条文补录1201.lean#L260) · [第 18 条 · 分项义务](条文补录301.lean#L339) · [第 19 条 · 可选办理方式](条文补录3101.lean#L278) · [第 20 条 · 分项义务](条文补录301.lean#L359) · [第 21 条 · 工作日数余量](条文补录001.lean#L701) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 23 条 · 按项核对可选方式](条文补录9301.lean#L165) · [24](深圳市市、区人民代表大会常务委员会执法检查条例.lean#L11) · [第 25 条 · 同一记录可选事项核对](条文补录6701.lean#L91) · [第 26 条 · 分句条件义务](条文补录601.lean#L495) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 28 条 · 可选行为记录](条文补录9901.lean#L145) · [第 29 条 · 分项义务](条文补录301.lean#L381) · [第 30 条 · 完整前件与应办分支](条文补录14801.lean#L11) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 32 条 · 何时开始施行](条文补录14204.lean#L154) |
| [深圳市建设工程质量管理条例](原文/深圳市建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 并列义务](条文补录401.lean#L808) · [6](深圳市建设工程质量管理条例.lean#L11) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 8 条 · 职责分工事项](条文补录801.lean#L131) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 10 条 · 并列义务](条文补录401.lean#L821) · [第 11 条 · 明列依据与可选行为核对](条文补录7401.lean#L56) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 14 条 · 日数余量](条文补录001.lean#L752) · [第 15 条 · 义务](行为规范001.lean#L394) · [第 16 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 17 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 19 条 · 阶段义务](条文补录501.lean#L314) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 22 条 · 分项义务](条文补录301.lean#L401) · [第 23 条 · 禁止事项明示除外核对](条文补录8601.lean#L119) · [第 24 条 · 参加职责核对](条文补录2801.lean#L104) · [第 25 条 · 制定编制主体](条文补录2201.lean#L181) · [第 26 条 · 义务](行为规范001.lean#L398) · [第 27 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L28) · [第 28 条 · 义务](行为规范001.lean#L402) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 30 条 · 义务](行为规范001.lean#L406) · [第 31 条 · 义务](行为规范001.lean#L410) · [第 32 条 · 义务](行为规范001.lean#L414) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 34 条 · 立即办理](条文补录1201.lean#L273) · [第 35 条 · 事前履责分支核对](条文补录3701.lean#L250) · [第 36 条 · 义务](行为规范001.lean#L418) · [第 37 条 · 义务](行为规范001.lean#L422) · [第 38 条 · 义务](行为规范001.lean#L426) · [第 39 条 · 条件义务](条文补录401.lean#L834) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 41 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 42 条 · 禁止](行为规范001.lean#L430) · [第 43 条 · 可选行为记录](条文补录9901.lean#L164) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 46 条 · 义务](行为规范001.lean#L434) · [第 47 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 48 条 · 义务与禁止](条文补录601.lean#L547) · [第 49 条 · 义务](行为规范001.lean#L438) · [第 50 条 · 并列义务](条文补录401.lean#L847) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [52](深圳市建设工程质量管理条例.lean#L31) · [第 53 条 · 义务](行为规范001.lean#L442) · [第 54 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 55 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 56 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 57 条 · 日数余量](条文补录001.lean#L769) · [第 58 条 · 期限余量](数值规则.lean#L252) · [第 59 条 · 日数余量](条文补录001.lean#L783) · [第 60 条 · 阶段义务](条文补录501.lean#L327) · [第 61 条 · 数量下限](条文补录101.lean#L338) · [第 62 条 · 条件义务](条文补录401.lean#L860) · [第 63 条 · 制定编制主体](条文补录2201.lean#L194) · [第 64 条 · 日数余量](条文补录001.lean#L797) · [第 65 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L164) · [第 66 条 · 并列行为核对](条文补录2301.lean#L166) · [第 67 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 68 条 · 事项发生阶段核对](条文补录7001.lean#L116) · [第 69 条 · 任一情形](条文补录001.lean#L814) · [第 70 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 71 条 · 任一情形](条文补录001.lean#L830) · [第 72 条 · 罚款区间](条文补录001.lean#L846) · [73](深圳市建设工程质量管理条例.lean#L46) · [第 74 条 · 罚款区间](条文补录001.lean#L859) · [第 75 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L101) · [第 76 条 · 罚款区间](条文补录001.lean#L872) · [第 77 条 · 罚款区间](条文补录001.lean#L885) · [第 78 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L119) · [第 79 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 81 条 · 处理依据转引核对](条文补录13701.lean#L101) · [82](深圳市建设工程质量管理条例.lean#L59) |
| [深圳市法律援助条例](原文/深圳市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L420) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [4](深圳市法律援助条例.lean#L11) · [5](深圳市法律援助条例.lean#L33) · [第 6 条 · 义务](行为规范001.lean#L449) · [第 7 条 · 义务](行为规范001.lean#L453) · [8](深圳市法律援助条例.lean#L53) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 17 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 18 条 · 列举情形之一](条文补录301.lean#L436) · [第 19 条 · 办理管理主体](条文补录2201.lean#L207) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 21 条 · 日数余量](条文补录001.lean#L898) · [第 22 条 · 条件义务](条文补录401.lean#L873) · [第 23 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 25 条 · 工作日数余量](条文补录001.lean#L916) · [第 26 条 · 工作日数余量](条文补录001.lean#L930) · [第 27 条 · 日数余量](条文补录001.lean#L945) · [第 28 条 · 工作日数余量](条文补录001.lean#L958) · [第 29 条 · 期限余量](数值规则.lean#L265) · [第 30 条 · 分项义务](条文补录301.lean#L454) · [第 31 条 · 义务](行为规范001.lean#L457) · [第 32 条 · 列举情形之一](条文补录301.lean#L474) · [第 33 条 · 阶段义务](条文补录501.lean#L340) · [第 34 条 · 义务](行为规范001.lean#L461) · [35](深圳市法律援助条例.lean#L69) · [第 36 条 · 义务](行为规范001.lean#L465) · [第 37 条 · 任一情形](条文补录001.lean#L971) · [第 38 条 · 义务](行为规范001.lean#L469) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 41 条 · 分句条件义务](条文补录601.lean#L560) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 43 条 · 工作日数余量](条文补录001.lean#L988) · [第 44 条 · 主体许可行为](条文补录901.lean#L363) · [第 45 条 · 清单义务适用](条文补录2001.lean#L125) · [第 46 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 47 条 · 阶段义务](条文补录501.lean#L353) · [第 48 条 · 书面方式](条文补录1201.lean#L312) · [第 49 条 · 分句条件义务](条文补录601.lean#L573) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L103) · [51](深圳市法律援助条例.lean#L85) · [第 52 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 53 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 54 条 · 条件许可行为](条文补录901.lean#L376) · [第 55 条 · 完整前件与可选分支](条文补录13201.lean#L45) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 57 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 58 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 59 条 · 何时开始施行](条文补录14204.lean#L196) |
| [深圳市海上交通安全条例](原文/深圳市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 义务](行为规范001.lean#L476) · [4](深圳市海上交通安全条例.lean#L11) · [第 5 条 · 并列依据核对](条文补录2301.lean#L180) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 9 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 10 条 · 并列行为核对](条文补录2301.lean#L194) · [第 11 条 · 义务](行为规范001.lean#L480) · [第 12 条 · 阶段义务](条文补录501.lean#L366) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 15 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 17 条 · 清单义务适用](条文补录2001.lean#L139) · [第 18 条 · 任一情形](条文补录001.lean#L1001) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 20 条 · 义务](行为规范001.lean#L484) · [第 21 条 · 列举情形之一](条文补录301.lean#L498) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 23 条 · 条件义务](条文补录401.lean#L886) · [第 24 条 · 数量上限](条文补录101.lean#L350) · [第 25 条 · 条件义务](条文补录401.lean#L899) · [第 26 条 · 条件义务](条文补录401.lean#L912) · [第 27 条 · 分句条件义务](条文补录601.lean#L612) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 29 条 · 并列两项任务](条文补录1101.lean#L104) · [30](深圳市海上交通安全条例.lean#L30) · [第 31 条 · 及时办理](条文补录1201.lean#L325) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L169) · [33](深圳市海上交通安全条例.lean#L45) · [第 34 条 · 义务](行为规范001.lean#L488) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 37 条 · 条件义务](条文补录401.lean#L925) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 42 条 · 阶段义务](条文补录501.lean#L379) · [第 43 条 · 条件义务](条文补录401.lean#L938) · [第 44 条 · 任一情形](条文补录001.lean#L1018) · [第 45 条 · 及时办理](条文补录1201.lean#L351) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 47 条 · 分句条件义务](条文补录601.lean#L651) · [第 48 条 · 义务](行为规范001.lean#L492) · [第 49 条 · 义务](行为规范001.lean#L496) · [第 50 条 · 阶段义务](条文补录501.lean#L392) · [第 51 条 · 阶段义务](条文补录501.lean#L405) · [第 52 条 · 及时办理](条文补录1201.lean#L364) · [第 53 条 · 义务](行为规范001.lean#L500) · [第 54 条 · 义务](行为规范001.lean#L504) · [第 55 条 · 义务](行为规范001.lean#L508) · [第 56 条 · 阶段义务](条文补录501.lean#L418) · [第 57 条 · 日数余量](条文补录001.lean#L1036) · [第 58 条 · 罚款区间](条文补录001.lean#L1049) · [第 59 条 · 任一情形](条文补录001.lean#L1075) · [第 60 条 · 罚款区间](条文补录001.lean#L1090) · [第 61 条 · 罚款区间](条文补录001.lean#L1103) · [第 62 条 · 罚款区间](条文补录001.lean#L1125) · [第 63 条 · 罚款区间](条文补录001.lean#L1138) · [第 64 条 · 罚款区间](条文补录001.lean#L1151) · [第 65 条 · 罚款区间](数值规则.lean#L280) · [第 66 条 · 罚款区间](条文补录001.lean#L1166) · [第 67 条 · 条件许可行为](条文补录901.lean#L389) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 69 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [第 70 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 71 条 · 何时开始施行](条文补录14204.lean#L210) |
| [深圳市涉案物品价格鉴证条例](原文/深圳市涉案物品价格鉴证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [5](深圳市涉案物品价格鉴证条例.lean#L11) · [第 6 条 · 适用语境与禁止行为](条文补录14807.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L951) · [第 8 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 12 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [17](深圳市涉案物品价格鉴证条例.lean#L28) · [第 18 条 · 并列行为核对](条文补录2301.lean#L208) · [第 19 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 20 条 · 分句条件义务](条文补录601.lean#L664) · [第 21 条 · 义务限定核对·实施方](条文补录10001.lean#L54) · [第 22 条 · 条件许可行为](条文补录901.lean#L402) · [第 23 条 · 适用语境与履行义务](条文补录14807.lean#L28) · [第 24 条 · 期限余量](数值规则.lean#L293) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 26 条 · 前件合读与选择办理](条文补录15301.lean#L353) · [第 27 条 · 日数余量](条文补录001.lean#L1179) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 29 条 · 工作日数余量](条文补录001.lean#L1193) · [第 30 条 · 工作日数余量](条文补录001.lean#L1207) · [第 31 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [32](深圳市涉案物品价格鉴证条例.lean#L44) · [第 33 条 · 完整前件与排除分支](条文补录13201.lean#L79) · [第 34 条 · 完整前件与应办分支](条文补录14801.lean#L28) · [第 35 条 · 罚款上限](条文补录101.lean#L361) · [第 36 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L137) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 38 条 · 处分对象及认定核对](条文补录14802.lean#L11) · [第 39 条 · 何时开始施行](条文补录14204.lean#L224) |
| [深圳市生态公益林条例](原文/深圳市生态公益林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 义务](行为规范001.lean#L515) · [第 5 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L519) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 8 条 · 比例下限](条文补录101.lean#L372) · [第 9 条 · 办理管理主体](条文补录2201.lean#L220) · [第 10 条 · 并列义务](条文补录401.lean#L964) · [第 11 条 · 义务](行为规范001.lean#L523) · [第 12 条 · 制定编制主体](条文补录2201.lean#L233) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L102) · [第 14 条 · 制定编制主体](条文补录2201.lean#L246) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 16 条 · 条件义务](条文补录401.lean#L977) · [第 17 条 · 义务](行为规范001.lean#L527) · [第 18 条 · 义务](行为规范001.lean#L531) · [第 19 条 · 立即办理](条文补录1201.lean#L377) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [21](深圳市生态公益林条例.lean#L11) · [22](深圳市生态公益林条例.lean#L24) · [23](深圳市生态公益林条例.lean#L37) · [24](深圳市生态公益林条例.lean#L50) · [25](深圳市生态公益林条例.lean#L63) · [第 26 条 · 倍数罚款](条文补录101.lean#L386) · [第 27 条 · 倍数罚款](条文补录101.lean#L400) · [第 28 条 · 倍数罚款](条文补录101.lean#L414) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 30 条 · 罚款区间](数值规则.lean#L306) · [第 31 条 · 任一情形](条文补录001.lean#L1221) · [32](深圳市生态公益林条例.lean#L76) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L221) · [34](深圳市生态公益林条例.lean#L89) |
| [深圳市生活垃圾分类管理条例](原文/深圳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 5 条 · 义务](行为规范001.lean#L538) · [第 6 条 · 鼓励事项](条文补录1501.lean#L82) · [第 7 条 · 职责分工事项](条文补录801.lean#L161) · [第 8 条 · 义务](行为规范001.lean#L542) · [第 9 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L516) · [第 11 条 · 义务](行为规范001.lean#L546) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 14 条 · 义务](行为规范001.lean#L550) · [第 15 条 · 义务](行为规范001.lean#L554) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 18 条 · 实际情况和需要核对](条文补录7401.lean#L86) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L216) · [第 20 条 · 分项义务](条文补录301.lean#L538) · [第 21 条 · 会同职责核对](条文补录2801.lean#L117) · [第 22 条 · 义务](行为规范001.lean#L558) · [第 23 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L92) · [第 24 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 27 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 29 条 · 会同办理义务核对](条文补录4401.lean#L12) · [30](深圳市生活垃圾分类管理条例.lean#L11) · [第 31 条 · 分项义务](条文补录301.lean#L559) · [第 32 条 · 义务](行为规范001.lean#L562) · [第 33 条 · 鼓励事项](条文补录1501.lean#L96) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 35 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 36 条 · 并列义务](条文补录401.lean#L990) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [38](深圳市生活垃圾分类管理条例.lean#L30) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 40 条 · 阶段义务](条文补录501.lean#L431) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 42 条 · 条件禁止](条文补录401.lean#L1003) · [第 43 条 · 义务](行为规范001.lean#L566) · [第 44 条 · 鼓励事项](条文补录1501.lean#L110) · [第 45 条 · 禁止](行为规范001.lean#L570) · [第 46 条 · 支持事项](条文补录1501.lean#L124) · [第 47 条 · 会同办理](条文补录1201.lean#L403) · [第 48 条 · 义务](行为规范001.lean#L574) · [第 49 条 · 并列三项任务](条文补录1101.lean#L117) · [第 50 条 · 并列三项任务](条文补录1101.lean#L130) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 54 条 · 可选行为逐份记录核对](条文补录9101.lean#L120) · [第 55 条 · 条件许可行为](条文补录901.lean#L415) · [第 56 条 · 层级履行核对](条文补录4701.lean#L43) · [第 57 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 58 条 · 并列义务](条文补录401.lean#L1016) · [第 59 条 · 并列义务](条文补录401.lean#L1029) · [第 60 条 · 并列义务](条文补录401.lean#L1042) · [第 61 条 · 并列义务](条文补录401.lean#L1055) · [第 62 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 63 条 · 义务](行为规范001.lean#L578) · [第 64 条 · 阶段义务](条文补录501.lean#L444) · [第 65 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 66 条 · 罚款区间](条文补录001.lean#L1238) · [第 67 条 · 罚款区间](条文补录001.lean#L1252) · [第 68 条 · 罚款区间](数值规则.lean#L323) · [第 69 条 · 罚款区间](条文补录001.lean#L1271) · [第 70 条 · 罚款区间](条文补录001.lean#L1290) · [第 71 条 · 罚款区间](条文补录001.lean#L1303) · [第 72 条 · 罚款区间](条文补录001.lean#L1323) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 74 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 75 条 · 何时开始施行](条文补录001.lean#L1339) |
| [深圳市畜禽屠宰与检疫检验管理条例](原文/深圳市畜禽屠宰与检疫检验管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7) | 39 | [1](深圳市畜禽屠宰与检疫检验管理条例.lean#L11) · [2](深圳市畜禽屠宰与检疫检验管理条例.lean#L26) · [3](深圳市畜禽屠宰与检疫检验管理条例.lean#L42) · [4](深圳市畜禽屠宰与检疫检验管理条例.lean#L68) · [5](深圳市畜禽屠宰与检疫检验管理条例.lean#L85) · [第 6 条 · 日数余量](条文补录001.lean#L1352) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L208) · [8](深圳市畜禽屠宰与检疫检验管理条例.lean#L100) · [9](深圳市畜禽屠宰与检疫检验管理条例.lean#L123) · [第 10 条 · 制定编制主体](条文补录2201.lean#L259) · [第 11 条 · 分项义务](条文补录301.lean#L578) · [12](深圳市畜禽屠宰与检疫检验管理条例.lean#L138) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 15 条 · 期限余量](数值规则.lean#L336) · [16](深圳市畜禽屠宰与检疫检验管理条例.lean#L153) · [17](深圳市畜禽屠宰与检疫检验管理条例.lean#L169) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [19](深圳市畜禽屠宰与检疫检验管理条例.lean#L185) · [第 20 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 21 条 · 全部条件](条文补录001.lean#L1366) · [22](深圳市畜禽屠宰与检疫检验管理条例.lean#L202) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L416) · [第 24 条 · 禁止](行为规范001.lean#L585) · [25](深圳市畜禽屠宰与检疫检验管理条例.lean#L217) · [第 26 条 · 罚款区间](条文补录001.lean#L1385) · [第 27 条 · 限期指令核对](条文补录2601.lean#L40) · [第 28 条 · 罚款区间](条文补录001.lean#L1399) · [第 29 条 · 罚款区间](条文补录001.lean#L1412) · [第 30 条 · 倍数罚款](条文补录101.lean#L429) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 32 条 · 罚款区间](条文补录001.lean#L1426) · [第 33 条 · 罚款区间](条文补录001.lean#L1439) · [34](深圳市畜禽屠宰与检疫检验管理条例.lean#L232) · [第 35 条 · 倍数罚款](条文补录101.lean#L443) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 38 条 · 另有规定转致核对](条文补录3301.lean#L40) · [39](深圳市畜禽屠宰与检疫检验管理条例.lean#L249) |
| [深圳市职业训练条例](原文/深圳市职业训练条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L131) · [第 4 条 · 结合关系核对](条文补录2701.lean#L64) · [第 5 条 · 义务](行为规范001.lean#L592) · [第 6 条 · 义务](行为规范001.lean#L596) · [第 7 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [9](深圳市职业训练条例.lean#L11) · [第 10 条 · 职责清单中适用项目的记录](条文补录12801.lean#L63) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 12 条 · 期限余量](数值规则.lean#L350) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 14 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 17 条 · 义务](行为规范001.lean#L600) · [第 18 条 · 义务](行为规范001.lean#L604) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 20 条 · 义务](行为规范001.lean#L608) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 22 条 · 明确事项核对](条文补录3001.lean#L64) · [第 23 条 · 符合要求核对](条文补录3801.lean#L40) · [第 24 条 · 条件许可行为](条文补录901.lean#L428) · [第 25 条 · 衔接关系核对](条文补录2701.lean#L90) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 27 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [28](深圳市职业训练条例.lean#L34) · [第 29 条 · 义务](行为规范001.lean#L612) · [第 30 条 · 义务](行为规范001.lean#L616) · [第 31 条 · 义务](行为规范001.lean#L620) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 34 条 · 限期指令核对](条文补录2601.lean#L54) · [第 35 条 · 罚款区间](条文补录001.lean#L1454) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 38 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 40 条 · 何时开始施行](条文补录14204.lean#L252) |
| [深圳市节约用水条例](原文/深圳市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 3 条 · 义务](行为规范001.lean#L627) · [第 4 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 5 条 · 分项义务](条文补录301.lean#L598) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 7 条 · 并列两项任务](条文补录1101.lean#L143) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L80) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 10 条 · 报批后两项程序核对](条文补录4501.lean#L51) · [第 11 条 · 报批后两项程序核对](条文补录4501.lean#L64) · [第 12 条 · 义务](行为规范001.lean#L631) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 14 条 · 决定审批主体](条文补录2201.lean#L272) · [第 15 条 · 期限余量](数值规则.lean#L363) · [第 16 条 · 义务接收对象核对](条文补录2901.lean#L82) · [17](深圳市节约用水条例.lean#L11) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 19 条 · 义务](行为规范001.lean#L635) · [第 20 条 · 选项和选项分句分别核对](条文补录10301.lean#L108) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 22 条 · 可选行为逐份记录核对](条文补录9101.lean#L174) · [第 23 条 · 制定编制主体](条文补录2201.lean#L285) · [第 24 条 · 报告报送要求](条文补录2401.lean#L154) · [第 25 条 · 阶段义务](条文补录501.lean#L457) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 27 条 · 义务](行为规范001.lean#L639) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L320) · [第 30 条 · 义务](行为规范001.lean#L643) · [第 31 条 · 明示途径核对](条文补录2701.lean#L103) · [第 32 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 33 条 · 条件义务](条文补录401.lean#L1068) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 36 条 · 并列义务](条文补录401.lean#L1081) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 38 条 · 义务](行为规范001.lean#L647) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 41 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 43 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L45) · [第 44 条 · 鼓励事项](条文补录1501.lean#L138) · [第 45 条 · 任一情形](条文补录001.lean#L1467) · [第 46 条 · 罚款区间](条文补录001.lean#L1486) · [第 47 条 · 任一情形](条文补录001.lean#L1502) · [第 48 条 · 罚款区间](条文补录001.lean#L1522) · [第 49 条 · 条件许可行为](条文补录901.lean#L441) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 51 条 · 可选行为逐份记录核对](条文补录9101.lean#L192) · [第 52 条 · 何时开始施行](条文补录14204.lean#L266) |
| [深圳市食用农产品安全条例](原文/深圳市食用农产品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 法律行政法规转致](条文补录1001.lean#L338) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 义务](行为规范001.lean#L712) · [第 6 条 · 义务](行为规范001.lean#L716) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L155) · [8](深圳市食用农产品安全条例.lean#L11) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L455) · [11](深圳市食用农产品安全条例.lean#L24) · [第 12 条 · 禁止行为](条文补录001.lean#L1587) · [第 13 条 · 制定编制主体](条文补录2201.lean#L298) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L443) · [第 15 条 · 条件义务](条文补录401.lean#L1107) · [第 16 条 · 并列行为核对](条文补录2301.lean#L222) · [第 17 条 · 义务](行为规范001.lean#L720) · [18](深圳市食用农产品安全条例.lean#L40) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 20 条 · 义务](行为规范001.lean#L724) · [第 21 条 · 并列两项任务](条文补录1101.lean#L169) · [第 22 条 · 义务](行为规范001.lean#L728) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 24 条 · 义务与禁止](条文补录601.lean#L755) · [第 25 条 · 期限余量](数值规则.lean#L390) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [27](深圳市食用农产品安全条例.lean#L56) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 30 条 · 分句条件义务](条文补录601.lean#L768) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 32 条 · 分句条件义务](条文补录601.lean#L781) · [第 33 条 · 何时开始施行](条文补录14204.lean#L294) |
| [深圳市保障性住房条例](原文/深圳市保障性住房条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 制定编制主体](条文补录2201.lean#L51) · [第 5 条 · 义务](行为规范001.lean#L149) · [第 6 条 · 义务](行为规范001.lean#L153) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L157) · [第 9 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 10 条 · 制定编制主体](条文补录2201.lean#L64) · [第 11 条 · 比例下限](条文补录101.lean#L54) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 14 条 · 义务](行为规范001.lean#L161) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 16 条 · 分句条件义务](条文补录601.lean#L170) · [第 17 条 · 并列行为核对](条文补录2301.lean#L54) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 21 条 · 数量下限](条文补录101.lean#L73) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 24 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 25 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 28 条 · 分项义务](条文补录301.lean#L55) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 30 条 · 数量下限](条文补录101.lean#L92) · [第 31 条 · 条件义务](条文补录401.lean#L197) · [第 32 条 · 期限余量](数值规则.lean#L83) · [第 33 条 · 数量下限](条文补录101.lean#L105) · [第 34 条 · 义务](行为规范001.lean#L165) · [第 35 条 · 数量下限](条文补录101.lean#L118) · [第 36 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 37 条 · 条件义务](条文补录401.lean#L210) · [第 38 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 39 条 · 义务](行为规范001.lean#L169) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 41 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 42 条 · 任一情形](条文补录001.lean#L113) · [第 43 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 44 条 · 书面方式](条文补录1201.lean#L104) · [第 45 条 · 按项核对择一事由](条文补录9301.lean#L97) · [第 46 条 · 日数余量](条文补录001.lean#L130) · [第 47 条 · 义务](行为规范001.lean#L173) · [第 48 条 · 义务](行为规范001.lean#L177) · [第 49 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 50 条 · 义务](行为规范001.lean#L181) · [第 51 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L28) · [第 52 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L45) · [第 53 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 54 条 · 责令事项核对](条文补录14805.lean#L12) · [第 55 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 57 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 58 条 · 制定编制主体](条文补录2201.lean#L77) · [第 59 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 60 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 61 条 · 何时开始施行](条文补录14204.lean#L42) |
| [深圳市制定法规条例](原文/深圳市制定法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e) | 89 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 7 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 法律转致](条文补录1001.lean#L78) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 可选决策程序](条文补录3101.lean#L110) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 14 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 15 条 · 办理程度核对](条文补录2501.lean#L26) · [第 16 条 · 组织实施主体](条文补录2201.lean#L103) · [第 17 条 · 并列行为核对](条文补录2301.lean#L110) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 20 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 21 条 · 义务和选项分句分别核对](条文补录10301.lean#L76) · [第 22 条 · 派员职责核对](条文补录2801.lean#L52) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 27 条 · 过半数](条文补录101.lean#L213) · [第 28 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 29 条 · 条件许可行为](条文补录901.lean#L194) · [第 30 条 · 条件义务](条文补录401.lean#L314) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 分项义务](条文补录301.lean#L112) · [第 36 条 · 条件许可行为](条文补录901.lean#L207) · [第 37 条 · 可选行为记录](条文补录9901.lean#L69) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 39 条 · 工作日数余量](条文补录001.lean#L355) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 42 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 45 条 · 可选申请及提议](条文补录3101.lean#L138) · [第 46 条 · 可选办理方式](条文补录3101.lean#L152) · [第 47 条 · 派员职责核对](条文补录2801.lean#L65) · [第 48 条 · 阶段义务](条文补录501.lean#L223) · [第 49 条 · 阶段义务](条文补录501.lean#L236) · [第 50 条 · 报告报送要求](条文补录2401.lean#L89) · [第 51 条 · 并列公开核对](条文补录2301.lean#L124) · [第 52 条 · 事前授权分支核对](条文补录3701.lean#L166) · [第 53 条 · 数量下限](条文补录101.lean#L226) · [第 54 条 · 条件义务](条文补录401.lean#L327) · [第 55 条 · 过半数](条文补录101.lean#L238) · [第 56 条 · 可选议事与提交程序](条文补录3101.lean#L166) · [第 57 条 · 可选办理方式](条文补录3101.lean#L180) · [第 58 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 59 条 · 可选决策程序](条文补录3101.lean#L194) · [第 60 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 61 条 · 任一情形](条文补录001.lean#L368) · [第 62 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 63 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 64 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 65 条 · 过半数](条文补录101.lean#L251) · [第 66 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 67 条 · 期限余量](数值规则.lean#L124) · [第 68 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 69 条 · 登记备案要求](条文补录2401.lean#L102) · [第 70 条 · 工作日数余量](条文补录001.lean#L383) · [第 71 条 · 条件义务](条文补录401.lean#L340) · [第 72 条 · 日数余量](条文补录001.lean#L399) · [第 73 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 74 条 · 义务](行为规范001.lean#L245) · [第 75 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 76 条 · 条件许可行为](条文补录901.lean#L220) · [第 77 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 78 条 · 报告报送要求](条文补录2401.lean#L115) · [第 79 条 · 条件义务](条文补录401.lean#L353) · [第 80 条 · 条件义务](条文补录401.lean#L366) · [第 81 条 · 并列公开核对](条文补录2301.lean#L138) · [第 82 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 83 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 84 条 · 可选委托、授权及邀请](条文补录3101.lean#L208) · [第 85 条 · 主体许可行为](条文补录901.lean#L233) · [第 86 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 87 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 88 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 89 条 · 何时开始施行](条文补录14204.lean#L70) |
| [深圳市建筑市场严重违法行为特别处理规定](原文/深圳市建筑市场严重违法行为特别处理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235) | 13 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 5 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 6 条 · 任一情形](条文补录001.lean#L714) · [第 7 条 · 任一情形](条文补录001.lean#L736) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 10 条 · 条件义务](条文补录401.lean#L743) · [第 11 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L337) · [第 13 条 · 何时开始施行](条文补录14204.lean#L168) |
| [深圳市建筑废弃物减排与利用条例](原文/深圳市建筑废弃物减排与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 分句条件义务](条文补录601.lean#L521) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 6 条 · 职责分工事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L359) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 罚款区间](数值规则.lean#L238) · [第 10 条 · 并列两项任务](条文补录1101.lean#L91) · [第 11 条 · 义务](行为规范001.lean#L363) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 13 条 · 义务](行为规范001.lean#L367) · [第 14 条 · 责令事项核对](条文补录2601.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L371) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 17 条 · 条件义务](条文补录401.lean#L756) · [第 18 条 · 义务](行为规范001.lean#L375) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 20 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 21 条 · 清单义务适用](条文补录2001.lean#L111) · [第 22 条 · 义务](行为规范001.lean#L379) · [第 23 条 · 义务](行为规范001.lean#L383) · [第 24 条 · 鼓励事项](条文补录1501.lean#L54) · [第 25 条 · 并列义务](条文补录401.lean#L769) · [第 26 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L782) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 30 条 · 并列义务](条文补录401.lean#L795) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L236) · [第 33 条 · 鼓励事项](条文补录1501.lean#L68) · [第 34 条 · 义务](行为规范001.lean#L387) · [第 35 条 · 公告发布主体](条文补录2201.lean#L155) · [第 36 条 · 主体许可行为](条文补录901.lean#L350) · [第 37 条 · 制定编制主体](条文补录2201.lean#L168) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 39 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L147) · [第 40 条 · 何时开始施行](条文补录14204.lean#L182) |
| [深圳市第26届世界夏季大学生运动会知识产权保护规定](原文/深圳市第26届世界夏季大学生运动会知识产权保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 5 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 6 条 · 普遍禁止](条文补录701.lean#L27) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 8 条 · 公示公开要求](条文补录2401.lean#L141) · [第 9 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 13 条 · 按项核对明列职责](条文补录9301.lean#L233) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 15 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 17 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 18 条 · 分句条件义务](条文补录601.lean#L703) · [第 19 条 · 何时开始施行](条文补录14204.lean#L238) |
| [深圳市茅洲河流域协同保护规定](原文/深圳市茅洲河流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 义务](行为规范001.lean#L654) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 6 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 7 条 · 当时履责分支核对](条文补录3701.lean#L348) · [第 8 条 · 义务](行为规范001.lean#L658) · [第 9 条 · 条件许可行为](条文补录901.lean#L454) · [第 10 条 · 义务](行为规范001.lean#L662) · [第 11 条 · 会同职责核对](条文补录2801.lean#L130) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 15 条 · 会同职责核对](条文补录2801.lean#L143) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 17 条 · 并列三项任务](条文补录1101.lean#L156) · [第 18 条 · 支持事项](条文补录1501.lean#L152) · [第 19 条 · 义务](行为规范001.lean#L666) · [20](施行日期.lean#L1) |
| [深圳市资源综合利用条例](原文/深圳市资源综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L619) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 4 条 · 结合关系核对](条文补录2701.lean#L129) · [第 5 条 · 义务](行为规范001.lean#L673) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 义务](行为规范001.lean#L677) · [第 8 条 · 义务](行为规范001.lean#L681) · [第 9 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 11 条 · 登记备案要求](条文补录2401.lean#L167) · [第 12 条 · 适用语境与履行义务](条文补录14807.lean#L45) · [第 13 条 · 条件义务](条文补录401.lean#L1094) · [第 14 条 · 义务](行为规范001.lean#L685) · [第 15 条 · 鼓励事项](条文补录1501.lean#L166) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 18 条 · 及时办理](条文补录1201.lean#L442) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 20 条 · 义务](行为规范001.lean#L689) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 22 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 24 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L693) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 28 条 · 办理程度核对](条文补录2501.lean#L104) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 30 条 · 义务](行为规范001.lean#L697) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 32 条 · 分句条件义务](条文补录601.lean#L742) · [第 33 条 · 义务](行为规范001.lean#L701) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 35 条 · 制定文件](条文补录1601.lean#L142) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 37 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 38 条 · 条件许可行为](条文补录901.lean#L467) · [第 39 条 · 两项措施逐项核对](条文补录10401.lean#L88) · [第 40 条 · 鼓励事项](条文补录1501.lean#L180) · [第 41 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 42 条 · 鼓励事项](条文补录1501.lean#L194) · [第 43 条 · 工作措施与目标分列核对](条文补录14804.lean#L12) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 45 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 46 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 48 条 · 义务](行为规范001.lean#L705) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 50 条 · 罚款区间](条文补录001.lean#L1535) · [第 51 条 · 罚款区间](数值规则.lean#L377) · [第 52 条 · 罚款区间](条文补录001.lean#L1548) · [第 53 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 54 条 · 罚款区间](条文补录001.lean#L1561) · [第 55 条 · 罚款区间](条文补录001.lean#L1574) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 57 条 · 何时开始施行](条文补录14204.lean#L280) |
| [深圳市文化产业促进条例](原文/深圳市文化产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e387c8228e) | 待核 | [原文第 87 行](原文/深圳市文化产业促进条例.md?plain=1#L87) · [节选 · 行为要求](条文节选.lean#L8) |
