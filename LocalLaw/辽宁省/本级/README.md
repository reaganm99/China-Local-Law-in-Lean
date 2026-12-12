# 辽宁省地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **199 件**。其中 192 件合计 **7,515 条**，7 件条数待核。已开始 192 件，含 4623 条规则和 46 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [辽宁省人口与计划生育条例](https://wjw.shenyang.gov.cn/zwgk/fdzdgknr/rkjcyjtfz/202208/t20220803_3794939.html)

2021年11月26日第六次修正。

> 第十九条　依法办理婚姻登记的夫妻，除享受国家规定的婚假外，增加婚假七日；符合本条例规定生育子女的，女方除享受国家规定的产假外，增加产假六十日，男方享有护理假二十日。子女不满三周岁的夫妻，每年分别享受累计十日的育儿假。休假期间工资照发，福利待遇不变。
> 获得《独生子女父母光荣证》的夫妻年满六十周岁后住院治疗的，其子女所在单位应当支持其子女照料陪护，给予其子女每年累计不超过十五日的照料假。照料假期间，可以享受与在岗人员同等的待遇。

[第 19 条 · 第二款 · 查看 Lean 形式化](辽宁省人口与计划生育条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def fits (used requested : Nat) : Prop :=
  0 < requested ∧ used + requested ≤ 15

theorem fits_iff (used requested : Nat) :
    fits used requested ↔ 1 ≤ requested ∧ requested ≤ 15 - used := by
  unfold fits
  omega

example : fits 13 2 := by unfold fits; decide
example : ¬ fits 13 3 ∧ ¬ fits 16 1 := by unfold fits; decide
```

</details>

### [辽宁省人民代表大会代表议案工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b)

国家库快照版本 4028abcc612777930161280d971c4e0b。

> 第三条　本条例所称代表议案，是指省人民代表大会会议期间，代表十人以上联名，在规定的时间，向省人民代表大会提出的属于省人民代表大会职权范围内的议事原案。

[第 3 条 · 代表议案定义 · 查看 Lean 形式化](辽宁省人民代表大会代表议案工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案定义。以会议期间、提交时限、提交对象、职权范围和十人联名为条件，预设提交的是议事原案 -/
def article3Motion (numberOfDeputies : Nat)
    (duringSession onTime submittedToCongress withinJurisdiction : Bool) : Bool :=
  decide (10 ≤ numberOfDeputies) && duringSession && onTime &&
    submittedToCongress && withinJurisdiction

theorem article3_signatureBoundary :
    article3Motion 9 true true true true = false ∧
    article3Motion 10 true true true true = true := by decide

example : article3Motion 12 true true true true = true := by decide
example : article3Motion 12 true true true false = false := by decide
```

</details>

> 第六条　代表联名提出议案，应当有领衔人，一事一案，使用统一印制的代表议案专用纸。

[第 6 条 · 联名议案的提交形式 · 查看 Lean 形式化](辽宁省人民代表大会代表议案工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联名议案的提交形式。将领衔人、一事一案和统一印制专用纸作为并列条件 -/
def article6Form (hasLead usesOfficialPaper : Bool) (matterCount : Nat) : Bool :=
  hasLead && decide (matterCount = 1) && usesOfficialPaper

theorem article6_multipleMattersFail (matterCount : Nat) (multiple : 1 < matterCount) :
    article6Form true true matterCount = false := by
  have distinct : matterCount ≠ 1 := by omega
  simp [article6Form, distinct]

example : article6Form true true 1 = true := by decide
example : article6Form true false 1 = false := by decide
```

</details>

> 第七条　代表议案应当有案由、案据和方案。
> 制定地方性法规的议案，应附法规草案和法律依据。不附法规草案的，应当说明需
> 要规范的主要内容和法律根据。修订地方性法规的议案，应当有修订草案及其说明。

[第 7 条 · 制定及修订地方性法规议案的材料 · 查看 Lean 形式化](辽宁省人民代表大会代表议案工作条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定及修订地方性法规议案的材料。两类议案均须具备案由、案据和方案。制定类须有法律依据，并提供草案或在无草案时说明主要规范内容。修订类须提供修订草案及说明 -/
def article7General (reasons grounds plan : Bool) : Bool :=
  reasons && grounds && plan

def article7Enactment (reasons grounds plan legalBasis draft mainContents : Bool) : Bool :=
  article7General reasons grounds plan && legalBasis && (draft || mainContents)

def article7Revision (reasons grounds plan revisionDraft explanation : Bool) : Bool :=
  article7General reasons grounds plan && revisionDraft && explanation

theorem article7_noDraftStillNeedsLegalBasis (reasons grounds plan : Bool) :
    article7Enactment reasons grounds plan false false true = false := by
  simp [article7Enactment]

example : article7Enactment true true true true false true = true := by decide
example : article7Enactment true true true true false false = false := by decide
example : article7Revision true true true true true = true := by decide
example : article7Revision true true true true false = false := by decide
```

</details>

> 第十三条　列入会议议程的代表议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
> 代表要求撤回所提议案，应当采用书面形式。

[第 13 条 · 议案撤回要求与终止审议 · 查看 Lean 形式化](辽宁省人民代表大会代表议案工作条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案撤回要求与终止审议。列入议程的议案，表决前提案人书面要求撤回，经主席团同意，终止审议 -/
def article13EndsReview (onAgenda beforeVote writtenRequestByProposer
    presidiumConsent : Bool) : Bool :=
  onAgenda && beforeVote && writtenRequestByProposer && presidiumConsent

theorem article13_requiresPresidiumConsent
    (onAgenda beforeVote writtenRequestByProposer : Bool) :
    article13EndsReview onAgenda beforeVote writtenRequestByProposer false = false := by
  simp [article13EndsReview]

example : article13EndsReview true true true true = true := by decide
example : article13EndsReview true false true true = false := by decide
```

</details>

### [辽宁省人民代表大会常务委员会讨论、决定重大事项的规定](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682)

索引公布日 2018-05-31，施行日 2018-05-31。

> 第七条　除省人民代表大会交付审议的外，下列国家机关、机构和人员可以依法向省人民代表大会常务委员会提出有关重大事项的议案、报告:
> （一）省人民代表大会常务委员会主任会议；
> （二）省人民政府，省监察委员会，省高级人民法院，省人民检察院；
> （三）省人民代表大会专门委员会；
> （四）省人民代表大会常务委员会组成人员五人以上联名。

[第 7 条 · 省人大未交付审议的重大事项 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省人大未交付审议的重大事项。各列举机关、机构可依法提出议案或报告，常委会组成人员联名须至少五人。 -/
def jointProposalEligible (outsideReferral lawful : Bool) (members : Nat) : Bool :=
  outsideReferral && lawful && decide (5 ≤ members)

theorem jointProposalThreshold (members : Nat) :
    jointProposalEligible true true members = decide (5 ≤ members) := rfl

example : jointProposalEligible true true 5 = true := by decide
example : jointProposalEligible true true 4 = false := by decide
example : jointProposalEligible false true 6 = false := by decide
```

</details>

> 第八条　常务委员会会议闭会期间，对于省人民政府提出重大事项报告需要及时处理的，可以由省人民代表大会有关专门委员会审查、提出意见，必要时由省人民代表大会常务委员会主任会议讨论、提出意见，及时反馈省人民政府，并向下次省人民代表大会常务委员会会议报告。

[第 8 条 · 闭会期间省政府提出的重大事项报告 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间省政府提出的重大事项报告。闭会、报告由省政府提出且需及时处理时，可由有关专门委员会审查并提出意见。 -/
def specialCommitteeReviewAvailable
    (inRecess provincialGovernmentReport urgent : Bool) : Bool :=
  inRecess && provincialGovernmentReport && urgent

theorem urgentReviewCondition (urgent : Bool) :
    specialCommitteeReviewAvailable true true urgent = urgent := rfl

example : specialCommitteeReviewAvailable true true true = true := by decide
example : specialCommitteeReviewAvailable false true true = false := by decide
example : specialCommitteeReviewAvailable true true false = false := by decide
```

</details>

> 第九条　拟提请省人民代表大会常务委员会讨论、决定的重大事项的建议议题一般应当于每年年初提出，经省人民代表大会常务委员会主任会议讨论通过，列入省人民代表大会常务委员会年度工作计划。特殊情况可以临时提请并经省人民代表大会常务委员会主任会议讨论通过。
> 省人民代表大会常务委员会主任会议讨论确定讨论、决定重大事项的议题前，可以责成省人民代表大会有关专门委员会或者常务委员会有关工作机构提前介入，对相关工作进行专题调研。

[第 9 条 · 重大事项建议议题的常规和临时提请条件 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项建议议题的常规和临时提请条件。常规路径一般于年初提出，经主任会议讨论通过后列入年度工作计划。特殊情况可临时提请，仍需主任会议讨论通过。 -/
def agendaSubmissionMeetsConditions
    (atStartOfYear temporarySubmission specialCase approved : Bool) : Bool :=
  approved && ((atStartOfYear && !temporarySubmission) ||
    (temporarySubmission && specialCase))

theorem agendaApprovalRequired (atStartOfYear temporarySubmission specialCase : Bool) :
    agendaSubmissionMeetsConditions atStartOfYear temporarySubmission specialCase false =
      false := rfl

example : agendaSubmissionMeetsConditions true false false true = true := by decide
example : agendaSubmissionMeetsConditions false true true true = true := by decide
example : agendaSubmissionMeetsConditions false true false true = false := by decide
example : agendaSubmissionMeetsConditions false true true false = false := by decide
```

</details>

> 第十三条　省人民代表大会常务委员会关于重大事项的决定、决议，有关国家机关应当认真执行，并在决定、决议规定的时间内或者决定、决议生效后六个月内向省人民代表大会常务委员会报告执行情况。\
> 省人民代表大会常务委员会可以运用执法检查、听取审议工作报告、专题询问以及代表视察、专题调研等形式，监督决定、决议的实施情况，也可以责成省人民代表大会有关专门委员会或者常务委员会有关工作机构对决定、决议的执行情况进行跟踪检查并报告检查结果。

[第 13 条 · 有关国家机关就常委会重大事项决定、决议的执行情况向常委会报告 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关国家机关就常委会重大事项决定、决议的执行情况向常委会报告。有规定时间时核对报告是否在所规定时间内。未规定时核对是否在生效后六个月内，实际日期核算作为输入。 -/
def executionReportTimely
    (specifiedDeadline withinSpecifiedDeadline withinSixMonthsOfEffect : Bool) : Bool :=
  if specifiedDeadline then withinSpecifiedDeadline else withinSixMonthsOfEffect

theorem specifiedDeadlineControls (withinSpecifiedDeadline withinSixMonthsOfEffect : Bool) :
    executionReportTimely true withinSpecifiedDeadline withinSixMonthsOfEffect =
      withinSpecifiedDeadline := rfl

example : executionReportTimely true true false = true := by decide
example : executionReportTimely true false true = false := by decide
example : executionReportTimely false false true = true := by decide
example : executionReportTimely false false false = false := by decide
```

</details>

### [辽宁省国家工作人员宪法宣誓组织办法](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1)

索引公布日 2025-09-26，施行日 2025-09-26。

> 第二条　地方各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。

[第 2 条 · 就职时公开宣誓 · 查看 Lean 形式化](辽宁省国家工作人员宪法宣誓组织办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就职时公开宣誓。地方人大选举或决定任命等方式产生的国家工作人员就职时，应公开宣誓。 -/
inductive AppointmentRoute where
  | localCongressElection | localCongressDecision
  | standingCommitteeElection | standingCommitteeDecision
  | localGovernment | supervisoryCommission | court | procuratorate | other

def publicOathDue (stateEmployee takingOffice countyOrAbove : Bool)
    (route : AppointmentRoute) : Bool :=
  stateEmployee && takingOffice &&
    (match route with
     | .standingCommitteeElection | .standingCommitteeDecision => countyOrAbove
     | .localCongressElection | .localCongressDecision | .localGovernment
     | .supervisoryCommission | .court | .procuratorate => true
     | .other => false)

theorem standingCommitteeAppointeeSwearsPublicly :
    publicOathDue true true true .standingCommitteeDecision = true := rfl

example : publicOathDue true true false .court = true := rfl
example : publicOathDue true true false .standingCommitteeDecision = false := rfl
example : publicOathDue true false true .localCongressElection = false := rfl
```

</details>

> 第四条　县级以上地方各级人民代表大会选举和通过的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由本级人民代表大会会议主席团组织：
> （一）人民代表大会常务委员会主任、副主任、秘书长、委员；
> （二）省长、副省长，市长、副市长，县长、副县长，区长、副区长；
> （三）监察委员会主任；
> （四）人民法院院长；
> （五）人民代表大会专门委员会主任委员、副主任委员、委员。

[第 4 条 · 本级人大会议主席团组织宣誓 · 查看 Lean 形式化](辽宁省国家工作人员宪法宣誓组织办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级人大会议主席团组织宣誓。县级以上地方人大选举和通过的列举人员，依法定程序产生后由本级人大会议主席团组织宣誓。 -/
inductive PresidiumOathOffice where
  | standingCommitteeMember | localExecutive | supervisoryCommissionDirector
  | courtPresident | specialCommitteeMember | other

def presidiumOrganizesOath (countyOrAbove selectedByLocalCongress lawfulSelection : Bool)
    (office : PresidiumOathOffice) : Bool :=
  countyOrAbove && selectedByLocalCongress && lawfulSelection &&
    (match office with
     | .other => false
     | _ => true)

theorem listedOfficialSwearsBeforePresidium :
    presidiumOrganizesOath true true true .courtPresident = true := rfl

example : presidiumOrganizesOath true true true .specialCommitteeMember = true := rfl
example : presidiumOrganizesOath true true false .localExecutive = false := rfl
example : presidiumOrganizesOath true true true .other = false := rfl
```

</details>

> 第六条　县级以上地方各级人民代表大会选举的本级人民检察院检察长，经上一级人民代表大会常务委员会批准后，进行宪法宣誓，宣誓仪式由本级人民代表大会常务委员会主任会议组织。

[第 6 条 · 本级检察长宣誓 · 查看 Lean 形式化](辽宁省国家工作人员宪法宣誓组织办法.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级检察长宣誓。县级以上地方人大选举本级检察长，经上一级人大常委会批准后，由本级人大常委会主任会议组织宣誓。 -/
def directorsMeetingOrganizesOath
    (countyOrAbove electedByLocalCongress sameLevelChiefProcurator approvedByUpperStandingCommittee : Bool) :
    Bool :=
  countyOrAbove && electedByLocalCongress && sameLevelChiefProcurator &&
    approvedByUpperStandingCommittee

theorem chiefProcuratorOathAwaitsApproval (countyOrAbove elected sameLevelChief : Bool) :
    directorsMeetingOrganizesOath countyOrAbove elected sameLevelChief false = false := by
  simp [directorsMeetingOrganizesOath]

example : directorsMeetingOrganizesOath true true true true = true := rfl
example : directorsMeetingOrganizesOath true false true true = false := rfl
```

</details>

> 第九条　县级以上地方各级人民代表大会常务委员会任命的下列检察人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由提请任命的人民检察院组织：
> （一）人民检察院检察委员会委员、检察员；
> （二）人民检察院派出机构的检察长、副检察长、检察委员会委员、检察员；
> （三）专门检察院的检察长、副检察长、检察委员会委员、检察员。

[第 9 条 · 提请任命的人民检察院组织宣誓 · 查看 Lean 形式化](辽宁省国家工作人员宪法宣誓组织办法.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提请任命的人民检察院组织宣誓。县级以上地方人大常委会任命的列举检察人员，依法定程序产生后，由提请任命的人民检察院组织宣誓。 -/
inductive ProcuratorateOffice where
  | ordinary | dispatched | special | other

inductive ProcuratorialRole where
  | chief | deputyChief | committeeMember | procurator | other

def requestingProcuratorateOrganizesOath
    (countyOrAbove appointedByStandingCommittee lawfulAppointment : Bool)
    (office : ProcuratorateOffice) (role : ProcuratorialRole) : Bool :=
  countyOrAbove && appointedByStandingCommittee && lawfulAppointment &&
    (match office, role with
     | .ordinary, .committeeMember | .ordinary, .procurator => true
     | .dispatched, .chief | .dispatched, .deputyChief
     | .dispatched, .committeeMember | .dispatched, .procurator
     | .special, .chief | .special, .deputyChief
     | .special, .committeeMember | .special, .procurator => true
     | _, _ => false)

theorem requestingProcuratorateOrganizesForProcurator :
    requestingProcuratorateOrganizesOath true true true .ordinary .procurator = true := rfl

example : requestingProcuratorateOrganizesOath true true true .dispatched .chief = true := rfl
example : requestingProcuratorateOrganizesOath true true true .ordinary .chief = false := rfl
example : requestingProcuratorateOrganizesOath true true false .special .deputyChief = false := rfl
```

</details>

### [辽宁省实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第八条　居民会议由十八周岁以上的居民组成。
> 居民会议可以由全体十八周岁以上的居民或者每户派代表参加，也可以由每个居民小组选举代表二至三人参加。
> 居民会议必须有全体十八周岁以上的居民、户的代表或者居民小组选举的代表的过半数出席，才能举行。会议的决定，由出席人的过半数通过。

[第 8 条 · 户代表方式的居民会议出席与表决 · 查看 Lean 形式化](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户代表方式的居民会议出席与表决。以依法确定的全体户代表人数为出席基数，以实际出席人数为表决基数；分别要求过半数。 -/
def validHouseholdDecision (representatives present votes : Nat) : Prop :=
  votes ≤ present ∧ present ≤ representatives ∧ representatives < 2 * present ∧
    present < 2 * votes

theorem approval_requires_attendee_majority {representatives present votes : Nat}
    (h : validHouseholdDecision representatives present votes) :
    present < 2 * votes := h.2.2.2

example : validHouseholdDecision 10 6 4 := by unfold validHouseholdDecision; decide
example : ¬ validHouseholdDecision 10 5 4 := by unfold validHouseholdDecision; decide
example : ¬ validHouseholdDecision 10 6 3 := by unfold validHouseholdDecision; decide
example : ¬ validHouseholdDecision 10 6 7 := by unfold validHouseholdDecision; decide
```

</details>

> 第九条　居民会议由居民委员会召集和主持，每年至少举行一次。有五分之一以上的十八周岁以上的居民，五分之一以上的户或者三分之一以上的居民小组提议，应当随时召集居民会议。涉及全体居民利益的重要问题，居民委员会必须提请居民会议讨论决定。

[第 9 条 · 居民小组提议召集居民会议 · 查看 Lean 形式化](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民小组提议召集居民会议。以全体居民小组为基数，提议组数达到三分之一即触发该途径；成年居民或户提议属于其他途径。 -/
def groupProposalRequiresMeeting (groups proposing : Nat) : Prop :=
  0 < groups ∧ proposing ≤ groups ∧ groups ≤ 3 * proposing

theorem one_third_of_groups_suffices {groups proposing : Nat}
    (hPositive : 0 < groups) (hCount : proposing ≤ groups)
    (hExact : groups = 3 * proposing) :
    groupProposalRequiresMeeting groups proposing :=
  ⟨hPositive, hCount, Nat.le_of_eq hExact⟩

example : groupProposalRequiresMeeting 12 4 := by unfold groupProposalRequiresMeeting; decide
example : ¬ groupProposalRequiresMeeting 13 4 := by unfold groupProposalRequiresMeeting; decide
example : ¬ groupProposalRequiresMeeting 0 0 := by unfold groupProposalRequiresMeeting; decide
```

</details>

> 第十八条　享受生活补贴的居民委员会成员，连续工作满二十年以上，离开居民委员会工作岗位后无收入的，应当发给一定的生活补助费。其生活补助费的具体办法和经费来源，由不设区的市、市辖区人民政府规定。

[第 18 条 · 离岗居民委员会成员生活补助 · 查看 Lean 形式化](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离岗居民委员会成员生活补助。享受生活补贴、连续工作满二十年且离岗后无收入的成员应当获得一定生活补助，金额与经费另依有关政府规定。 -/
def departureAllowance (receivesSubsidy noIncomeAfterLeaving : Bool) (years : Nat) : Prop :=
  receivesSubsidy = true ∧ noIncomeAfterLeaving = true ∧ 20 ≤ years

theorem twenty_years_suffice : departureAllowance true true 20 :=
  ⟨rfl, rfl, Nat.le_refl 20⟩

example : departureAllowance true true 23 := by unfold departureAllowance; decide
example : ¬ departureAllowance true true 19 := by unfold departureAllowance; decide
example : ¬ departureAllowance true false 20 := by unfold departureAllowance; decide
```

</details>

> 第二十一条　机关、团体、部队、企事业单位的职工及家属、军人及随军家属参加居住地区的居民委员会，对上述单位的职工及家属、军人及随军家属户数占本居民区住户百分之七十以上的，应成立家属委员会，在所在地人民政府或者它的派出机关和本单位的指导、帮助和支持下，承担居民委员会的工作。
> 家属委员会的工作经费和家属委员会成员的生活补贴费、办公用房，由所属单位解决。

[第 21 条 · 符合条件住户达到七成时成立家属委员会 · 查看 Lean 形式化](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合条件住户达到七成时成立家属委员会。以居民区住户总数为分母，法条列举人员的户数为分子；达到百分之七十触发成立义务。 -/
def familyCommitteeRequired (households covered : Nat) : Prop :=
  0 < households ∧ covered ≤ households ∧ 7 * households ≤ 10 * covered

theorem exactly_seventy_percent_suffices {households covered : Nat}
    (hPositive : 0 < households) (hCount : covered ≤ households)
    (hExact : 7 * households = 10 * covered) :
    familyCommitteeRequired households covered :=
  ⟨hPositive, hCount, Nat.le_of_eq hExact⟩

example : familyCommitteeRequired 100 70 := by unfold familyCommitteeRequired; decide
example : ¬ familyCommitteeRequired 100 69 := by unfold familyCommitteeRequired; decide
example : ¬ familyCommitteeRequired 100 101 := by unfold familyCommitteeRequired; decide
```

</details>

### [辽宁省实施《中华人民共和国教师法》若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7)

国家库快照版本 4028abcc612777930161285ec4cc1df7。

> 第五条　高等学校、中等职业学校以及成建制的成人学校按照有关法规的规定，自主进行教师管理；中小学校经县以上教育行政部门批准，可对教师的聘任、考核、奖惩、培训等进行自主管理。

[第 5 条 · 中小学教师自主管理 · 查看 Lean 形式化](辽宁省实施《中华人民共和国教师法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学教师自主管理。以县级以上教育行政部门批准为条件。 -/
def schoolAutonomy (primaryOrSecondary countyOrHigher approved : Bool) : Bool :=
  primaryOrSecondary && countyOrHigher && approved

theorem schoolAutonomyRequirements (s c a : Bool) :
    schoolAutonomy s c a = true ↔ s = true ∧ c = true ∧ a = true := by
  cases s <;> cases c <;> cases a <;> decide

example : schoolAutonomy true true true = true := by decide
example : schoolAutonomy true false true = false := by decide
```

</details>

> 第七条　在学期间免交学费、享受专业奖学金的师范院校和非师范学校中师范专业的毕业生以及由国家补助、集体支付工资的教师转为国家支付工资的教师，应在教育教学单位至少服务5年。
> 由国家补助、集体支付工资的教师转为国家支付工资的教师在教育教学单位的服务期自转正之日起算。

[第 7 条 · 指定师范毕业生和转为国家支付工资教师的服务年限 · 查看 Lean 形式化](辽宁省实施《中华人民共和国教师法》若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定师范毕业生和转为国家支付工资教师的服务年限。师范毕业生须同时具备免交学费和享受专业奖学金，转为国家支付工资的相应教师自转正起算。 -/
def teacherService (normalGraduate tuitionWaived scholarship converted : Bool)
    (educationYears yearsSinceRegularization : Nat) : Prop :=
  ((normalGraduate = true ∧ tuitionWaived = true ∧ scholarship = true) →
    5 ≤ educationYears) ∧ (converted = true → 5 ≤ yearsSinceRegularization)

theorem teacherServiceRequirements (n w s c : Bool) (y r : Nat)
    (h : teacherService n w s c y r) :
    (n = true ∧ w = true ∧ s = true → 5 ≤ y) ∧ (c = true → 5 ≤ r) := by
  exact h

example : teacherService true true true false 5 0 := by unfold teacherService; decide
example : ¬ teacherService false false false true 8 4 := by unfold teacherService; decide
example : teacherService true true false false 2 0 := by unfold teacherService; decide
```

</details>

> 第九条　高等学校及中等职业学校由校长按有关规定在上级有关部门核定的编制、职务限额、结构比例、职务工资总额内，自主聘用符合任职条件的人员担任相应的教师职务。中小学教师由学校或县以上教育行政部门聘任。

[第 9 条 · 高校和中等职业学校校长自主聘用教师 · 查看 Lean 形式化](辽宁省实施《中华人民共和国教师法》若干规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高校和中等职业学校校长自主聘用教师。有关规定及核定限额作为外部输入，核验编制、职务限额、结构比例、职务工资总额和任职条件。 -/
def principalAppointment (higherOrVocational byPrincipal otherRules qualified
    establishment postLimit structureRatio wageTotal : Bool) : Bool :=
  higherOrVocational && byPrincipal && otherRules && qualified &&
    establishment && postLimit && structureRatio && wageTotal

theorem appointmentRespectsAllLimits (s p r q e l a w : Bool)
    (h : principalAppointment s p r q e l a w = true) :
    e = true ∧ l = true ∧ a = true ∧ w = true ∧ q = true := by
  simp only [principalAppointment, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.2, h.1.1.2, h.1.2, h.2, h.1.1.1.1.2⟩

example : principalAppointment true true true true true true true true = true := by decide
example : principalAppointment true true true true true true false true = false := by decide
```

</details>

> 第二十一条　各级人民政府的教育经费支出，应在财政预算中单独列项。各级人民政府教育财政拨款的增长，应当高于财政经常性收入的增长，并保证教师工资逐步增长，按月足额发放。拖欠教师工资的地区，应实行县统筹的办法。

[第 21 条 · 本级人民政府教育预算与工资发放 · 查看 Lean 形式化](辽宁省实施《中华人民共和国教师法》若干规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级人民政府教育预算与工资发放。预算单列、拨款增长率严格高于财政经常性收入增长率，工资逐步增长且按月足额发放，有拖欠地区须实行县统筹。 -/
def educationBudget (separate wageGrowing paidMonthlyInFull arrears countyPooling : Bool)
    (fundingGrowth recurringRevenueGrowth : Int) : Bool :=
  separate && decide (recurringRevenueGrowth < fundingGrowth) && wageGrowing &&
    paidMonthlyInFull && (!arrears || countyPooling)

theorem educationBudgetGrowthAndPooling (s g p a c : Bool) (f r : Int)
    (h : educationBudget s g p a c f r = true) :
    r < f ∧ (a = true → c = true) := by
  simp only [educationBudget, Bool.and_eq_true] at h
  exact ⟨of_decide_eq_true h.1.1.1.2, fun ha => by simpa [ha] using h.2⟩

example : educationBudget true true true true true 3 2 = true := by decide
example : educationBudget true true true false false 2 2 = false := by decide
example : educationBudget true true true true false 3 2 = false := by decide
```

</details>

### [辽宁省实施《中华人民共和国残疾人保障法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60)

索引公布日 2011-11-24。

> 第十二条　省、市、县人民政府应当将残疾人教育纳入全民教育事业发展总体规划和教育发展评价考核体系，保障残疾人享有平等接受教育的权利。
> 对进城务工人员随迁的残疾儿童、少年，应当按照就近入学原则，安排在当地特殊教育学校或者公办普通学校随班就读，并享有其他接受义务教育学生和城市残疾学生同等的权利和待遇。
> 逐步实施残疾学生高中阶段免费教育。
> 普通高校全日制本专科在读的残疾学生和残疾人家庭子女，优先享受国家助学金。

[第 12 条 · 普通高校国家助学金优先 · 查看 Lean 形式化](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通高校国家助学金优先。普通高校全日制本专科在读且本人残疾或为残疾人家庭子女的学生适用优先规则 -/
def grantPriority (fullTimeOrdinaryCollege disabledStudent childOfDisabledFamily : Bool) : Bool :=
  fullTimeOrdinaryCollege && (disabledStudent || childOfDisabledFamily)

theorem article12_grantPriority (fullTimeOrdinaryCollege disabledStudent : Bool) :
    grantPriority fullTimeOrdinaryCollege disabledStudent true = fullTimeOrdinaryCollege := by
  cases fullTimeOrdinaryCollege <;> cases disabledStudent <;> rfl

example : grantPriority true false true = true := by decide
example : grantPriority false true true = false := by decide
```

</details>

> 第十三条　省、市、县人民政府应当完善特殊教育体系，逐步实现每县至少有一所
> 特殊教育学校。根据残疾人的数量、分布状况和残疾人类别等，在普通学校设置特殊教育班。鼓励和支持社会力量举办各类残疾人教育机构、捐资助学。
> 特殊教育学校（班）学生生均公用经费标准应当高于普通学校学生生均公用经费标准。

[第 13 条 · 生均公用经费标准 · 查看 Lean 形式化](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生均公用经费标准。特殊教育学校或班级学生的标准须严格高于普通学校学生的标准 -/
def fundingStandardCompliant (special ordinary : Nat) : Prop :=
  ordinary < special

theorem article13_equalStandardsInsufficient (amount : Nat) :
    ¬ fundingStandardCompliant amount amount := Nat.lt_irrefl amount

example : fundingStandardCompliant 101 100 := by unfold fundingStandardCompliant; decide
example : ¬ fundingStandardCompliant 100 100 := by unfold fundingStandardCompliant; decide
```

</details>

> 第十七条　国家机关、社会团体、企业事业单位和民办非企业单位应当按不低于本单位上年度在职职工总数百分之一点七的比例安置残疾人就业，并为残疾人提供适当的工种、岗位。未达到规定比例的，应当按其差额人数和该地区上一年度职工平均工资缴纳残疾人就业保障金。
> 残疾人就业保障金由县以上财政部门代扣、税务部门代征。其使用和管理按照国家和省有关规定执行。

[第 17 条 · 按比例安置和保障金触发条件 · 查看 Lean 形式化](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按比例安置和保障金触发条件。以适用单位上年度在职人数为基数，低于千分之十七触发保障金义务 -/
def securityFundDue (coveredEmployer : Bool) (priorEmployees employedDisabled : Nat) : Prop :=
  coveredEmployer = true ∧ 1000 * employedDisabled < 17 * priorEmployees

theorem article17_thousandEmployeeThreshold (employedDisabled : Nat) :
    securityFundDue true 1000 employedDisabled ↔ employedDisabled < 17 := by
  simp only [securityFundDue, true_and]
  omega

example : securityFundDue true 1000 16 := by unfold securityFundDue; decide
example : ¬ securityFundDue true 1000 17 := by unfold securityFundDue; decide
example : ¬ securityFundDue false 1000 16 := by unfold securityFundDue; decide
```

</details>

> 第二十六条　鼓励个体就业残疾人参加社会保险。残疾人就业保障金有结余的地区，可以对贫困残疾人个体工商户缴纳基本养老保险给予适当补贴。
> 鼓励商业保险机构增设残疾人险种，鼓励有条件的地区与商业保险机构合作，为残疾人办理养老、医疗等补充保险。

[第 26 条 · 个体工商户养老保险补贴 · 查看 Lean 形式化](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个体工商户养老保险补贴。保障金有结余地区可以对贫困残疾人个体工商户缴纳基本养老保险给予适当补贴 -/
def pensionSubsidyPermitted (surplus poorDisabledProprietor paysBasicPension : Bool) : Bool :=
  surplus && poorDisabledProprietor && paysBasicPension

theorem article26_noSurplus (poorDisabledProprietor paysBasicPension : Bool) :
    pensionSubsidyPermitted false poorDisabledProprietor paysBasicPension = false := rfl

example : pensionSubsidyPermitted true true true = true := by decide
example : pensionSubsidyPermitted true true false = false := by decide
```

</details>

### [辽宁省实施资源税法授权事项的方案](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50)

索引公布日 2020-08-05，施行日 2020-09-01。

> 第二条　有下列特定情形之一的，给予免征或者减征资源税：
> （一）开采或者生产应税产品过程中，因自然灾害或者意外事故等原因遭受重大损失的，自企业恢复生产次月起12个月内，按其应纳税额的50%减征资源税，且减税金额最高不超过3000万元。
> （二）开采共生矿，共生矿与主矿产品销售额分开核算的，对共生矿按其应纳税额的20%减征资源税。
> （三）开采伴生矿，伴生矿与主矿产品销售额分开核算的，对伴生矿按其应纳税额的20%减征资源税。
> （四）开采低品位矿，不予减征或免征资源税。
> （五）开采尾矿，从尾矿提取的矿产品与主矿产品销售额分开核算的，对具有矿山地质环境恢复治理能力并纳入国家级或省级绿色矿山名录的单个矿山开采尾矿提取的矿产品免征资源税。

[第 2 条 · 第二条第五项 · 查看 Lean 形式化](辽宁省实施资源税法授权事项的方案.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条第五项。尾矿提取矿产品销售额分开核算，且单个矿山有治理能力并列入国家级或省级绿色矿山名录 -/
def meetsTailingsConditions (separateAccounts restoration nationalListed provincialListed : Bool) : Bool :=
  separateAccounts && restoration && (nationalListed || provincialListed)

theorem tailingsRuleWhenReady (nationalListed provincialListed : Bool) :
    meetsTailingsConditions true true nationalListed provincialListed =
      (nationalListed || provincialListed) := rfl

example : meetsTailingsConditions true true false true = true := rfl
example : meetsTailingsConditions true false true false = false := rfl
```

</details>

> 第五条　纳税人申报本办法第二条第（一）项规定减征项目的，应当同时符合以下两项条件：
> （一）矿产开采或者生产企业由于地震，以及水旱灾害，台风、冰雹、雪、沙尘暴等气象灾害，山体崩塌、滑坡、泥石流等地质灾害，森林草原火灾和重大生物灾害等自然灾害遭受重大损失；或者生产经营单位自身原因以外，不能预见、不能避免、不能克服的其他意外原因遭受重大损失。对生产经营单位防范措施不落实或未按规定采取停产停工等安全生产措施，导致发生造成人员伤亡或者直接经济损失的生产安全事故除外。
> （二）自然灾害或者意外事故给矿产企业带来的直接经济损失不低于3000万元。

[第 5 条 · 第五条 · 查看 Lean 形式化](辽宁省实施资源税法授权事项的方案.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条。符合重大损失原因、未落入指定生产安全事故例外，并达到三千万元直接经济损失 -/
def meetsLossConditions (qualifyingCause excludedSafetyAccident : Bool) (lossYuan : Nat) : Bool :=
  qualifyingCause && !excludedSafetyAccident && decide (30000000 ≤ lossYuan)

theorem lossAtThreshold : meetsLossConditions true false 30000000 = true := by decide

example : meetsLossConditions true false 30000001 = true := by decide
example : meetsLossConditions true false 29999999 = false := by decide
example : meetsLossConditions true true 30000000 = false := by decide
```

</details>

> 第六条　纳税人申报本办法第二条第（一）项规定减征项目的，应当留存以下资料：
> （一）事故调查组或授权（委托）相关部门公布的自然灾害或者意外事故调查报告，以及有关部门出具的企业事故性质认定材料。
> （二）经统计部门审批或备案的或依法设立第三方认定机构出具的，直接经济损失统计结果。

[第 6 条 · 第六条 · 查看 Lean 形式化](辽宁省实施资源税法授权事项的方案.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条。第二条第一项减征材料同时包含事故调查报告、事故性质认定材料和合格的直接经济损失统计结果 -/
def retainsDisasterRecords
    (report classification approvedStats filedStats independentStats : Bool) : Bool :=
  report && classification && (approvedStats || filedStats || independentStats)

theorem approvedStatisticsCompleteRecord (filedStats independentStats : Bool) :
    retainsDisasterRecords true true true filedStats independentStats = true := by
  cases filedStats <;> cases independentStats <;> rfl

example : retainsDisasterRecords true true false true false = true := rfl
example : retainsDisasterRecords true false true true true = false := rfl
```

</details>

> 第七条　纳税人申报本办法第二条第（二）项、第（三）项、第（五）项规定减免项目的，应当留存以下资料：
> （一）采矿许可证；
> （二）经自然资源主管部门备案的《矿产资源储量核实报告》评审意见书及相关备案文件;
> （三）《矿产资源开发利用方案》及审查意见书；
> （四）销售有关凭证；
> （五）有开采配额限制的矿产品，开采配额审批资料；
> （六）主管税务机关要求的其他资料。

[第 7 条 · 第七条第五项 · 查看 Lean 形式化](辽宁省实施资源税法授权事项的方案.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第五项。有开采配额限制的矿产品须留存开采配额审批资料 -/
def meetsQuotaRecordCondition (quotaRestricted approvalRetained : Bool) : Bool :=
  !quotaRestricted || approvalRetained

theorem quotaApprovalForRestrictedProduct (approvalRetained : Bool) :
    meetsQuotaRecordCondition true approvalRetained = approvalRetained := rfl

example : meetsQuotaRecordCondition false false = true := rfl
example : meetsQuotaRecordCondition true false = false := rfl
```

</details>

### [辽宁省散居少数民族权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc)

索引公布日 2004-07-29。

> 第二条　本条例所称散居少数民族，是指居住在本省自治县以外的少数民族和自治县内不是实行民族区域自治的少数民族。

[第 2 条 · 散居少数民族的定义 · 查看 Lean 形式化](辽宁省散居少数民族权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散居少数民族的定义。以在本省居住、属于少数民族为前提，再区分自治县内外及是否实行民族区域自治 -/
def isDispersedMinority (residentOfLiaoning minority inAutonomousCounty regionallyAutonomous : Bool) : Bool :=
  residentOfLiaoning && minority && (!inAutonomousCounty || !regionallyAutonomous)

theorem autonomousMinorityExcluded (resident minority : Bool) :
    isDispersedMinority resident minority true true = false := by
  cases resident <;> cases minority <;> decide

example : isDispersedMinority true true true false = true := by decide
example : isDispersedMinority true true true true = false := by decide
example : isDispersedMinority false true false false = false := by decide
```

</details>

> 第十二条　在城市散居少数民族聚居的地区进行拆迁的，有关部门和拆迁人在作出拆迁决定前应当听取当地民族、宗教部门和当地散居少数民族居民代表的意见；拆迁应当尊重散居少数民族的习俗、宗教信仰和社会生活特点。

[第 12 条 · 拆迁决定前的听取意见 · 查看 Lean 形式化](辽宁省散居少数民族权益保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆迁决定前的听取意见。城市散居少数民族聚居地区的拆迁须在作出决定前听取当地民族部门、宗教部门和居民代表的意见 -/
def consultationStepSatisfied
    (urbanConcentratedArea demolition heardEthnicOfficeBefore heardReligiousOfficeBefore
      heardResidentRepresentativesBefore : Bool) : Bool :=
  !(urbanConcentratedArea && demolition) ||
    (heardEthnicOfficeBefore && heardReligiousOfficeBefore && heardResidentRepresentativesBefore)

theorem consultationNeedsResidents (ethnicOffice religiousOffice : Bool) :
    consultationStepSatisfied true true ethnicOffice religiousOffice false = false := by
  cases ethnicOffice <;> cases religiousOffice <;> decide

example : consultationStepSatisfied true true true true true = true := by decide
example : consultationStepSatisfied true true true false true = false := by decide
```

</details>

> 第十八条　省、市属高等院校和中等专业学校招生时，对居住在自治县的散居少数民族考生，应当与实行民族区域自治的少数民族考生同等对待；对居住在自治县以外的散居少数民族考生，同等条件优先录取。
> 实行双语教学的民族学校考生报考普通高等学校，考试答卷可以按照国家规定使用本民族文字，录取时可以加分投档。

[第 18 条 · 自治县外考生的同等条件优先录取 · 查看 Lean 形式化](辽宁省散居少数民族权益保障条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治县外考生的同等条件优先录取。限省、市属高等院校或中等专业学校招生，在散居少数民族考生居住于自治县外且同等条件时适用 -/
def admissionPriority
    (coveredInstitution recruiting dispersedMinority outsideAutonomousCounty equalQualifications : Bool) : Bool :=
  coveredInstitution && recruiting && dispersedMinority && outsideAutonomousCounty && equalQualifications

theorem differentQualificationsExcludePriority
    (institution recruiting minority outsideCounty : Bool) :
    admissionPriority institution recruiting minority outsideCounty false = false := by
  simp [admissionPriority]

example : admissionPriority true true true true true = true := by decide
example : admissionPriority true true true false true = false := by decide
```

</details>

> 第二十一条　清真饮食习惯的少数民族人员较多的并需要集体就餐的单位，应当设立清真食堂或者清真灶，并配备有清真饮食习惯的少数民族炊管人员。

[第 21 条 · 单位清真就餐的设置与配员 · 查看 Lean 形式化](辽宁省散居少数民族权益保障条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位清真就餐的设置与配员。单位中有清真饮食习惯的少数民族人员较多且需要集体就餐时，应设清真食堂或清真灶并配备符合条文条件的炊管人员 -/
def halalCateringSatisfied
    (manyCoveredStaff collectiveMeal halalCanteen halalCookingStation qualifyingStaff : Bool) : Bool :=
  !(manyCoveredStaff && collectiveMeal) ||
    ((halalCanteen || halalCookingStation) && qualifyingStaff)

theorem halalCateringRequiresStaff (canteen cookingStation : Bool) :
    halalCateringSatisfied true true canteen cookingStation false = false := by
  simp [halalCateringSatisfied]

example : halalCateringSatisfied true true false true true = true := by decide
example : halalCateringSatisfied true true true false false = false := by decide
```

</details>

### [辽宁省规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=ff80818188321c0a01888a3952864510)

索引公布日 2023-05-24，施行日 2023-05-24。

> 第二条　省和设区的市人民政府制定的规章（以下简称规章），对违反行政管理秩序的行为设定罚款数额，适用本规定。

[第 2 条 · 规章罚款限额的适用范围 · 查看 Lean 形式化](辽宁省规章设定罚款限额规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规章罚款限额的适用范围。制定主体限省人民政府或设区的市人民政府，且规章为违反行政管理秩序的行为设定罚款。 -/
inductive RuleMaker where
  | provincialGovernment | prefecturalCityGovernment | other

def fineLimitRuleApplies (maker : RuleMaker) (administrativeOrderViolation setsFine : Bool) : Bool :=
  match maker with
  | .provincialGovernment | .prefecturalCityGovernment =>
      administrativeOrderViolation && setsFine
  | .other => false

theorem prefecturalCityFineProvisionApplies :
    fineLimitRuleApplies .prefecturalCityGovernment true true = true := rfl

example : fineLimitRuleApplies .provincialGovernment true true = true := rfl
example : fineLimitRuleApplies .other true true = false := rfl
example : fineLimitRuleApplies .prefecturalCityGovernment true false = false := rfl
```

</details>

> 第三条　规章可以在法律、法规规定的给予行政处罚的行为、种类和幅度的范围内作出具体规定。
> 尚未制定法律、法规，因行政管理迫切需要依法先以规章设定罚款的，设定的罚款数额不得超过十万元，且不得超过法律、法规对相似违法行为的罚款数额;涉及公民生命健康安全、金融安全的，设定的罚款数额最高不得超过二十万元。

[第 3 条 · 尚无法律法规且不涉及特别安全事项时的罚款限额 · 查看 Lean 形式化](辽宁省规章设定罚款限额规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 尚无法律法规且不涉及特别安全事项时的罚款限额。未制定法律法规且确有行政管理迫切需要依法先以规章设罚时，普通情形同时受十万元及相似违法行为法定罚款数额约束。相似行为及法定数额由外部确认。 -/
def ordinaryUrgentFineConditions
    (noExistingLawOrRegulation urgentLawfulNeed specialSafetyMatter : Bool)
    (amount comparableStatutoryFine : Nat) : Prop :=
  noExistingLawOrRegulation = true ∧ urgentLawfulNeed = true ∧
    specialSafetyMatter = false ∧ amount ≤ 100000 ∧ amount ≤ comparableStatutoryFine

theorem ordinaryFineRequiresBothCaps {noLaw urgent safety : Bool} {amount comparable : Nat}
    (h : ordinaryUrgentFineConditions noLaw urgent safety amount comparable) :
    amount ≤ 100000 ∧ amount ≤ comparable := h.2.2.2

example : ordinaryUrgentFineConditions true true false 95000 95000 := by
  unfold ordinaryUrgentFineConditions
  decide

example : ¬ ordinaryUrgentFineConditions true true false 95001 95000 := by
  unfold ordinaryUrgentFineConditions
  decide

example : ¬ ordinaryUrgentFineConditions true true false 100001 120000 := by
  unfold ordinaryUrgentFineConditions
  decide
```

</details>

> 第四条　规章设定罚款数额，应当遵循公正、公开原则，注重保护公民、法人或者其他组织的合法权益，保障行政机关依法有效实施行政管理，坚持以事实为依据、过罚相当，根据违反行政管理秩序行为的事实、性质、情节以及社会危害程度，在罚款限额规定的范围内，科学、合理地设定不同数额的罚款。

[第 4 条 · 罚款数额设定时的考量因素与限额 · 查看 Lean 形式化](辽宁省规章设定罚款限额规定.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款数额设定时的考量因素与限额。仅刻画在罚款限额范围内并基于事实、性质、情节及社会危害程度的要求。各考量是否落实及适用限额由外部确认。 -/
def fineAssessmentFactors
    (facts nature circumstances socialHarm : Bool) (amount applicableCap : Nat) : Bool :=
  facts && nature && circumstances && socialHarm && decide (amount ≤ applicableCap)

theorem fineAssessmentRequiresSocialHarm (amount applicableCap : Nat) :
    fineAssessmentFactors true true true false amount applicableCap = false := rfl

example : fineAssessmentFactors true true true true 100 100 = true := rfl
example : fineAssessmentFactors true true false true 100 100 = false := rfl
example : fineAssessmentFactors true true true true 101 100 = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [辽宁省人口与计划生育条例](原文/辽宁省人口与计划生育条例.md) | [法源](https://wjw.shenyang.gov.cn/zwgk/fdzdgknr/rkjcyjtfz/202208/t20220803_3794939.html) | 36 | [19](辽宁省人口与计划生育条例.lean#L16) |
| [辽宁省人民代表大会代表议案工作条例](原文/辽宁省人民代表大会代表议案工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b) | 20 | [3](辽宁省人民代表大会代表议案工作条例.lean#L11) · [6](辽宁省人民代表大会代表议案工作条例.lean#L28) · [7](辽宁省人民代表大会代表议案工作条例.lean#L44) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L40) · [13](辽宁省人民代表大会代表议案工作条例.lean#L69) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 直接负责事项](条文补录801.lean#L71) |
| [辽宁省人民代表大会常务委员会讨论、决定重大事项的规定](原文/辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682) | 16 | [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [7](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11) · [8](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L30) · [9](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L46) · [第 12 条 · 社会公开](条文补录1201.lean#L52) · [13](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L66) · [第 14 条 · 可选申请及提议](条文补录3101.lean#L222) |
| [辽宁省国家工作人员宪法宣誓组织办法](原文/辽宁省国家工作人员宪法宣誓组织办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1) | 12 | [2](辽宁省国家工作人员宪法宣誓组织办法.lean#L11) · [4](辽宁省国家工作人员宪法宣誓组织办法.lean#L37) · [6](辽宁省国家工作人员宪法宣誓组织办法.lean#L65) · [第 8 条 · 组织实施主体](条文补录2201.lean#L363) · [9](辽宁省国家工作人员宪法宣誓组织办法.lean#L83) |
| [辽宁省实施《中华人民共和国城市居民委员会组织法》办法](原文/辽宁省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c) | 28 | [8](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [9](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L31) · [18](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L49) · [第 19 条 · 条件权利行使](条文补录901.lean#L740) · [第 20 条 · 组织实施主体](条文补录2201.lean#L675) · [21](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L64) · [第 24 条 · 可选办理方式](条文补录3101.lean#L572) |
| [辽宁省实施《中华人民共和国教师法》若干规定](原文/辽宁省实施《中华人民共和国教师法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7) | 29 | [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 4 条 · 依法办理主体核对](条文补录5501.lean#L68) · [5](辽宁省实施《中华人民共和国教师法》若干规定.lean#L11) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [7](辽宁省实施《中华人民共和国教师法》若干规定.lean#L26) · [9](辽宁省实施《中华人民共和国教师法》若干规定.lean#L46) · [第 15 条 · 决定审批主体](条文补录2201.lean#L701) · [21](辽宁省实施《中华人民共和国教师法》若干规定.lean#L65) · [第 27 条 · 制定编制主体](条文补录2201.lean#L714) |
| [辽宁省实施《中华人民共和国残疾人保障法》办法](原文/辽宁省实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60) | 36 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 职责分工事项](条文补录801.lean#L551) · [第 4 条 · 加强工作](条文补录1701.lean#L350) · [第 5 条 · 组织职责核对](条文补录2801.lean#L468) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 7 条 · 鼓励事项](条文补录1501.lean#L516) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 11 条 · 会同办理](条文补录1201.lean#L858) · [12](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L11) · [13](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L29) · [第 16 条 · 并列义务](条文补录401.lean#L1250) · [17](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L45) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 20 条 · 鼓励事项](条文补录1501.lean#L530) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L831) · [第 23 条 · 明示途径核对](条文补录2701.lean#L220) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L441) · [26](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L63) · [第 27 条 · 条件义务](条文补录401.lean#L1263) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 31 条 · 标准规范核对](条文补录1401.lean#L377) · [第 32 条 · 普遍禁止](条文补录701.lean#L300) · [第 33 条 · 办理程度核对](条文补录2501.lean#L351) |
| [辽宁省实施资源税法授权事项的方案](原文/辽宁省实施资源税法授权事项的方案.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50) | 10 | [2](辽宁省实施资源税法授权事项的方案.lean#L11) · [5](辽宁省实施资源税法授权事项的方案.lean#L31) · [6](辽宁省实施资源税法授权事项的方案.lean#L47) · [7](辽宁省实施资源税法授权事项的方案.lean#L65) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L948) |
| [辽宁省散居少数民族权益保障条例](原文/辽宁省散居少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc) | 28 | [2](辽宁省散居少数民族权益保障条例.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L626) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 6 条 · 阶段禁止](条文补录501.lean#L782) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L474) · [第 10 条 · 阶段义务](条文补录501.lean#L795) · [12](辽宁省散居少数民族权益保障条例.lean#L27) · [第 15 条 · 并列行为核对](条文补录2301.lean#L404) · [第 16 条 · 并列三项任务](条文补录1101.lean#L793) · [18](辽宁省散居少数民族权益保障条例.lean#L45) · [21](辽宁省散居少数民族权益保障条例.lean#L63) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L447) · [第 25 条 · 条件权利行使](条文补录901.lean#L1039) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L988) |
| [辽宁省规章设定罚款限额规定](原文/辽宁省规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321c0a01888a3952864510) | 5 | [2](辽宁省规章设定罚款限额规定.lean#L11) · [3](辽宁省规章设定罚款限额规定.lean#L32) · [4](辽宁省规章设定罚款限额规定.lean#L60) |
| [中国（辽宁）自由贸易试验区条例](原文/中国（辽宁）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a) | 63 | [第 7 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 8 条 · 分项义务](条文补录301.lean#L14) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 17 条 · 办理程度核对](条文补录2501.lean#L13) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 支持事项](条文补录1501.lean#L12) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 32 条 · 支持职责核对](条文补录2801.lean#L13) · [第 33 条 · 义务](行为规范001.lean#L578) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 40 条 · 办理程度核对](条文补录2501.lean#L26) · [第 42 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 43 条 · 义务](行为规范001.lean#L582) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 53 条 · 配合职责核对](条文补录2801.lean#L26) · [第 55 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 57 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 62 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 63 条 · 施行日](条文补录001.lean#L14) |
| [辽宁沿海经济带发展促进条例](原文/辽宁沿海经济带发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956) | 37 | [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 义务](行为规范001.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L32) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 并列原则核对](条文补录1401.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L36) · [第 19 条 · 支持事项](条文补录1501.lean#L40) · [第 20 条 · 义务](行为规范001.lean#L40) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 26 条 · 义务](行为规范001.lean#L44) · [第 28 条 · 义务](行为规范001.lean#L48) · [第 29 条 · 义务](行为规范001.lean#L52) · [第 31 条 · 义务](行为规范001.lean#L56) · [第 32 条 · 义务](行为规范001.lean#L60) · [第 33 条 · 义务](行为规范001.lean#L64) · [第 34 条 · 义务](行为规范001.lean#L68) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [辽宁省专利条例](原文/辽宁省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L35) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 9 条 · 义务](行为规范001.lean#L589) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 并列两项任务](条文补录1101.lean#L13) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 15 条 · 条件许可行为](条文补录901.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L593) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L597) · [第 20 条 · 两项禁止](条文补录601.lean#L14) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L601) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L605) · [第 28 条 · 义务](行为规范001.lean#L609) · [第 30 条 · 任一情形](条文补录001.lean#L27) · [第 31 条 · 列举情形之一](条文补录301.lean#L51) · [第 32 条 · 任一情形](条文补录001.lean#L45) · [第 33 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 34 条 · 义务](行为规范001.lean#L613) · [第 36 条 · 责令事项核对](条文补录2601.lean#L12) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L11) |
| [辽宁省东水济辽工程管理条例](原文/辽宁省东水济辽工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282) | 39 | [第 3 条 · 地域和事项](条文补录301.lean#L75) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L620) · [第 11 条 · 分句条件义务](条文补录601.lean#L27) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 分句条件义务](条文补录601.lean#L40) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 19 条 · 义务](行为规范001.lean#L624) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 23 条 · 义务](行为规范001.lean#L628) · [第 25 条 · 义务](行为规范001.lean#L632) · [第 26 条 · 义务](行为规范001.lean#L636) · [第 27 条 · 并列两项任务](条文补录1101.lean#L26) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 义务](行为规范001.lean#L640) · [第 30 条 · 义务](行为规范001.lean#L644) · [第 31 条 · 义务](行为规范001.lean#L648) · [第 33 条 · 罚款区间](条文补录001.lean#L64) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) |
| [辽宁省中医药条例](原文/辽宁省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea) | 61 | [第 2 条 · 地域和事项](条文补录301.lean#L91) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 义务](行为规范001.lean#L655) · [第 6 条 · 条件义务](条文补录401.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L659) · [第 11 条 · 条件义务](条文补录401.lean#L54) · [第 12 条 · 数量下限](条文补录101.lean#L13) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 15 条 · 任一情形](条文补录001.lean#L83) · [第 17 条 · 义务](行为规范001.lean#L663) · [第 18 条 · 义务](行为规范001.lean#L667) · [第 20 条 · 义务](行为规范001.lean#L671) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 24 条 · 义务](行为规范001.lean#L675) · [第 25 条 · 义务](行为规范001.lean#L679) · [第 26 条 · 义务](行为规范001.lean#L683) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L687) · [第 32 条 · 条件禁止](条文补录401.lean#L67) · [第 33 条 · 鼓励事项](条文补录1501.lean#L54) · [第 36 条 · 并列两项任务](条文补录1101.lean#L39) · [第 37 条 · 会同办理](条文补录1201.lean#L13) · [第 38 条 · 义务](行为规范001.lean#L691) · [第 41 条 · 义务](行为规范001.lean#L695) · [第 42 条 · 义务](行为规范001.lean#L699) · [第 43 条 · 两项禁止](条文补录601.lean#L53) · [第 46 条 · 义务](行为规范001.lean#L703) · [第 47 条 · 义务](行为规范001.lean#L707) · [第 48 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 50 条 · 义务](行为规范001.lean#L711) · [第 53 条 · 条件许可行为](条文补录901.lean#L25) · [第 55 条 · 义务](行为规范001.lean#L715) · [第 56 条 · 义务](行为规范001.lean#L719) · [第 59 条 · 罚款区间](数值规则.lean#L27) · [第 60 条 · 法律法规转致](条文补录1001.lean#L39) · [第 61 条 · 施行日](条文补录001.lean#L101) |
| [辽宁省义务教育条例](原文/辽宁省义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b) | 42 | [第 2 条 · 可选办理方式](条文补录3101.lean#L68) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 6 条 · 并列义务](条文补录401.lean#L80) · [第 7 条 · 并列公开核对](条文补录2301.lean#L12) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L726) · [第 10 条 · 义务](行为规范001.lean#L730) · [第 11 条 · 义务](行为规范001.lean#L734) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 13 条 · 标准规范核对](条文补录1401.lean#L39) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 15 条 · 义务](行为规范001.lean#L738) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 17 条 · 办理管理主体](条文补录2201.lean#L12) · [第 19 条 · 禁止](行为规范001.lean#L742) · [第 20 条 · 义务](行为规范001.lean#L746) · [第 21 条 · 义务](行为规范001.lean#L750) · [第 22 条 · 义务](行为规范001.lean#L754) · [第 23 条 · 组织活动](条文补录1701.lean#L25) · [第 24 条 · 并列四项任务](条文补录1101.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L758) · [第 26 条 · 禁止行为](条文补录001.lean#L114) · [第 27 条 · 义务](行为规范001.lean#L762) · [第 28 条 · 义务](行为规范001.lean#L766) · [第 30 条 · 义务](行为规范001.lean#L770) · [第 31 条 · 禁止行为](条文补录001.lean#L134) · [第 32 条 · 义务](行为规范001.lean#L774) · [第 33 条 · 办理管理主体](条文补录2201.lean#L25) · [第 39 条 · 责令事项核对](条文补录2601.lean#L26) |
| [辽宁省乡村振兴促进条例](原文/辽宁省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97) | 53 | [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 4 条 · 义务](行为规范001.lean#L781) · [第 5 条 · 各级职责](条文补录701.lean#L14) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 9 条 · 义务](行为规范001.lean#L785) · [第 11 条 · 推进职责核对](条文补录2801.lean#L78) · [第 12 条 · 义务](行为规范001.lean#L789) · [第 13 条 · 义务](行为规范001.lean#L793) · [第 14 条 · 义务](行为规范001.lean#L797) · [第 15 条 · 义务](行为规范001.lean#L801) · [第 16 条 · 义务](行为规范001.lean#L805) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 20 条 · 义务](行为规范001.lean#L809) · [第 21 条 · 义务](行为规范001.lean#L813) · [第 23 条 · 并列两项任务](条文补录1101.lean#L65) · [第 24 条 · 各级职责](条文补录701.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L817) · [第 26 条 · 义务](行为规范001.lean#L821) · [第 27 条 · 义务](行为规范001.lean#L825) · [第 28 条 · 义务](行为规范001.lean#L829) · [第 29 条 · 加强工作](条文补录1701.lean#L38) · [第 30 条 · 义务](行为规范001.lean#L833) · [第 31 条 · 义务](行为规范001.lean#L837) · [第 32 条 · 义务](行为规范001.lean#L841) · [第 33 条 · 加强工作](条文补录1701.lean#L51) · [第 35 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 37 条 · 义务](行为规范001.lean#L845) · [第 39 条 · 义务](行为规范001.lean#L849) · [第 40 条 · 并列两项任务](条文补录1101.lean#L78) · [第 41 条 · 义务](行为规范001.lean#L853) · [第 43 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 44 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 45 条 · 义务](行为规范001.lean#L857) · [第 46 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 47 条 · 各级职责](条文补录701.lean#L40) · [第 49 条 · 义务](行为规范001.lean#L861) · [第 50 条 · 报告报送要求](条文补录2401.lean#L11) · [第 53 条 · 施行日](条文补录001.lean#L154) |
| [辽宁省乡镇人民代表大会工作条例](原文/辽宁省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb) | 33 | [第 4 条 · 每届会议任期起止核对](条文补录4601.lean#L10) · [第 5 条 · 清单职权适用](条文补录2001.lean#L41) · [第 6 条 · 行使条件与完整事项](条文补录2101.lean#L51) · [第 7 条 · 数量下限](条文补录101.lean#L26) · [第 9 条 · 数量上限](条文补录101.lean#L39) · [第 11 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 13 条 · 通知告知要求](条文补录2401.lean#L24) · [第 14 条 · 过半数](条文补录101.lean#L51) · [第 15 条 · 主体许可行为](条文补录901.lean#L38) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 18 条 · 条件许可行为](条文补录901.lean#L51) · [第 19 条 · 通知告知要求](条文补录2401.lean#L37) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 29 条 · 主体许可行为](条文补录901.lean#L64) · [第 30 条 · 过半数](条文补录101.lean#L64) |
| [辽宁省人力资源市场条例](原文/辽宁省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L868) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 13 条 · 明示途径核对](条文补录2701.lean#L25) · [第 14 条 · 并列两项任务](条文补录1101.lean#L91) · [第 16 条 · 义务](行为规范001.lean#L872) · [第 17 条 · 义务](行为规范001.lean#L876) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L880) · [第 24 条 · 日数余量](条文补录001.lean#L167) · [第 25 条 · 期限余量](数值规则.lean#L40) · [第 26 条 · 日数余量](条文补录001.lean#L182) · [第 27 条 · 义务](行为规范001.lean#L884) · [第 28 条 · 义务](行为规范001.lean#L888) · [第 29 条 · 条件义务](条文补录401.lean#L93) · [第 30 条 · 未满周岁](条文补录101.lean#L78) · [第 31 条 · 规定要求核对](条文补录1401.lean#L52) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 33 条 · 条件禁止](条文补录401.lean#L106) · [第 34 条 · 条件权利行使](条文补录901.lean#L77) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 37 条 · 义务](行为规范001.lean#L892) · [第 38 条 · 义务](行为规范001.lean#L896) · [第 40 条 · 义务](行为规范001.lean#L900) · [第 41 条 · 义务](行为规范001.lean#L904) · [第 42 条 · 主体许可行为](条文补录901.lean#L90) · [第 43 条 · 任一情形](条文补录001.lean#L195) · [第 45 条 · 罚款区间](条文补录001.lean#L213) · [第 46 条 · 法律法规转致](条文补录1001.lean#L52) |
| [辽宁省人民代表大会代表建议、批评和意见工作条例](原文/辽宁省人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5) | 28 | [第 6 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 办理管理主体](条文补录2201.lean#L38) · [第 10 条 · 办理管理主体](条文补录2201.lean#L51) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 期限余量](数值规则.lean#L53) · [第 15 条 · 如实提供](条文补录1201.lean#L26) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 19 条 · 数量上限](条文补录101.lean#L102) · [第 22 条 · 可选办理方式](条文补录3101.lean#L96) · [第 24 条 · 义务](行为规范001.lean#L911) · [第 25 条 · 表彰适用对象核对](条文补录4801.lean#L12) · [第 26 条 · 报告报送要求](条文补录2401.lean#L50) |
| [辽宁省人民代表大会及其常务委员会立法条例](原文/辽宁省人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7) | 95 | [第 5 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 13 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 16 条 · 派员职责核对](条文补录2801.lean#L91) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 20 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 22 条 · 过半数](条文补录101.lean#L120) · [第 23 条 · 公告发布主体](条文补录2201.lean#L64) · [第 25 条 · 条件许可行为](条文补录901.lean#L103) · [第 26 条 · 条件义务](条文补录401.lean#L158) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 28 条 · 并列行为核对](条文补录2301.lean#L26) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 阶段义务](条文补录501.lean#L41) · [第 33 条 · 条件许可行为](条文补录901.lean#L116) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 35 条 · 派员职责核对](条文补录2801.lean#L104) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 37 条 · 分句条件义务](条文补录601.lean#L66) · [第 38 条 · 阶段义务](条文补录501.lean#L54) · [第 39 条 · 报告报送要求](条文补录2401.lean#L63) · [第 41 条 · 数量下限](条文补录101.lean#L133) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 过半数](条文补录101.lean#L144) · [第 46 条 · 可选决策程序](条文补录3101.lean#L166) · [第 47 条 · 可选办理方式](条文补录3101.lean#L180) · [第 49 条 · 阶段义务](条文补录501.lean#L67) · [第 50 条 · 条件许可行为](条文补录901.lean#L129) · [第 52 条 · 决定审批主体](条文补录2201.lean#L77) · [第 54 条 · 条件义务](条文补录401.lean#L171) · [第 55 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 56 条 · 过半数](条文补录101.lean#L159) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 60 条 · 决定审批主体](条文补录2201.lean#L90) · [第 63 条 · 过半数](条文补录101.lean#L172) · [第 67 条 · 决定审批主体](条文补录2201.lean#L103) · [第 68 条 · 主体权利行使](条文补录901.lean#L142) · [第 69 条 · 期限余量](数值规则.lean#L66) · [第 71 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 72 条 · 公示公开要求](条文补录2401.lean#L76) · [第 73 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 74 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 75 条 · 任一情形](条文补录001.lean#L226) · [第 79 条 · 报告报送要求](条文补录2401.lean#L89) · [第 80 条 · 义务](行为规范001.lean#L918) · [第 81 条 · 条件许可行为](条文补录901.lean#L155) · [第 82 条 · 征求职责核对](条文补录2801.lean#L117) · [第 83 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 85 条 · 条件义务](条文补录401.lean#L184) · [第 86 条 · 条件许可行为](条文补录901.lean#L168) · [第 87 条 · 列举情形之一](条文补录301.lean#L139) · [第 88 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 92 条 · 及时办理](条文补录1201.lean#L39) · [第 94 条 · 许可条件与完整事项](条文补录2101.lean#L103) |
| [辽宁省人民代表大会常务委员会人事任免办法](原文/辽宁省人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13) | 36 | [第 11 条 · 义务](行为规范001.lean#L925) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 15 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 26 条 · 条件许可行为](条文补录901.lean#L181) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 30 条 · 报告报送要求](条文补录2401.lean#L102) · [第 32 条 · 过半数](条文补录101.lean#L185) · [第 33 条 · 可选办理方式](条文补录3101.lean#L208) · [第 34 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 36 条 · 施行日](条文补录001.lean#L244) |
| [辽宁省人民代表大会常务委员会组成人员守则](原文/辽宁省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6) | 12 | [第 3 条 · 义务](行为规范001.lean#L75) · [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 义务](行为规范001.lean#L83) · [第 6 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 7 条 · 阶段义务](条文补录501.lean#L80) · [第 9 条 · 义务](行为规范001.lean#L87) · [第 10 条 · 义务](行为规范001.lean#L91) · [第 11 条 · 分句条件义务](条文补录601.lean#L92) |
| [辽宁省人民代表大会常务委员会议事规则](原文/辽宁省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2) | 54 | [第 4 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 6 条 · 办理程度核对](条文补录2501.lean#L65) · [第 7 条 · 决定审批主体](条文补录2201.lean#L116) · [第 8 条 · 过半数](条文补录101.lean#L201) · [第 9 条 · 制定编制主体](条文补录2201.lean#L129) · [第 12 条 · 可选决策程序](条文补录3101.lean#L236) · [第 13 条 · 条件义务](条文补录401.lean#L210) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L250) · [第 15 条 · 及时办理](条文补录1201.lean#L65) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L264) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L278) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 22 条 · 可选办理方式](条文补录3101.lean#L292) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 26 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 30 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 35 条 · 报告报送要求](条文补录2401.lean#L115) · [第 36 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 37 条 · 及时办理](条文补录1201.lean#L78) · [第 38 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 40 条 · 分句条件义务](条文补录601.lean#L118) · [第 42 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 43 条 · 过半数](条文补录101.lean#L215) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 50 条 · 公告发布主体](条文补录2201.lean#L142) |
| [辽宁省人民代表大会议事规则](原文/辽宁省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1) | 70 | [第 4 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 6 条 · 决定审批主体](条文补录2201.lean#L155) · [第 8 条 · 比例下限](条文补录101.lean#L229) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 13 条 · 过半数](条文补录101.lean#L242) · [第 16 条 · 过半数](条文补录101.lean#L256) · [第 17 条 · 报告报送要求](条文补录2401.lean#L128) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 20 条 · 义务](行为规范001.lean#L98) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L306) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 24 条 · 决定审批主体](条文补录2201.lean#L168) · [第 25 条 · 办理程度核对](条文补录2501.lean#L78) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L320) · [第 29 条 · 义务接收对象核对](条文补录2901.lean#L96) · [第 30 条 · 主体许可行为](条文补录901.lean#L194) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 36 条 · 可选决策程序](条文补录3101.lean#L334) · [第 38 条 · 阶段义务](条文补录501.lean#L93) · [第 39 条 · 及时办理](条文补录1201.lean#L91) · [第 41 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 45 条 · 数量下限](条文补录101.lean#L270) · [第 46 条 · 可选议事与提交程序](条文补录3101.lean#L348) · [第 51 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 56 条 · 条件义务](条文补录401.lean#L223) · [第 58 条 · 主体许可行为](条文补录901.lean#L207) · [第 59 条 · 条件义务](条文补录401.lean#L236) · [第 60 条 · 义务](行为规范001.lean#L102) · [第 64 条 · 过半数](条文补录101.lean#L282) · [第 69 条 · 办理管理主体](条文补录2201.lean#L181) |
| [辽宁省价格监督检查条例](原文/辽宁省价格监督检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab) | 24 | [第 3 条 · 地域和事项](条文补录301.lean#L160) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 逐项职权核对](条文补录4301.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L932) · [第 11 条 · 义务](行为规范001.lean#L936) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 14 条 · 禁止行为](条文补录001.lean#L257) · [第 15 条 · 禁止行为](条文补录001.lean#L275) · [第 17 条 · 法律法规转致](条文补录1001.lean#L65) · [第 18 条 · 法律法规转致](条文补录1001.lean#L78) · [第 19 条 · 司法机关追究分支](条文补录1001.lean#L91) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L104) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L12) |
| [辽宁省企业国有资产监督管理条例](原文/辽宁省企业国有资产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae) | 40 | [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 7 条 · 义务](行为规范001.lean#L109) · [第 8 条 · 义务](行为规范001.lean#L113) · [第 10 条 · 义务](行为规范001.lean#L117) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 13 条 · 义务](行为规范001.lean#L121) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 15 条 · 义务](行为规范001.lean#L125) · [第 17 条 · 义务](行为规范001.lean#L129) · [第 19 条 · 阶段义务](条文补录501.lean#L119) · [第 20 条 · 义务](行为规范001.lean#L133) · [第 21 条 · 周期办理](条文补录1201.lean#L104) · [第 22 条 · 义务](行为规范001.lean#L137) · [第 23 条 · 并列义务](条文补录401.lean#L249) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 29 条 · 义务](行为规范001.lean#L141) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 32 条 · 分句条件义务](条文补录601.lean#L144) · [第 33 条 · 义务](行为规范001.lean#L145) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 37 条 · 法律法规转致](条文补录1001.lean#L117) · [第 39 条 · 另有规定转致核对](条文补录3301.lean#L12) |
| [辽宁省企业工资集体协商条例](原文/辽宁省企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2) | 54 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L943) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 8 条 · 并列四项任务](条文补录1101.lean#L104) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 11 条 · 义务](行为规范001.lean#L947) · [第 14 条 · 阶段义务](条文补录501.lean#L132) · [第 15 条 · 主体许可行为](条文补录901.lean#L220) · [第 16 条 · 清单职责适用](条文补录2001.lean#L55) · [第 17 条 · 义务](行为规范001.lean#L951) · [第 19 条 · 阶段禁止](条文补录501.lean#L145) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L362) · [第 24 条 · 日数余量](条文补录001.lean#L298) · [第 26 条 · 主体许可行为](条文补录901.lean#L233) · [第 27 条 · 及时办理](条文补录1201.lean#L130) · [第 28 条 · 日数余量](条文补录001.lean#L311) · [第 29 条 · 日数余量](条文补录001.lean#L325) · [第 30 条 · 日数余量](条文补录001.lean#L344) · [第 32 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 33 条 · 比例下限](条文补录101.lean#L297) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 40 条 · 期限余量](数值规则.lean#L80) · [第 46 条 · 条件许可行为](条文补录901.lean#L246) · [第 47 条 · 条件许可行为](条文补录901.lean#L259) · [第 49 条 · 责令改正主体](条文补录2201.lean#L194) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L143) |
| [辽宁省企业权益保护条例](原文/辽宁省企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3) | 39 | [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 9 条 · 分句条件义务](条文补录601.lean#L157) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 16 条 · 政策表述与方式](条文补录1901.lean#L251) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 18 条 · 并列两项任务](条文补录1101.lean#L117) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 20 条 · 分句条件义务](条文补录601.lean#L170) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 23 条 · 义务](行为规范001.lean#L152) · [第 24 条 · 义务](行为规范001.lean#L156) · [第 25 条 · 义务](行为规范001.lean#L160) · [第 26 条 · 分句条件义务](条文补录601.lean#L183) · [第 27 条 · 主体权利行使](条文补录901.lean#L272) · [第 28 条 · 义务](行为规范001.lean#L164) · [第 29 条 · 阶段义务](条文补录501.lean#L158) · [第 31 条 · 义务](行为规范001.lean#L168) · [第 34 条 · 可选办理方式](条文补录3101.lean#L376) · [第 35 条 · 义务](行为规范001.lean#L172) |
| [辽宁省企业民主管理条例](原文/辽宁省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L176) · [第 5 条 · 义务](行为规范001.lean#L958) · [第 6 条 · 指导帮助职责核对](条文补录2801.lean#L143) · [第 7 条 · 并列行为核对](条文补录2301.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L962) · [第 11 条 · 主体许可行为](条文补录901.lean#L285) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L390) · [第 15 条 · 清单职权适用](条文补录2001.lean#L69) · [第 17 条 · 规定要求核对](条文补录1401.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L966) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 20 条 · 主体许可行为](条文补录901.lean#L298) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L404) · [第 24 条 · 施行日](条文补录001.lean#L357) |
| [辽宁省优化营商环境条例](原文/辽宁省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde) | 65 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 10 条 · 数量上限](条文补录101.lean#L311) · [第 11 条 · 义务](行为规范001.lean#L973) · [第 12 条 · 义务](行为规范001.lean#L977) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 15 条 · 并列两项任务](条文补录1101.lean#L130) · [第 17 条 · 并列两项任务](条文补录1101.lean#L143) · [第 21 条 · 义务](行为规范001.lean#L981) · [第 23 条 · 义务](行为规范001.lean#L985) · [第 26 条 · 期限余量](数值规则.lean#L94) · [第 27 条 · 工作日数余量](条文补录001.lean#L370) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 30 条 · 明示途径核对](条文补录2701.lean#L64) · [第 31 条 · 及时办理](条文补录1201.lean#L156) · [第 32 条 · 义务](行为规范001.lean#L989) · [第 34 条 · 日数余量](条文补录001.lean#L384) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 38 条 · 分句条件义务](条文补录601.lean#L196) · [第 40 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L209) · [第 43 条 · 阶段义务](条文补录501.lean#L171) · [第 44 条 · 分项禁止](条文补录301.lean#L192) · [第 45 条 · 义务](行为规范001.lean#L993) · [第 47 条 · 义务](行为规范001.lean#L997) · [第 48 条 · 加强工作](条文补录1701.lean#L77) · [第 50 条 · 阶段禁止](条文补录501.lean#L184) · [第 51 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 52 条 · 办理程度核对](条文补录2501.lean#L104) · [第 53 条 · 加强工作](条文补录1701.lean#L90) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 56 条 · 并列五项任务](条文补录1101.lean#L156) · [第 57 条 · 鼓励事项](条文补录1501.lean#L110) · [第 58 条 · 加强工作](条文补录1701.lean#L103) |
| [辽宁省会计管理条例](原文/辽宁省会计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6) | 37 | [第 3 条 · 分项义务](条文补录301.lean#L223) · [第 4 条 · 义务](行为规范001.lean#L1004) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 7 条 · 阶段义务](条文补录501.lean#L197) · [第 8 条 · 登记备案要求](条文补录2401.lean#L141) · [第 9 条 · 分项义务](条文补录301.lean#L247) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L418) · [第 12 条 · 分句条件禁止](条文补录601.lean#L222) · [第 13 条 · 义务](行为规范001.lean#L1008) · [第 14 条 · 义务](行为规范001.lean#L1012) · [第 15 条 · 禁止行为](条文补录001.lean#L399) · [第 16 条 · 普遍禁止](条文补录701.lean#L66) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 义务](行为规范001.lean#L1016) · [第 20 条 · 分项义务](条文补录301.lean#L269) · [第 21 条 · 分项义务](条文补录301.lean#L288) · [第 23 条 · 义务](行为规范001.lean#L1020) · [第 24 条 · 义务](行为规范001.lean#L1024) · [第 25 条 · 阶段义务](条文补录501.lean#L210) · [第 27 条 · 阶段义务](条文补录501.lean#L223) · [第 28 条 · 及时办理](条文补录1201.lean#L182) · [第 29 条 · 分句条件义务](条文补录601.lean#L235) · [第 30 条 · 义务与禁止](条文补录601.lean#L248) · [第 31 条 · 限期指令核对](条文补录2601.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L418) · [第 34 条 · 罚款区间](数值规则.lean#L107) · [第 35 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L26) |
| [辽宁省促进中小企业发展条例](原文/辽宁省促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2) | 41 | [第 3 条 · 义务](行为规范001.lean#L179) · [第 5 条 · 义务](行为规范001.lean#L183) · [第 6 条 · 办理程度核对](条文补录2501.lean#L117) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 办理管理主体](条文补录2201.lean#L207) · [第 10 条 · 鼓励事项](条文补录1501.lean#L124) · [第 11 条 · 鼓励事项](条文补录1501.lean#L138) · [第 12 条 · 义务](行为规范001.lean#L187) · [第 13 条 · 义务](行为规范001.lean#L191) · [第 14 条 · 公示材料内容核对](条文补录3001.lean#L116) · [第 17 条 · 义务](行为规范001.lean#L195) · [第 18 条 · 义务](行为规范001.lean#L199) · [第 19 条 · 义务](行为规范001.lean#L203) · [第 22 条 · 支持事项](条文补录1501.lean#L152) · [第 23 条 · 义务](行为规范001.lean#L207) · [第 24 条 · 政策表述与资格](条文补录1901.lean#L279) · [第 25 条 · 义务](行为规范001.lean#L211) · [第 26 条 · 义务](行为规范001.lean#L215) · [第 27 条 · 义务](行为规范001.lean#L219) · [第 28 条 · 鼓励事项](条文补录1501.lean#L166) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 30 条 · 支持事项](条文补录1501.lean#L180) · [第 31 条 · 并列两项任务](条文补录1101.lean#L169) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 34 条 · 鼓励事项](条文补录1501.lean#L194) · [第 35 条 · 义务](行为规范001.lean#L223) · [第 36 条 · 义务](行为规范001.lean#L227) · [第 37 条 · 分句条件义务](条文补录601.lean#L261) · [第 39 条 · 义务](行为规范001.lean#L231) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L39) |
| [辽宁省促进市场公平竞争条例](原文/辽宁省促进市场公平竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L307) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 9 条 · 并列三项任务](条文补录1101.lean#L182) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 12 条 · 义务与禁止](条文补录601.lean#L274) · [第 14 条 · 并列行为核对](条文补录2301.lean#L54) · [第 17 条 · 禁止](行为规范001.lean#L1031) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 22 条 · 义务](行为规范001.lean#L1035) · [第 23 条 · 义务](行为规范001.lean#L1039) · [第 24 条 · 义务](行为规范001.lean#L1043) · [第 25 条 · 分句条件义务](条文补录601.lean#L287) · [第 27 条 · 义务](行为规范001.lean#L1047) · [第 29 条 · 义务](行为规范001.lean#L1051) · [第 30 条 · 并列三项任务](条文补录1101.lean#L195) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L156) · [第 32 条 · 罚款区间](数值规则.lean#L120) · [第 33 条 · 罚款区间](条文补录001.lean#L432) · [第 34 条 · 罚款区间](条文补录001.lean#L445) · [第 36 条 · 施行日](条文补录001.lean#L458) |
| [辽宁省全民健身条例](原文/辽宁省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L323) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 11 条 · 周期办理](条文补录1201.lean#L195) · [第 12 条 · 义务](行为规范001.lean#L1058) · [第 13 条 · 组织活动](条文补录1701.lean#L129) · [第 14 条 · 义务](行为规范001.lean#L1062) · [第 15 条 · 义务](行为规范001.lean#L1066) · [第 16 条 · 义务](行为规范001.lean#L1070) · [第 18 条 · 办理程度核对](条文补录2501.lean#L130) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 22 条 · 普遍禁止](条文补录701.lean#L79) · [第 23 条 · 禁止](行为规范001.lean#L1074) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 27 条 · 义务](行为规范001.lean#L1078) · [第 29 条 · 结合情形核对](条文补录2701.lean#L77) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 31 条 · 条件许可行为](条文补录901.lean#L311) · [第 33 条 · 义务](行为规范001.lean#L1082) · [第 34 条 · 鼓励事项](条文补录1501.lean#L208) · [第 35 条 · 条件义务](条文补录401.lean#L275) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 40 条 · 责令事项核对](条文补录2601.lean#L54) · [第 42 条 · 罚款区间](数值规则.lean#L133) |
| [辽宁省公共安全技术防范条例](原文/辽宁省公共安全技术防范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L339) · [第 4 条 · 普遍禁止](条文补录701.lean#L105) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 11 条 · 分项义务](条文补录301.lean#L355) · [第 13 条 · 符合要求核对](条文补录3801.lean#L82) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 18 条 · 阶段义务](条文补录501.lean#L236) · [第 19 条 · 事后履责分支核对](条文补录3701.lean#L138) · [第 20 条 · 分项义务](条文补录301.lean#L374) · [第 21 条 · 禁止行为](条文补录001.lean#L471) · [第 22 条 · 禁止行为](条文补录001.lean#L489) · [第 23 条 · 数量下限](条文补录101.lean#L323) · [第 24 条 · 数量下限](条文补录101.lean#L335) · [第 26 条 · 义务](行为规范001.lean#L1089) · [第 27 条 · 阶段义务](条文补录501.lean#L249) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L208) |
| [辽宁省公安机关警务辅助人员管理条例](原文/辽宁省公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5) | 43 | [第 3 条 · 地域和事项](条文补录301.lean#L393) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 10 条 · 清单义务适用](条文补录2001.lean#L83) · [第 12 条 · 任一情形](条文补录001.lean#L506) · [第 22 条 · 义务](行为规范001.lean#L1096) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 26 条 · 义务](行为规范001.lean#L1100) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 31 条 · 义务](行为规范001.lean#L1104) · [第 32 条 · 义务](行为规范001.lean#L1108) · [第 33 条 · 义务](行为规范001.lean#L1112) · [第 34 条 · 义务](行为规范001.lean#L1116) · [第 35 条 · 条件义务](条文补录401.lean#L288) · [第 37 条 · 任一情形](条文补录001.lean#L525) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 43 条 · 施行日](条文补录001.lean#L546) |
| [辽宁省公路条例](原文/辽宁省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47) | 50 | [第 4 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 5 条 · 条件义务](条文补录401.lean#L301) · [第 6 条 · 规划方案核对](条文补录1401.lean#L78) · [第 7 条 · 数量下限](条文补录101.lean#L351) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 11 条 · 数量下限](条文补录101.lean#L362) · [第 12 条 · 规定要求核对](条文补录1401.lean#L91) · [第 14 条 · 全部条件](条文补录001.lean#L559) · [第 15 条 · 分句条件义务](条文补录601.lean#L313) · [第 16 条 · 条件义务](条文补录401.lean#L314) · [第 17 条 · 提前量](条文补录101.lean#L376) · [第 19 条 · 直接负责事项](条文补录801.lean#L146) · [第 20 条 · 办理管理主体](条文补录2201.lean#L220) · [第 21 条 · 义务](行为规范001.lean#L1123) · [第 22 条 · 配合职责核对](条文补录2801.lean#L182) · [第 23 条 · 立即办理](条文补录1201.lean#L208) · [第 24 条 · 分项义务](条文补录301.lean#L409) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 31 条 · 禁止行为](条文补录001.lean#L578) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 38 条 · 罚款区间](数值规则.lean#L146) · [第 39 条 · 任一情形](条文补录001.lean#L598) · [第 40 条 · 罚款区间](条文补录001.lean#L613) · [第 41 条 · 罚款区间](条文补录001.lean#L628) · [第 42 条 · 罚款区间](条文补录001.lean#L641) · [第 43 条 · 罚款区间](条文补录001.lean#L659) · [第 44 条 · 任一情形](条文补录001.lean#L672) · [第 45 条 · 条件义务](条文补录401.lean#L327) · [第 46 条 · 阶段义务](条文补录501.lean#L262) · [第 48 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 49 条 · 列举行为行政处分核对](条文补录3401.lean#L40) |
| [辽宁省兵役工作条例](原文/辽宁省兵役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c) | 31 | [第 8 条 · 年满周岁](条文补录101.lean#L389) · [第 12 条 · 阶段义务](条文补录501.lean#L275) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L335) |
| [辽宁省养犬管理规定](原文/辽宁省养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L427) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 可选办理方式](条文补录3101.lean#L432) · [第 14 条 · 期限余量](数值规则.lean#L159) · [第 15 条 · 日数余量](条文补录001.lean#L687) · [第 16 条 · 日数余量](条文补录001.lean#L701) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 18 条 · 并列义务](条文补录401.lean#L340) · [第 29 条 · 分句条件义务](条文补录601.lean#L352) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L247) |
| [辽宁省养老服务条例](原文/辽宁省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917) | 84 | [第 2 条 · 地域和事项](条文补录301.lean#L443) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 10 条 · 条件许可行为](条文补录901.lean#L324) · [第 11 条 · 分句条件义务](条文补录601.lean#L365) · [第 12 条 · 分句条件义务](条文补录601.lean#L378) · [第 13 条 · 职责分工事项](条文补录801.lean#L191) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 16 条 · 条件下的两项禁止](条文补录601.lean#L391) · [第 17 条 · 推进职责核对](条文补录2801.lean#L208) · [第 18 条 · 并列三项任务](条文补录1101.lean#L208) · [第 21 条 · 许可条件与方式](条文补录2101.lean#L233) · [第 22 条 · 义务](行为规范001.lean#L1130) · [第 23 条 · 鼓励事项](条文补录1501.lean#L222) · [第 25 条 · 鼓励事项](条文补录1501.lean#L236) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 27 条 · 义务](行为规范001.lean#L1134) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 32 条 · 义务](行为规范001.lean#L1138) · [第 33 条 · 义务](行为规范001.lean#L1142) · [第 34 条 · 义务](行为规范001.lean#L1146) · [第 35 条 · 义务](行为规范001.lean#L1150) · [第 36 条 · 提前量](条文补录101.lean#L400) · [第 37 条 · 并列三项任务](条文补录1101.lean#L221) · [第 38 条 · 条件许可行为](条文补录901.lean#L337) · [第 39 条 · 并列两项任务](条文补录1101.lean#L234) · [第 41 条 · 支持职责核对](条文补录2801.lean#L221) · [第 42 条 · 推动职责核对](条文补录2801.lean#L234) · [第 44 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 45 条 · 并列四项任务](条文补录1101.lean#L247) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 48 条 · 主体许可行为](条文补录901.lean#L350) · [第 49 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 50 条 · 义务](行为规范001.lean#L1154) · [第 51 条 · 义务](行为规范001.lean#L1158) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 55 条 · 支持事项](条文补录1501.lean#L250) · [第 56 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 60 条 · 义务](行为规范001.lean#L1162) · [第 61 条 · 政策表述与资格](条文补录1901.lean#L433) · [第 63 条 · 鼓励事项](条文补录1501.lean#L278) · [第 64 条 · 义务](行为规范001.lean#L1166) · [第 66 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 67 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 68 条 · 统筹职责核对](条文补录2801.lean#L247) · [第 70 条 · 并列三项任务](条文补录1101.lean#L260) · [第 71 条 · 义务](行为规范001.lean#L1170) · [第 72 条 · 义务](行为规范001.lean#L1174) · [第 73 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 74 条 · 义务](行为规范001.lean#L1178) · [第 75 条 · 义务](行为规范001.lean#L1182) · [第 76 条 · 并列行为核对](条文补录2301.lean#L68) · [第 77 条 · 阶段义务](条文补录501.lean#L288) · [第 78 条 · 禁止行为](条文补录001.lean#L726) · [第 79 条 · 罚款区间](数值规则.lean#L172) · [第 80 条 · 倍数罚款](条文补录101.lean#L412) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 82 条 · 法律法规转致](条文补录1001.lean#L273) · [第 84 条 · 施行日](条文补录001.lean#L744) |
| [辽宁省兽医管理条例](原文/辽宁省兽医管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1) | 39 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 6 条 · 义务](行为规范002.lean#L12) · [第 8 条 · 法律行政法规转致](条文补录1001.lean#L286) · [第 9 条 · 任一情形](条文补录001.lean#L757) · [第 10 条 · 任一情形](条文补录001.lean#L774) · [第 11 条 · 条件义务](条文补录401.lean#L353) · [第 14 条 · 清单义务适用](条文补录2001.lean#L97) · [第 16 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 阶段禁止](条文补录501.lean#L301) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 25 条 · 义务](行为规范002.lean#L16) · [第 26 条 · 义务](行为规范002.lean#L20) · [第 27 条 · 办理管理主体](条文补录2201.lean#L233) · [第 28 条 · 阶段义务](条文补录501.lean#L314) · [第 29 条 · 罚款区间](条文补录001.lean#L793) · [第 30 条 · 罚款区间](条文补录001.lean#L810) · [第 31 条 · 罚款区间](数值规则.lean#L186) · [第 32 条 · 罚款区间](条文补录001.lean#L829) · [第 33 条 · 罚款区间](条文补录001.lean#L846) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L299) · [第 36 条 · 日数余量](条文补录001.lean#L863) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L325) |
| [辽宁省农业机械化促进条例](原文/辽宁省农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b) | 35 | [第 2 条 · 职责分工事项](条文补录801.lean#L206) · [第 3 条 · 义务](行为规范002.lean#L27) · [第 4 条 · 义务](行为规范002.lean#L31) · [第 5 条 · 义务](行为规范002.lean#L35) · [第 6 条 · 鼓励事项](条文补录1501.lean#L306) · [第 7 条 · 义务](行为规范002.lean#L39) · [第 8 条 · 义务](行为规范002.lean#L43) · [第 9 条 · 义务](行为规范002.lean#L47) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 11 条 · 义务](行为规范002.lean#L51) · [第 12 条 · 县级以上职责](条文补录701.lean#L118) · [第 13 条 · 义务](行为规范002.lean#L55) · [第 14 条 · 义务](行为规范002.lean#L59) · [第 15 条 · 义务](行为规范002.lean#L63) · [第 16 条 · 并列行为核对](条文补录2301.lean#L82) · [第 17 条 · 期限余量](数值规则.lean#L199) · [第 18 条 · 义务](行为规范002.lean#L67) · [第 19 条 · 义务](行为规范002.lean#L71) · [第 21 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 22 条 · 日数余量](条文补录001.lean#L878) · [第 23 条 · 分项禁止](条文补录301.lean#L459) · [第 24 条 · 分项禁止](条文补录301.lean#L478) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 26 条 · 条件义务](条文补录401.lean#L379) · [第 27 条 · 义务](行为规范002.lean#L75) · [第 28 条 · 义务](行为规范002.lean#L79) · [第 29 条 · 义务](行为规范002.lean#L83) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L53) |
| [辽宁省农业资源综合管理与保护条例](原文/辽宁省农业资源综合管理与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530) | 37 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 5 条 · 义务](行为规范001.lean#L238) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 9 条 · 表彰或奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 办理管理主体](条文补录2201.lean#L246) · [第 12 条 · 直接负责事项](条文补录801.lean#L236) · [第 14 条 · 组织实施主体](条文补录2201.lean#L259) · [第 15 条 · 决定审批主体](条文补录2201.lean#L272) · [第 16 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 18 条 · 组织实施主体](条文补录2201.lean#L285) · [第 19 条 · 制定编制主体](条文补录2201.lean#L298) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 22 条 · 办理程度核对](条文补录2501.lean#L156) · [第 25 条 · 分句条件禁止](条文补录601.lean#L417) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L54) |
| [辽宁省农业集体经济承包合同条例](原文/辽宁省农业集体经济承包合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7) | 41 | [第 4 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 7 条 · 协助职责核对](条文补录2801.lean#L260) · [第 10 条 · 条件义务](条文补录401.lean#L392) · [第 14 条 · 可选办理方式](条文补录3101.lean#L446) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 18 条 · 条件义务](条文补录401.lean#L405) · [第 21 条 · 任一情形](条文补录001.lean#L892) · [第 22 条 · 分句条件义务](条文补录601.lean#L430) · [第 24 条 · 期限余量](数值规则.lean#L213) · [第 26 条 · 任一情形](条文补录001.lean#L909) · [第 27 条 · 任一情形](条文补录001.lean#L927) · [第 30 条 · 条件义务](条文补录401.lean#L418) · [第 31 条 · 日数余量](条文补录001.lean#L944) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 33 条 · 直接负责事项](条文补录801.lean#L251) · [第 34 条 · 条件义务](条文补录401.lean#L431) · [第 35 条 · 条件许可行为](条文补录901.lean#L363) · [第 37 条 · 并列行为核对](条文补录2301.lean#L96) |
| [辽宁省农作物种子管理条例](原文/辽宁省农作物种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L497) · [第 3 条 · 职责分工事项](条文补录801.lean#L266) · [第 4 条 · 义务](行为规范002.lean#L90) · [第 5 条 · 周期办理](条文补录1201.lean#L273) · [第 6 条 · 并列三项任务](条文补录1101.lean#L273) · [第 7 条 · 禁止](行为规范002.lean#L94) · [第 8 条 · 义务](行为规范002.lean#L98) · [第 10 条 · 清单义务适用](条文补录2001.lean#L111) · [第 11 条 · 分句条件义务](条文补录601.lean#L443) · [第 14 条 · 阶段义务](条文补录501.lean#L327) · [第 15 条 · 义务](行为规范002.lean#L102) · [第 16 条 · 任一情形](条文补录001.lean#L957) · [第 18 条 · 条件下的两项禁止](条文补录601.lean#L456) · [第 19 条 · 制定编制主体](条文补录2201.lean#L311) · [第 20 条 · 义务](行为规范002.lean#L106) · [第 22 条 · 义务](行为规范002.lean#L110) · [第 25 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 26 条 · 义务](行为规范002.lean#L114) · [第 27 条 · 义务](行为规范002.lean#L118) · [第 28 条 · 义务与禁止](条文补录601.lean#L469) · [第 29 条 · 条件许可行为](条文补录901.lean#L376) · [第 30 条 · 义务](行为规范002.lean#L122) · [第 31 条 · 并列三项任务](条文补录1101.lean#L286) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 35 条 · 并列四项任务](条文补录1101.lean#L299) · [第 37 条 · 罚款区间](数值规则.lean#L226) · [第 38 条 · 罚款区间](条文补录001.lean#L975) · [第 40 条 · 法律法规转致](条文补录1001.lean#L351) · [第 44 条 · 施行日](条文补录001.lean#L988) |
| [辽宁省农村集体资产条例](原文/辽宁省农村集体资产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0) | 29 | [第 9 条 · 主体权利行使](条文补录901.lean#L389) · [第 10 条 · 明确事项核对](条文补录3001.lean#L129) · [第 11 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 12 条 · 可选办理方式](条文补录3101.lean#L460) · [第 14 条 · 分句条件义务](条文补录601.lean#L482) · [第 15 条 · 直接负责事项](条文补录801.lean#L281) · [第 17 条 · 义务](行为规范001.lean#L245) · [第 18 条 · 义务](行为规范001.lean#L249) · [第 20 条 · 义务](行为规范001.lean#L253) · [第 21 条 · 条件义务](条文补录401.lean#L444) · [第 22 条 · 义务](行为规范001.lean#L257) · [第 24 条 · 禁止](行为规范001.lean#L261) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 28 条 · 义务](行为规范001.lean#L265) |
| [辽宁省动物防疫条例](原文/辽宁省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072) | 51 | [第 6 条 · 义务](行为规范002.lean#L129) · [第 7 条 · 义务](行为规范002.lean#L133) · [第 12 条 · 义务](行为规范002.lean#L137) · [第 13 条 · 义务](行为规范002.lean#L141) · [第 15 条 · 义务](行为规范002.lean#L145) · [第 17 条 · 任一情形](条文补录001.lean#L1001) · [第 21 条 · 提前量](条文补录101.lean#L426) · [第 23 条 · 义务](行为规范002.lean#L149) · [第 28 条 · 义务](行为规范002.lean#L153) · [第 30 条 · 义务](行为规范002.lean#L157) · [第 32 条 · 义务](行为规范002.lean#L161) · [第 33 条 · 义务](行为规范002.lean#L165) · [第 34 条 · 义务](行为规范002.lean#L169) · [第 43 条 · 任一情形](条文补录001.lean#L1018) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 49 条 · 法律法规转致](条文补录1001.lean#L377) |
| [辽宁省劳动监察条例](原文/辽宁省劳动监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d) | 25 | [第 2 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 4 条 · 义务](行为规范002.lean#L176) · [第 5 条 · 义务](行为规范002.lean#L180) · [第 6 条 · 并列三项任务](条文补录1101.lean#L312) · [第 8 条 · 办理管理主体](条文补录2201.lean#L324) · [第 10 条 · 主体许可行为](条文补录901.lean#L402) · [第 11 条 · 逐项分工核对](条文补录4301.lean#L60) · [第 14 条 · 期限余量](数值规则.lean#L239) · [第 16 条 · 日数余量](条文补录001.lean#L1035) · [第 17 条 · 工作日数余量](条文补录001.lean#L1052) · [第 19 条 · 列举情形之一](条文补录301.lean#L513) · [第 20 条 · 罚款区间](条文补录001.lean#L1065) · [第 23 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L109) |
| [辽宁省医疗废物管理条例](原文/辽宁省医疗废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3) | 21 | [第 5 条 · 义务](行为规范002.lean#L187) · [第 6 条 · 义务](行为规范002.lean#L191) · [第 7 条 · 义务](行为规范002.lean#L195) · [第 8 条 · 分项义务](条文补录301.lean#L532) · [第 9 条 · 义务](行为规范002.lean#L199) · [第 11 条 · 数量上限](条文补录101.lean#L440) · [第 12 条 · 数量上限](条文补录101.lean#L459) · [第 17 条 · 并列三项任务](条文补录1101.lean#L325) · [第 18 条 · 及时办理](条文补录1201.lean#L286) · [第 20 条 · 罚款区间](数值规则.lean#L252) · [第 21 条 · 施行日](条文补录001.lean#L1079) |
| [辽宁省县乡两级人民代表大会选举实施细则](原文/辽宁省县乡两级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e) | 42 | [第 3 条 · 条件许可行为](条文补录901.lean#L415) · [第 6 条 · 条件义务](条文补录401.lean#L457) · [第 7 条 · 分项义务](条文补录301.lean#L552) · [第 9 条 · 决定审批主体](条文补录2201.lean#L337) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 14 条 · 数量上限](条文补录101.lean#L470) · [第 16 条 · 主体许可行为](条文补录901.lean#L428) · [第 17 条 · 年满周岁](条文补录101.lean#L481) · [第 20 条 · 主体许可行为](条文补录901.lean#L441) · [第 22 条 · 公示公开要求](条文补录2401.lean#L154) · [第 23 条 · 期限余量](数值规则.lean#L265) · [第 24 条 · 条件义务](条文补录401.lean#L470) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 32 条 · 决定审批主体](条文补录2201.lean#L350) · [第 33 条 · 年满周岁](条文补录101.lean#L493) · [第 35 条 · 条件许可行为](条文补录901.lean#L454) |
| [辽宁省县级人民代表大会常务委员会街道工作委员会工作条例](原文/辽宁省县级人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec) | 17 | [第 4 条 · 分项义务](条文补录301.lean#L576) · [第 8 条 · 条件许可行为](条文补录901.lean#L467) · [第 10 条 · 义务](行为规范002.lean#L206) · [第 11 条 · 分句条件义务](条文补录601.lean#L495) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 14 条 · 逐年办理](条文补录1201.lean#L299) · [第 15 条 · 并列两项任务](条文补录1101.lean#L338) · [第 17 条 · 施行日](条文补录001.lean#L1092) |
| [辽宁省反家庭暴力条例](原文/辽宁省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L597) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 分项义务](条文补录301.lean#L620) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 8 条 · 义务](行为规范001.lean#L272) · [第 9 条 · 会同办理](条文补录1201.lean#L312) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 11 条 · 分句条件义务](条文补录601.lean#L508) · [第 16 条 · 组织活动](条文补录1701.lean#L142) · [第 18 条 · 列举情形之一](条文补录301.lean#L642) · [第 19 条 · 义务](行为规范001.lean#L276) · [第 21 条 · 条件义务](条文补录401.lean#L483) · [第 22 条 · 鼓励事项](条文补录1501.lean#L334) · [第 24 条 · 及时办理](条文补录1201.lean#L325) · [第 25 条 · 鼓励事项](条文补录1501.lean#L348) · [第 28 条 · 数量上限](条文补录101.lean#L510) · [第 30 条 · 阶段义务](条文补录501.lean#L340) · [第 31 条 · 条件义务](条文补录401.lean#L496) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 33 条 · 法律法规转致](条文补录1001.lean#L403) |
| [辽宁省反走私综合治理条例](原文/辽宁省反走私综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019) | 25 | [第 2 条 · 地域和事项](条文补录301.lean#L665) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 5 条 · 及时办理](条文补录1201.lean#L338) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [第 8 条 · 并列两项任务](条文补录1101.lean#L351) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 10 条 · 义务](行为规范002.lean#L213) · [第 11 条 · 义务](行为规范002.lean#L217) · [第 12 条 · 数量下限](条文补录101.lean#L522) · [第 14 条 · 义务](行为规范002.lean#L221) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 17 条 · 法律法规转致](条文补录1001.lean#L416) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 22 条 · 期限余量](数值规则.lean#L278) · [第 23 条 · 法律法规转致](条文补录1001.lean#L429) · [第 24 条 · 任一情形](条文补录001.lean#L1105) |
| [辽宁省古生物化石保护条例](原文/辽宁省古生物化石保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd) | 26 | [第 4 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 5 条 · 义务](行为规范002.lean#L228) · [第 6 条 · 义务](行为规范002.lean#L232) · [第 9 条 · 日数余量](条文补录001.lean#L1122) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 12 条 · 阶段义务](条文补录501.lean#L353) · [第 13 条 · 期限余量](数值规则.lean#L292) · [第 14 条 · 义务](行为规范002.lean#L236) · [第 15 条 · 日数余量](条文补录001.lean#L1136) · [第 16 条 · 鼓励事项](条文补录1501.lean#L362) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 18 条 · 日数余量](条文补录001.lean#L1151) · [第 19 条 · 必经手续要求](条文补录3501.lean#L13) · [第 20 条 · 罚款区间](条文补录001.lean#L1164) · [第 21 条 · 倍数罚款](条文补录101.lean#L534) · [第 22 条 · 任一情形](条文补录001.lean#L1179) |
| [辽宁省司法鉴定条例](原文/辽宁省司法鉴定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L681) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 并列原则核对](条文补录1401.lean#L104) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L286) · [第 9 条 · 义务](行为规范002.lean#L243) · [第 10 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 11 条 · 全部条件](条文补录001.lean#L1197) · [第 13 条 · 列举情形之一](条文补录301.lean#L697) · [第 14 条 · 日数余量](条文补录001.lean#L1217) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 16 条 · 任一情形](条文补录001.lean#L1232) · [第 17 条 · 分项义务](条文补录301.lean#L718) · [第 18 条 · 逐项权利核对](条文补录4301.lean#L76) · [第 19 条 · 分项义务](条文补录301.lean#L740) · [第 20 条 · 义务](行为规范002.lean#L247) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 24 条 · 义务](行为规范002.lean#L251) · [第 25 条 · 数量下限](条文补录101.lean#L550) · [第 26 条 · 列举情形之一](条文补录301.lean#L764) · [第 27 条 · 列举情形之一](条文补录301.lean#L786) · [第 28 条 · 列举情形之一](条文补录301.lean#L806) · [第 30 条 · 条件义务](条文补录401.lean#L522) · [第 31 条 · 日数余量](条文补录001.lean#L1255) · [第 32 条 · 条件义务](条文补录401.lean#L535) · [第 33 条 · 数量下限](条文补录101.lean#L561) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 36 条 · 条件义务](条文补录401.lean#L548) · [第 38 条 · 义务](行为规范002.lean#L255) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 42 条 · 期限余量](数值规则.lean#L306) · [第 43 条 · 日数余量](条文补录001.lean#L1270) · [第 45 条 · 罚款区间](条文补录001.lean#L1286) · [第 46 条 · 罚款区间](条文补录001.lean#L1307) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 49 条 · 任一情形](条文补录001.lean#L1329) · [第 51 条 · 施行日](条文补录001.lean#L1348) |
| [辽宁省各级人民代表大会常务委员会规范性文件备案审查条例](原文/辽宁省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97) | 31 | [第 8 条 · 日数余量](条文补录001.lean#L1361) · [第 9 条 · 期限余量](数值规则.lean#L319) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 11 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 13 条 · 条件许可行为](条文补录901.lean#L480) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L194) · [第 18 条 · 条件义务](条文补录401.lean#L561) · [第 20 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 22 条 · 条件义务](条文补录401.lean#L574) · [第 24 条 · 义务](行为规范002.lean#L262) · [第 25 条 · 并列四项任务](条文补录1101.lean#L364) · [第 26 条 · 办理程度核对](条文补录2501.lean#L169) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 28 条 · 阶段义务](条文补录501.lean#L366) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L474) |
| [辽宁省固体废物污染环境防治条例](原文/辽宁省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c) | 67 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 7 条 · 义务](行为规范002.lean#L269) · [第 8 条 · 并列三项任务](条文补录1101.lean#L377) · [第 9 条 · 开展活动](条文补录1701.lean#L168) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 12 条 · 义务](行为规范002.lean#L273) · [第 14 条 · 义务](行为规范002.lean#L277) · [第 15 条 · 分句条件义务](条文补录601.lean#L547) · [第 16 条 · 分句条件义务](条文补录601.lean#L560) · [第 17 条 · 如实提供](条文补录1201.lean#L364) · [第 18 条 · 义务](行为规范002.lean#L281) · [第 19 条 · 义务](行为规范002.lean#L285) · [第 20 条 · 义务](行为规范002.lean#L289) · [第 21 条 · 义务](行为规范002.lean#L293) · [第 22 条 · 条件许可行为](条文补录901.lean#L493) · [第 23 条 · 分句条件义务](条文补录601.lean#L573) · [第 24 条 · 制定文件](条文补录1601.lean#L480) · [第 25 条 · 义务](行为规范002.lean#L297) · [第 26 条 · 直接负责事项](条文补录801.lean#L311) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 28 条 · 规划方案核对](条文补录1401.lean#L117) · [第 29 条 · 加强工作](条文补录1701.lean#L181) · [第 30 条 · 推动职责核对](条文补录2801.lean#L299) · [第 31 条 · 并列行为核对](条文补录2301.lean#L110) · [第 32 条 · 并列四项任务](条文补录1101.lean#L390) · [第 33 条 · 并列三项任务](条文补录1101.lean#L403) · [第 34 条 · 义务与禁止](条文补录601.lean#L586) · [第 35 条 · 义务](行为规范002.lean#L301) · [第 36 条 · 义务](行为规范002.lean#L305) · [第 37 条 · 会同办理](条文补录1201.lean#L377) · [第 38 条 · 分句条件义务](条文补录601.lean#L599) · [第 39 条 · 行动优先性核对](条文补录2501.lean#L182) · [第 41 条 · 义务](行为规范002.lean#L309) · [第 43 条 · 鼓励事项](条文补录1501.lean#L390) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L404) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 46 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 48 条 · 组织活动](条文补录1701.lean#L194) · [第 49 条 · 职责分工事项](条文补录801.lean#L326) · [第 50 条 · 条件义务](条文补录401.lean#L587) · [第 52 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 53 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 54 条 · 义务](行为规范002.lean#L313) · [第 55 条 · 义务](行为规范002.lean#L317) · [第 56 条 · 义务](行为规范002.lean#L321) · [第 57 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 58 条 · 义务](行为规范002.lean#L325) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 60 条 · 标准规范核对](条文补录1401.lean#L130) · [第 61 条 · 条件义务](条文补录401.lean#L600) · [第 62 条 · 义务](行为规范002.lean#L329) · [第 64 条 · 罚款区间](条文补录001.lean#L1381) · [第 65 条 · 罚款区间](数值规则.lean#L333) · [第 66 条 · 法律法规转致](条文补录1001.lean#L442) · [第 67 条 · 施行日](条文补录001.lean#L1394) |
| [辽宁省地下水资源保护条例](原文/辽宁省地下水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c) | 33 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 5 条 · 适应关系核对](条文补录2701.lean#L103) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [第 8 条 · 义务](行为规范002.lean#L336) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 义务](行为规范002.lean#L340) · [第 11 条 · 立即办理](条文补录1201.lean#L416) · [第 12 条 · 并列行为核对](条文补录2301.lean#L124) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 14 条 · 条件禁止](条文补录401.lean#L613) · [第 15 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 16 条 · 并列时效核对](条文补录2301.lean#L138) · [第 17 条 · 任一情形](条文补录001.lean#L1407) · [第 18 条 · 义务与禁止](条文补录601.lean#L612) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 20 条 · 禁止](行为规范002.lean#L344) · [第 21 条 · 义务](行为规范002.lean#L348) · [第 23 条 · 条件义务](条文补录401.lean#L626) · [第 25 条 · 罚款区间](条文补录001.lean#L1425) · [第 27 条 · 罚款区间](条文补录001.lean#L1438) · [第 28 条 · 任一情形](条文补录001.lean#L1451) · [第 30 条 · 罚款区间](数值规则.lean#L346) · [第 32 条 · 列举行为行政处分核对](条文补录3401.lean#L68) |
| [辽宁省地名管理条例](原文/辽宁省地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b) | 32 | [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 3 条 · 职责分工事项](条文补录801.lean#L341) · [第 6 条 · 义务](行为规范002.lean#L355) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 10 条 · 制定编制主体](条文补录2201.lean#L376) · [第 19 条 · 直接负责事项](条文补录801.lean#L356) · [第 25 条 · 办理管理主体](条文补录2201.lean#L389) · [第 27 条 · 任一情形](条文补录001.lean#L1466) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L468) |
| [辽宁省地方储备粮管理条例](原文/辽宁省地方储备粮管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44) | 21 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 批准或同意等前提](条文补录501.lean#L379) · [第 4 条 · 并列义务](条文补录401.lean#L639) · [第 5 条 · 义务](行为规范002.lean#L362) · [第 7 条 · 义务](行为规范002.lean#L366) · [第 8 条 · 数量下限](条文补录101.lean#L574) · [第 9 条 · 义务](行为规范002.lean#L370) · [第 10 条 · 数量上限](条文补录101.lean#L588) · [第 11 条 · 并列两项任务](条文补录1101.lean#L416) · [第 12 条 · 义务](行为规范002.lean#L374) · [第 14 条 · 义务](行为规范002.lean#L378) · [第 15 条 · 义务](行为规范002.lean#L382) · [第 16 条 · 分句条件义务](条文补录601.lean#L625) · [第 18 条 · 罚款区间](数值规则.lean#L359) · [第 19 条 · 罚款区间](条文补录001.lean#L1482) · [第 20 条 · 倍数罚款](条文补录101.lean#L601) · [第 21 条 · 施行日](条文补录001.lean#L1504) |
| [辽宁省地质环境保护条例](原文/辽宁省地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480) | 29 | [第 2 条 · 法律行政法规转致](条文补录1001.lean#L481) · [第 3 条 · 职责分工事项](条文补录801.lean#L371) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 5 条 · 义务](行为规范002.lean#L389) · [第 6 条 · 义务](行为规范002.lean#L393) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 义务](行为规范002.lean#L397) · [第 10 条 · 规定要求核对](条文补录1401.lean#L143) · [第 11 条 · 禁止](行为规范002.lean#L401) · [第 13 条 · 办理管理主体](条文补录2201.lean#L402) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 15 条 · 标准规范核对](条文补录1401.lean#L156) · [第 16 条 · 义务](行为规范002.lean#L405) · [第 17 条 · 分项义务](条文补录301.lean#L828) · [第 18 条 · 义务](行为规范002.lean#L409) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 20 条 · 并列原则分项复核](条文补录5901.lean#L206) · [第 22 条 · 条件义务](条文补录401.lean#L652) · [第 23 条 · 禁止](行为规范002.lean#L413) · [第 24 条 · 任一情形](条文补录001.lean#L1517) · [第 25 条 · 罚款区间](条文补录001.lean#L1532) · [第 26 条 · 罚款区间](数值规则.lean#L377) · [第 27 条 · 罚款区间](条文补录001.lean#L1545) · [第 28 条 · 列举行为行政处分核对](条文补录3401.lean#L82) |
| [辽宁省城市供热条例](原文/辽宁省城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375) | 49 | [第 2 条 · 地域和事项](条文补录301.lean#L850) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 5 条 · 鼓励事项](条文补录1501.lean#L432) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 7 条 · 义务](行为规范002.lean#L420) · [第 8 条 · 分句条件义务](条文补录601.lean#L638) · [第 9 条 · 义务](行为规范002.lean#L424) · [第 10 条 · 并列行为核对](条文补录2301.lean#L152) · [第 11 条 · 标准规范核对](条文补录1401.lean#L182) · [第 13 条 · 阶段义务](条文补录501.lean#L392) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 15 条 · 分项义务](条文补录301.lean#L866) · [第 16 条 · 期限余量](数值规则.lean#L390) · [第 17 条 · 义务](行为规范002.lean#L428) · [第 20 条 · 阶段义务](条文补录501.lean#L405) · [第 21 条 · 禁止行为](条文补录001.lean#L1558) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 23 条 · 条件义务](条文补录401.lean#L665) · [第 24 条 · 数量下限](条文补录101.lean#L615) · [第 25 条 · 条件义务](条文补录401.lean#L678) · [第 26 条 · 分项禁止](条文补录301.lean#L894) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 28 条 · 普遍禁止](条文补录701.lean#L170) · [第 30 条 · 义务](行为规范002.lean#L432) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 32 条 · 普遍禁止](条文补录701.lean#L183) · [第 35 条 · 层级履行核对](条文补录4701.lean#L43) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 37 条 · 分项义务](条文补录301.lean#L916) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 39 条 · 日数余量](条文补录001.lean#L1577) · [第 40 条 · 义务](行为规范002.lean#L436) · [第 41 条 · 列举情形之一](条文补录301.lean#L936) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 45 条 · 限期指令核对](条文补录2601.lean#L68) · [第 47 条 · 列举行为处分核对](条文补录3401.lean#L96) |
| [辽宁省城市更新条例](原文/辽宁省城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e) | 28 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 4 条 · 职责分工事项](条文补录801.lean#L386) · [第 5 条 · 并列五项任务](条文补录1101.lean#L429) · [第 6 条 · 义务](行为规范002.lean#L443) · [第 7 条 · 编制文件](条文补录1601.lean#L532) · [第 8 条 · 并列两项任务](条文补录1101.lean#L442) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 10 条 · 会同办理](条文补录1201.lean#L442) · [第 11 条 · 清单义务适用](条文补录2001.lean#L125) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 13 条 · 并列三项任务](条文补录1101.lean#L455) · [第 14 条 · 并列三项任务](条文补录1101.lean#L468) · [第 15 条 · 分句条件义务](条文补录601.lean#L677) · [第 16 条 · 层级履行核对](条文补录4701.lean#L58) · [第 18 条 · 会同办理](条文补录1201.lean#L455) · [第 19 条 · 推进职责核对](条文补录2801.lean#L312) · [第 20 条 · 义务](行为规范002.lean#L447) · [第 21 条 · 并列行为核对](条文补录2301.lean#L166) · [第 22 条 · 规划方案核对](条文补录1401.lean#L195) · [第 24 条 · 并列两项任务](条文补录1101.lean#L481) · [第 25 条 · 并列两项任务](条文补录1101.lean#L494) · [第 27 条 · 法律法规转致](条文补录1001.lean#L494) · [第 28 条 · 施行日](条文补录001.lean#L1590) |
| [辽宁省城镇燃气管理条例](原文/辽宁省城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f) | 59 | [第 3 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 5 条 · 义务](行为规范002.lean#L454) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L558) · [第 7 条 · 并列原则核对](条文补录1401.lean#L208) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 9 条 · 组织开展活动](条文补录1701.lean#L207) · [第 10 条 · 义务](行为规范002.lean#L458) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L390) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 13 条 · 义务](行为规范002.lean#L462) · [第 14 条 · 及时办理](条文补录1201.lean#L468) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 17 条 · 义务](行为规范002.lean#L466) · [第 18 条 · 义务](行为规范002.lean#L470) · [第 22 条 · 阶段义务](条文补录501.lean#L418) · [第 23 条 · 义务](行为规范002.lean#L474) · [第 24 条 · 提前量](条文补录101.lean#L628) · [第 25 条 · 义务](行为规范002.lean#L478) · [第 26 条 · 义务](行为规范002.lean#L482) · [第 27 条 · 义务](行为规范002.lean#L486) · [第 28 条 · 分项义务](条文补录301.lean#L959) · [第 30 条 · 义务](行为规范002.lean#L490) · [第 32 条 · 义务](行为规范002.lean#L494) · [第 33 条 · 并列义务](条文补录401.lean#L691) · [第 35 条 · 义务](行为规范002.lean#L498) · [第 36 条 · 分项禁止](条文补录301.lean#L985) · [第 38 条 · 并列义务](条文补录401.lean#L704) · [第 39 条 · 普遍禁止](条文补录701.lean#L209) · [第 40 条 · 期限余量](数值规则.lean#L404) · [第 41 条 · 义务](行为规范002.lean#L502) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 43 条 · 义务](行为规范002.lean#L506) · [第 44 条 · 阶段义务](条文补录501.lean#L431) · [第 45 条 · 分句条件义务](条文补录601.lean#L690) · [第 46 条 · 条件义务](条文补录401.lean#L717) · [第 47 条 · 规划方案核对](条文补录1401.lean#L221) · [第 48 条 · 义务](行为规范002.lean#L510) · [第 49 条 · 立即办理](条文补录1201.lean#L481) · [第 50 条 · 条件义务](条文补录401.lean#L730) · [第 51 条 · 分句条件义务](条文补录601.lean#L703) · [第 52 条 · 义务](行为规范002.lean#L514) · [第 53 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 54 条 · 条件义务](条文补录401.lean#L743) · [第 55 条 · 罚款区间](条文补录001.lean#L1603) · [第 56 条 · 罚款上限](条文补录101.lean#L640) · [第 57 条 · 法律法规转致](条文补录1001.lean#L507) |
| [辽宁省城镇绿化条例](原文/辽宁省城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1) | 48 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 6 条 · 主体许可行为](条文补录901.lean#L506) · [第 7 条 · 义务](行为规范002.lean#L521) · [第 8 条 · 义务](行为规范002.lean#L525) · [第 9 条 · 并列义务](条文补录401.lean#L756) · [第 10 条 · 会同办理](条文补录1201.lean#L494) · [第 11 条 · 分句条件义务](条文补录601.lean#L716) · [第 12 条 · 条件义务](条文补录401.lean#L769) · [第 13 条 · 比例下限](条文补录101.lean#L657) · [第 14 条 · 数量下限](条文补录101.lean#L670) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 17 条 · 阶段义务](条文补录501.lean#L444) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 19 条 · 期限余量](数值规则.lean#L418) · [第 20 条 · 规定要求核对](条文补录1401.lean#L234) · [第 21 条 · 义务](行为规范002.lean#L529) · [第 22 条 · 办理程度核对](条文补录2501.lean#L234) · [第 23 条 · 标准规范核对](条文补录1401.lean#L247) · [第 24 条 · 列举前两项分别核对](条文补录6101.lean#L113) · [第 25 条 · 义务](行为规范002.lean#L533) · [第 26 条 · 禁止](行为规范002.lean#L537) · [第 27 条 · 禁止](行为规范002.lean#L541) · [第 28 条 · 标准规范核对](条文补录1401.lean#L260) · [第 29 条 · 禁止](行为规范002.lean#L545) · [第 30 条 · 会同办理](条文补录1201.lean#L520) · [第 31 条 · 条件义务](条文补录401.lean#L782) · [第 33 条 · 并列行为核对](条文补录2301.lean#L180) · [第 34 条 · 义务](行为规范002.lean#L549) · [第 36 条 · 禁止行为](条文补录001.lean#L1622) · [第 37 条 · 加强工作](条文补录1701.lean#L220) · [第 38 条 · 义务](行为规范002.lean#L553) · [第 39 条 · 限期指令核对](条文补录2601.lean#L82) · [第 42 条 · 倍数罚款](条文补录101.lean#L690) · [第 43 条 · 分句条件义务](条文补录601.lean#L729) · [第 44 条 · 任一情形](条文补录001.lean#L1643) · [第 45 条 · 任一情形](条文补录001.lean#L1661) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L40) |
| [辽宁省基层群众性自治组织工作清单管理规定](原文/辽宁省基层群众性自治组织工作清单管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e) | 11 | [第 3 条 · 职责分工事项](条文补录801.lean#L416) · [第 4 条 · 义务](行为规范002.lean#L560) · [第 5 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 7 条 · 禁止行为](条文补录001.lean#L1678) · [第 8 条 · 禁止行为](条文补录001.lean#L1695) · [第 9 条 · 组织实施主体](条文补录2201.lean#L415) · [第 11 条 · 施行日](条文补录001.lean#L1713) |
| [辽宁省大伙房水库输水工程保护条例](原文/辽宁省大伙房水库输水工程保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3) | 35 | [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 义务](行为规范002.lean#L567) · [第 7 条 · 义务](行为规范002.lean#L571) · [第 9 条 · 义务](行为规范002.lean#L575) · [第 10 条 · 制定编制主体](条文补录2201.lean#L428) · [第 11 条 · 制定编制主体](条文补录2201.lean#L441) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 21 条 · 义务](行为规范002.lean#L579) · [第 22 条 · 义务](行为规范002.lean#L583) · [第 24 条 · 义务](行为规范002.lean#L587) · [第 25 条 · 办理管理主体](条文补录2201.lean#L454) · [第 28 条 · 义务](行为规范002.lean#L591) · [第 29 条 · 制定编制主体](条文补录2201.lean#L467) · [第 30 条 · 罚款区间](数值规则.lean#L432) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L546) |
| [辽宁省大伙房饮用水水源保护条例](原文/辽宁省大伙房饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba) | 31 | [第 4 条 · 职责分工事项](条文补录801.lean#L446) · [第 5 条 · 加强工作](条文补录1701.lean#L233) · [第 6 条 · 决定审批主体](条文补录2201.lean#L480) · [第 7 条 · 普遍禁止](条文补录701.lean#L222) · [第 13 条 · 加强工作](条文补录1701.lean#L246) · [第 16 条 · 制定编制主体](条文补录2201.lean#L493) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 18 条 · 义务](行为规范001.lean#L283) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 20 条 · 义务](行为规范001.lean#L287) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 23 条 · 编制文件](条文补录1601.lean#L584) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 25 条 · 分句条件义务](条文补录601.lean#L794) · [第 26 条 · 责令事项核对](条文补录2601.lean#L96) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L193) |
| [辽宁省大数据发展条例](原文/辽宁省大数据发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95) | 54 | [第 2 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 5 条 · 规定要求核对](条文补录1401.lean#L273) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 11 条 · 义务](行为规范002.lean#L598) · [第 12 条 · 义务](行为规范002.lean#L602) · [第 13 条 · 会同办理](条文补录1201.lean#L533) · [第 15 条 · 分项义务](条文补录301.lean#L1014) · [第 16 条 · 义务](行为规范002.lean#L606) · [第 17 条 · 义务](行为规范002.lean#L610) · [第 19 条 · 义务](行为规范002.lean#L614) · [第 20 条 · 义务](行为规范002.lean#L618) · [第 21 条 · 组织职责核对](条文补录2801.lean#L325) · [第 22 条 · 义务](行为规范002.lean#L622) · [第 23 条 · 义务](行为规范002.lean#L626) · [第 24 条 · 义务](行为规范002.lean#L630) · [第 25 条 · 义务](行为规范002.lean#L634) · [第 26 条 · 统筹职责核对](条文补录2801.lean#L338) · [第 27 条 · 义务](行为规范002.lean#L638) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 32 条 · 条件义务](条文补录401.lean#L795) · [第 33 条 · 条件许可行为](条文补录901.lean#L519) · [第 35 条 · 清单禁止适用](条文补录2001.lean#L139) · [第 36 条 · 并列三项任务](条文补录1101.lean#L507) · [第 37 条 · 义务](行为规范002.lean#L642) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 41 条 · 并列两项任务](条文补录1101.lean#L520) · [第 42 条 · 并列两项任务](条文补录1101.lean#L533) · [第 43 条 · 统筹职责核对](条文补录2801.lean#L351) · [第 44 条 · 加强工作](条文补录1701.lean#L259) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 46 条 · 义务](行为规范002.lean#L646) · [第 47 条 · 办理依据核对](条文补录3801.lean#L152) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 50 条 · 罚款区间](条文补录001.lean#L1726) · [第 51 条 · 罚款区间](数值规则.lean#L453) · [第 54 条 · 施行日](条文补录001.lean#L1739) |
| [辽宁省大气污染防治条例](原文/辽宁省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65) | 67 | [第 2 条 · 地域和事项](条文补录301.lean#L1033) · [第 6 条 · 制定编制主体](条文补录2201.lean#L506) · [第 7 条 · 并列三项任务](条文补录1101.lean#L546) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L298) · [第 9 条 · 义务](行为规范002.lean#L653) · [第 10 条 · 阶段义务](条文补录501.lean#L457) · [第 11 条 · 周期办理](条文补录1201.lean#L546) · [第 12 条 · 义务](行为规范002.lean#L657) · [第 13 条 · 条件禁止](条文补录401.lean#L808) · [第 14 条 · 标准规范核对](条文补录1401.lean#L286) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 18 条 · 可选办理方式](条文补录3101.lean#L488) · [第 20 条 · 义务](行为规范002.lean#L661) · [第 21 条 · 条件许可行为](条文补录901.lean#L532) · [第 22 条 · 层级履行核对](条文补录4701.lean#L73) · [第 23 条 · 义务](行为规范002.lean#L665) · [第 24 条 · 义务](行为规范002.lean#L669) · [第 25 条 · 义务](行为规范002.lean#L673) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L324) · [第 29 条 · 制定文件](条文补录1601.lean#L636) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L559) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 37 条 · 清单义务适用](条文补录2001.lean#L153) · [第 38 条 · 主体许可行为](条文补录901.lean#L545) · [第 39 条 · 标准规范核对](条文补录1401.lean#L299) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 41 条 · 并列行为核对](条文补录2301.lean#L194) · [第 43 条 · 清单义务适用](条文补录2001.lean#L167) · [第 44 条 · 分句条件义务](条文补录601.lean#L807) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 46 条 · 清单义务适用](条文补录2001.lean#L181) · [第 47 条 · 清单义务适用](条文补录2001.lean#L195) · [第 48 条 · 制定文件](条文补录1601.lean#L662) · [第 50 条 · 加强工作](条文补录1701.lean#L272) · [第 51 条 · 并列行为核对](条文补录2301.lean#L208) · [第 52 条 · 周期办理](条文补录1201.lean#L572) · [第 53 条 · 条件义务](条文补录401.lean#L821) · [第 54 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 55 条 · 并列义务](条文补录401.lean#L834) · [第 56 条 · 并列义务](条文补录401.lean#L847) · [第 58 条 · 限期指令核对](条文补录2601.lean#L110) · [第 59 条 · 限期指令核对](条文补录2601.lean#L124) · [第 60 条 · 限期指令核对](条文补录2601.lean#L138) · [第 61 条 · 限期指令核对](条文补录2601.lean#L152) · [第 62 条 · 限期指令核对](条文补录2601.lean#L166) · [第 64 条 · 任一情形](条文补录001.lean#L1752) · [第 65 条 · 法律法规转致](条文补录1001.lean#L572) · [第 66 条 · 义务](行为规范002.lean#L677) |
| [辽宁省失业保险条例](原文/辽宁省失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311) | 30 | [第 8 条 · 义务](行为规范002.lean#L684) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 13 条 · 制定编制主体](条文补录2201.lean#L519) · [第 15 条 · 任一情形](条文补录001.lean#L1774) · [第 16 条 · 期限余量](数值规则.lean#L466) · [第 17 条 · 数量上限](条文补录101.lean#L704) · [第 21 条 · 制定编制主体](条文补录2201.lean#L532) · [第 23 条 · 数量上限](条文补录101.lean#L716) · [第 26 条 · 办理管理主体](条文补录2201.lean#L545) |
| [辽宁省奖励和保护见义勇为人员条例](原文/辽宁省奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f) | 38 | [第 4 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 5 条 · 及时办理](条文补录1201.lean#L585) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L502) · [第 7 条 · 任一情形](条文补录001.lean#L1794) · [第 8 条 · 数量上限](条文补录101.lean#L727) · [第 9 条 · 期限余量](数值规则.lean#L481) · [第 10 条 · 工作日数余量](条文补录001.lean#L1812) · [第 11 条 · 工作日数余量](条文补录001.lean#L1827) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L222) · [第 15 条 · 条件义务](条文补录401.lean#L860) · [第 17 条 · 及时办理](条文补录1201.lean#L598) · [第 19 条 · 分句条件义务](条文补录601.lean#L820) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 21 条 · 行动优先性核对](条文补录2501.lean#L247) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 24 条 · 行动优先性核对](条文补录2501.lean#L260) · [第 25 条 · 分句条件义务](条文补录601.lean#L833) · [第 26 条 · 条件义务](条文补录401.lean#L873) · [第 27 条 · 条件义务](条文补录401.lean#L886) · [第 30 条 · 并列行为核对](条文补录2301.lean#L222) · [第 31 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L624) |
| [辽宁省娱乐饮食服务场所治安管理条例](原文/辽宁省娱乐饮食服务场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3) | 19 | [第 4 条 · 日数余量](条文补录001.lean#L1841) · [第 7 条 · 分句条件禁止](条文补录601.lean#L846) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 9 条 · 两项禁止](条文补录601.lean#L859) · [第 13 条 · 罚款区间](数值规则.lean#L496) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L637) |
| [辽宁省学前教育条例](原文/辽宁省学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L1049) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L688) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 5 条 · 并列原则分项复核](条文补录5901.lean#L251) · [第 7 条 · 分句条件义务](条文补录601.lean#L872) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 分句条件义务](条文补录601.lean#L898) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L364) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L470) · [第 14 条 · 条件义务](条文补录401.lean#L899) · [第 19 条 · 社会公开](条文补录1201.lean#L611) · [第 21 条 · 并列义务](条文补录401.lean#L912) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 25 条 · 禁止行为](条文补录001.lean#L1855) · [第 26 条 · 禁止行为](条文补录001.lean#L1874) · [第 27 条 · 数量下限](条文补录101.lean#L740) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 30 条 · 鼓励事项](条文补录1501.lean#L446) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 35 条 · 主体许可行为](条文补录901.lean#L558) · [第 37 条 · 并列五项任务](条文补录1101.lean#L559) · [第 38 条 · 健全或完善事项](条文补录1601.lean#L714) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 40 条 · 义务](行为规范002.lean#L691) · [第 41 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 47 条 · 列举行为行政处分核对](条文补录3401.lean#L110) · [第 50 条 · 施行日](条文补录001.lean#L1893) |
| [辽宁省学校安全条例](原文/辽宁省学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee) | 45 | [第 3 条 · 地域和事项](条文补录301.lean#L1066) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 9 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 10 条 · 规定要求核对](条文补录1401.lean#L312) · [第 11 条 · 周期办理](条文补录1201.lean#L624) · [第 12 条 · 义务](行为规范002.lean#L698) · [第 13 条 · 义务](行为规范002.lean#L702) · [第 14 条 · 义务](行为规范002.lean#L706) · [第 15 条 · 及时办理](条文补录1201.lean#L637) · [第 16 条 · 义务](行为规范002.lean#L710) · [第 17 条 · 义务](行为规范002.lean#L714) · [第 18 条 · 标准规范核对](条文补录1401.lean#L325) · [第 21 条 · 禁止](行为规范002.lean#L718) · [第 22 条 · 义务](行为规范002.lean#L722) · [第 23 条 · 义务](行为规范002.lean#L726) · [第 25 条 · 义务](行为规范002.lean#L730) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 28 条 · 义务](行为规范002.lean#L734) · [第 30 条 · 数量下限](条文补录101.lean#L753) · [第 32 条 · 义务](行为规范002.lean#L738) · [第 33 条 · 立即办理](条文补录1201.lean#L650) · [第 34 条 · 分句条件义务](条文补录601.lean#L911) · [第 35 条 · 分句条件义务](条文补录601.lean#L924) · [第 36 条 · 期限余量](数值规则.lean#L512) · [第 38 条 · 责令事项核对](条文补录2601.lean#L180) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 43 条 · 履职行为行政处分核对](条文补录3401.lean#L124) |
| [辽宁省安全生产条例](原文/辽宁省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938) | 64 | [第 2 条 · 地域及另有规定](条文补录301.lean#L1082) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 9 条 · 义务](行为规范002.lean#L745) · [第 10 条 · 并列行为核对](条文补录2301.lean#L236) · [第 11 条 · 并列两项任务](条文补录1101.lean#L572) · [第 13 条 · 分句条件禁止](条文补录601.lean#L937) · [第 14 条 · 义务](行为规范002.lean#L749) · [第 15 条 · 义务与禁止](条文补录601.lean#L950) · [第 16 条 · 分句条件义务](条文补录601.lean#L963) · [第 18 条 · 分项义务](条文补录301.lean#L1100) · [第 19 条 · 义务](行为规范002.lean#L753) · [第 20 条 · 义务](行为规范002.lean#L757) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L663) · [第 25 条 · 并列三项任务](条文补录1101.lean#L585) · [第 26 条 · 及时办理](条文补录1201.lean#L676) · [第 30 条 · 义务](行为规范002.lean#L761) · [第 31 条 · 分句条件义务](条文补录601.lean#L976) · [第 32 条 · 清单义务适用](条文补录2001.lean#L209) · [第 34 条 · 义务](行为规范002.lean#L765) · [第 35 条 · 分项义务](条文补录301.lean#L1125) · [第 37 条 · 义务](行为规范002.lean#L769) · [第 39 条 · 分项义务](条文补录301.lean#L1148) · [第 40 条 · 分项义务](条文补录301.lean#L1170) · [第 41 条 · 义务](行为规范002.lean#L773) · [第 44 条 · 禁止](行为规范002.lean#L777) · [第 46 条 · 并列两项任务](条文补录1101.lean#L598) · [第 47 条 · 建立与健全事项](条文补录1601.lean#L727) · [第 49 条 · 及时办理](条文补录1201.lean#L689) · [第 51 条 · 组织职责核对](条文补录2801.lean#L377) · [第 52 条 · 义务](行为规范002.lean#L781) · [第 53 条 · 义务](行为规范002.lean#L785) · [第 55 条 · 阶段义务](条文补录501.lean#L483) · [第 56 条 · 并列行动分别核对](条文补录6001.lean#L175) · [第 57 条 · 主体许可行为](条文补录901.lean#L571) · [第 58 条 · 分句条件义务](条文补录601.lean#L989) · [第 59 条 · 并列义务](条文补录401.lean#L925) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 61 条 · 罚款区间](数值规则.lean#L525) · [第 62 条 · 罚款区间](条文补录001.lean#L1906) · [第 63 条 · 另有规定转致核对](条文补录3301.lean#L54) |
| [辽宁省宗教事务条例](原文/辽宁省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L1192) · [第 3 条 · 两项禁止](条文补录601.lean#L1015) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 8 条 · 义务](行为规范002.lean#L792) · [第 9 条 · 义务](行为规范002.lean#L796) · [第 10 条 · 义务](行为规范002.lean#L800) · [第 11 条 · 义务](行为规范002.lean#L804) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 13 条 · 数量上限](条文补录101.lean#L764) · [第 14 条 · 数量上限](条文补录101.lean#L775) · [第 15 条 · 期限余量](数值规则.lean#L540) · [第 16 条 · 条件义务](条文补录401.lean#L938) · [第 17 条 · 列举情形之一](条文补录301.lean#L1208) · [第 18 条 · 规定要求核对](条文补录1401.lean#L338) · [第 19 条 · 条件义务](条文补录401.lean#L951) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 22 条 · 制定文件](条文补录1601.lean#L740) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L753) · [第 24 条 · 条件许可行为](条文补录901.lean#L584) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 26 条 · 登记备案要求](条文补录2401.lean#L167) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L205) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 30 条 · 加强工作](条文补录1701.lean#L285) · [第 33 条 · 主体许可行为](条文补录901.lean#L597) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 35 条 · 条件义务](条文补录401.lean#L964) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 38 条 · 施行日](条文补录001.lean#L1921) |
| [辽宁省实施《中华人民共和国人民防空法》办法](原文/辽宁省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141) | 26 | [第 2 条 · 义务](行为规范002.lean#L811) · [第 4 条 · 条件义务](条文补录401.lean#L977) · [第 7 条 · 义务](行为规范002.lean#L815) · [第 10 条 · 阶段义务](条文补录501.lean#L496) · [第 16 条 · 义务](行为规范002.lean#L819) · [第 21 条 · 罚款区间](数值规则.lean#L555) · [第 22 条 · 罚款区间](条文补录001.lean#L1934) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L702) |
| [辽宁省实施《中华人民共和国体育法》若干规定](原文/辽宁省实施《中华人民共和国体育法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L1229) · [第 4 条 · 义务](行为规范001.lean#L294) · [第 5 条 · 并列义务](条文补录401.lean#L990) · [第 6 条 · 义务](行为规范001.lean#L298) · [第 7 条 · 原则适用核对](条文补录3801.lean#L166) · [第 8 条 · 政策表述与资格](条文补录1901.lean#L531) · [第 9 条 · 周期办理](条文补录1201.lean#L702) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 14 条 · 各级职责](条文补录701.lean#L248) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 16 条 · 职责分工事项](条文补录801.lean#L476) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 21 条 · 阶段义务](条文补录501.lean#L509) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 23 条 · 义务](行为规范001.lean#L302) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L766) |
| [辽宁省实施《中华人民共和国促进科技成果转化法》规定](原文/辽宁省实施《中华人民共和国促进科技成果转化法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f) | 26 | [第 3 条 · 任一情形](条文补录001.lean#L1951) · [第 4 条 · 各级职责](条文补录701.lean#L261) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 6 条 · 义务](行为规范002.lean#L826) · [第 7 条 · 义务](行为规范002.lean#L830) · [第 10 条 · 义务](行为规范002.lean#L834) · [第 11 条 · 支持事项](条文补录1501.lean#L460) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 14 条 · 制定编制主体](条文补录2201.lean#L558) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L297) · [第 16 条 · 条件许可行为](条文补录901.lean#L610) · [第 22 条 · 可选办理方式](条文补录3101.lean#L516) · [第 23 条 · 可选申请及提议](条文补录3101.lean#L530) · [第 25 条 · 制定编制主体](条文补录2201.lean#L571) |
| [辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f) | 35 | [第 4 条 · 义务](行为规范002.lean#L841) · [第 5 条 · 义务](行为规范002.lean#L845) · [第 7 条 · 义务](行为规范002.lean#L849) · [第 8 条 · 行使条件与完整事项](条文补录2101.lean#L298) · [第 9 条 · 条件许可行为](条文补录901.lean#L623) · [第 10 条 · 议程及表决前阶段核对](条文补录5101.lean#L96) · [第 11 条 · 条件义务](条文补录401.lean#L1003) · [第 12 条 · 行使条件与完整事项](条文补录2101.lean#L311) · [第 13 条 · 主体权利行使](条文补录901.lean#L636) · [第 14 条 · 条件许可行为](条文补录901.lean#L649) · [第 15 条 · 条件义务](条文补录401.lean#L1016) · [第 16 条 · 数量下限](条文补录101.lean#L788) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 19 条 · 及时办理](条文补录1201.lean#L715) · [第 20 条 · 期限余量](数值规则.lean#L568) · [第 21 条 · 主体许可行为](条文补录901.lean#L662) · [第 22 条 · 数量下限](条文补录101.lean#L802) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L779) · [第 25 条 · 立即办理](条文补录1201.lean#L728) · [第 27 条 · 参加职责核对](条文补录2801.lean#L390) · [第 31 条 · 行使条件与完整事项](条文补录2101.lean#L324) · [第 32 条 · 条件义务](条文补录401.lean#L1029) |
| [辽宁省实施《中华人民共和国农业技术推广法》办法](原文/辽宁省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600) | 33 | [第 3 条 · 义务](行为规范001.lean#L309) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L474) · [第 14 条 · 清单义务适用](条文补录2001.lean#L223) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 25 条 · 清单权利适用](条文补录2001.lean#L237) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 29 条 · 列举事迹择一核对](条文补录4201.lean#L235) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 32 条 · 办理管理主体](条文补录2201.lean#L584) |
| [辽宁省实施《中华人民共和国农村土地承包法》办法](原文/辽宁省实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3) | 25 | [第 2 条 · 直接负责事项](条文补录801.lean#L506) · [第 4 条 · 数量上限](条文补录101.lean#L815) · [第 7 条 · 日数余量](条文补录001.lean#L1967) · [第 10 条 · 分项义务](条文补录301.lean#L1245) · [第 11 条 · 数量下限](条文补录101.lean#L831) · [第 12 条 · 期限余量](数值规则.lean#L581) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L292) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L415) · [第 18 条 · 条件权利行使](条文补录901.lean#L675) · [第 19 条 · 附件内容核对](条文补录3001.lean#L142) · [第 20 条 · 条件禁止](条文补录401.lean#L1042) · [第 21 条 · 日数余量](条文补录001.lean#L1985) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L263) |
| [辽宁省实施《中华人民共和国农民专业合作社法》办法](原文/辽宁省实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce) | 36 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 7 条 · 普遍禁止](条文补录701.lean#L274) · [第 9 条 · 比例下限](条文补录101.lean#L843) · [第 11 条 · 逐年办理](条文补录1201.lean#L741) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 13 条 · 鼓励事项](条文补录1501.lean#L488) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 17 条 · 鼓励事项](条文补录1501.lean#L502) · [第 19 条 · 主体许可行为](条文补录901.lean#L688) · [第 20 条 · 义务](行为规范002.lean#L856) · [第 22 条 · 分句条件义务](条文补录601.lean#L1028) · [第 23 条 · 义务](行为规范002.lean#L860) · [第 24 条 · 义务](行为规范002.lean#L864) · [第 25 条 · 义务](行为规范002.lean#L868) · [第 28 条 · 并列义务](条文补录401.lean#L1055) · [第 30 条 · 明示途径核对](条文补录2701.lean#L168) · [第 31 条 · 行动优先性核对](条文补录2501.lean#L273) · [第 34 条 · 任一情形](条文补录001.lean#L1998) |
| [辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44) | 73 | [第 3 条 · 报告报送要求](条文补录2401.lean#L180) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 7 条 · 义务](行为规范002.lean#L875) · [第 8 条 · 义务](行为规范002.lean#L879) · [第 9 条 · 义务](行为规范002.lean#L883) · [第 10 条 · 条件义务](条文补录401.lean#L1068) · [第 11 条 · 公告发布主体](条文补录2201.lean#L597) · [第 12 条 · 分句条件义务](条文补录601.lean#L1041) · [第 13 条 · 阶段义务](条文补录501.lean#L522) · [第 14 条 · 事前履责分支核对](条文补录3701.lean#L306) · [第 15 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L1081) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L544) · [第 18 条 · 期限余量](数值规则.lean#L594) · [第 19 条 · 分句条件义务](条文补录601.lean#L1054) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L558) · [第 23 条 · 义务](行为规范002.lean#L887) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 25 条 · 条件义务](条文补录401.lean#L1094) · [第 26 条 · 义务](行为规范002.lean#L891) · [第 27 条 · 义务](行为规范002.lean#L895) · [第 28 条 · 义务](行为规范002.lean#L899) · [第 29 条 · 义务](行为规范002.lean#L903) · [第 30 条 · 义务](行为规范002.lean#L907) · [第 31 条 · 义务](行为规范002.lean#L911) · [第 32 条 · 义务](行为规范002.lean#L915) · [第 33 条 · 阶段义务](条文补录501.lean#L535) · [第 34 条 · 义务](行为规范002.lean#L919) · [第 36 条 · 明确事项核对](条文补录3001.lean#L155) · [第 37 条 · 事前授权分支核对](条文补录3701.lean#L320) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 40 条 · 如实提供](条文补录1201.lean#L754) · [第 41 条 · 及时办理](条文补录1201.lean#L767) · [第 45 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 48 条 · 义务](行为规范002.lean#L923) · [第 49 条 · 分句条件义务](条文补录601.lean#L1067) · [第 50 条 · 制定文件](条文补录1601.lean#L792) · [第 53 条 · 及时办理](条文补录1201.lean#L780) · [第 54 条 · 书面可选程序核对](条文补录5801.lean#L24) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L168) · [第 56 条 · 行使条件与完整事项](条文补录2101.lean#L389) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [第 61 条 · 义务](行为规范002.lean#L927) · [第 62 条 · 条件义务](条文补录401.lean#L1107) · [第 63 条 · 义务](行为规范002.lean#L931) · [第 64 条 · 条件许可行为](条文补录901.lean#L701) · [第 65 条 · 决定审批主体](条文补录2201.lean#L610) · [第 68 条 · 过半数](条文补录101.lean#L857) · [第 72 条 · 主体许可行为](条文补录901.lean#L714) · [第 73 条 · 施行日](条文补录001.lean#L2017) |
| [辽宁省实施《中华人民共和国国家通用语言文字法》规定](原文/辽宁省实施《中华人民共和国国家通用语言文字法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136) | 15 | [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 4 条 · 义务](行为规范001.lean#L316) · [第 5 条 · 义务](行为规范001.lean#L320) · [第 6 条 · 同案履行及禁止核对](条文补录6001.lean#L220) · [第 8 条 · 阶段义务](条文补录501.lean#L548) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L235) · [第 11 条 · 办理管理主体](条文补录2201.lean#L623) · [第 12 条 · 并列行为核对](条文补录2301.lean#L250) · [第 14 条 · 依法履行事项核对](条文补录5501.lean#L54) |
| [辽宁省实施《中华人民共和国土地管理法》办法](原文/辽宁省实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058) | 29 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 3 条 · 职责分工事项](条文补录801.lean#L521) · [第 5 条 · 会同办理](条文补录1201.lean#L793) · [第 8 条 · 层级职责核对](条文补录4701.lean#L103) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 12 条 · 条件义务](条文补录401.lean#L1120) · [第 13 条 · 并列三项任务](条文补录1101.lean#L611) · [第 14 条 · 文书及材料核对](条文补录3001.lean#L181) · [第 16 条 · 期限余量](数值规则.lean#L608) · [第 18 条 · 并列两项任务](条文补录1101.lean#L624) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 24 条 · 分句条件义务](条文补录601.lean#L1080) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 27 条 · 加强工作](条文补录1701.lean#L298) · [第 28 条 · 义务](行为规范002.lean#L938) |
| [辽宁省实施《中华人民共和国城乡规划法》办法](原文/辽宁省实施《中华人民共和国城乡规划法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b) | 55 | [第 3 条 · 规划方案核对](条文补录1401.lean#L351) · [第 4 条 · 职责分工事项](条文补录801.lean#L536) · [第 6 条 · 组织实施主体](条文补录2201.lean#L636) · [第 7 条 · 阶段义务](条文补录501.lean#L561) · [第 9 条 · 日数余量](条文补录001.lean#L2030) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 14 条 · 并列义务](条文补录401.lean#L1133) · [第 15 条 · 主体许可行为](条文补录901.lean#L727) · [第 16 条 · 日数余量](条文补录001.lean#L2045) · [第 17 条 · 分项义务](条文补录301.lean#L1264) · [第 18 条 · 列举情形之一](条文补录301.lean#L1286) · [第 19 条 · 任一情形](条文补录001.lean#L2060) · [第 20 条 · 条件义务](条文补录401.lean#L1146) · [第 21 条 · 阶段义务](条文补录501.lean#L574) · [第 23 条 · 分句条件义务](条文补录601.lean#L1093) · [第 25 条 · 条件义务](条文补录401.lean#L1159) · [第 27 条 · 日数余量](条文补录001.lean#L2076) · [第 28 条 · 办理管理主体](条文补录2201.lean#L649) · [第 29 条 · 期限余量](数值规则.lean#L623) · [第 31 条 · 日数余量](条文补录001.lean#L2089) · [第 32 条 · 日数余量](条文补录001.lean#L2104) · [第 33 条 · 日数余量](条文补录001.lean#L2119) · [第 34 条 · 任一情形](条文补录001.lean#L2135) · [第 35 条 · 日数余量](条文补录001.lean#L2156) · [第 36 条 · 任一情形](条文补录001.lean#L2170) · [第 37 条 · 日数余量](条文补录001.lean#L2188) · [第 38 条 · 数量上限](条文补录101.lean#L872) · [第 39 条 · 日数余量](条文补录001.lean#L2203) · [第 41 条 · 逐年办理](条文补录1201.lean#L806) · [第 43 条 · 加强工作](条文补录1701.lean#L311) · [第 44 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 45 条 · 义务](行为规范002.lean#L945) · [第 46 条 · 制定编制主体](条文补录2201.lean#L662) · [第 47 条 · 条件义务](条文补录401.lean#L1172) · [第 51 条 · 日数余量](条文补录001.lean#L2219) |
| [辽宁省实施《中华人民共和国妇女权益保障法》规定](原文/辽宁省实施《中华人民共和国妇女权益保障法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1) | 24 | [第 2 条 · 义务](行为规范001.lean#L327) · [第 3 条 · 办理程度核对](条文补录2501.lean#L299) · [第 4 条 · 并列行为核对](条文补录2301.lean#L264) · [第 7 条 · 加强工作](条文补录1701.lean#L324) · [第 9 条 · 并列两项任务](条文补录1101.lean#L637) · [第 10 条 · 阶段禁止](条文补录501.lean#L587) · [第 11 条 · 义务](行为规范001.lean#L331) · [第 12 条 · 义务](行为规范001.lean#L335) · [第 13 条 · 义务](行为规范001.lean#L339) · [第 15 条 · 义务](行为规范001.lean#L343) · [第 17 条 · 条件禁令分支核对](条文补录3701.lean#L348) · [第 19 条 · 分句条件义务](条文补录601.lean#L1106) · [第 21 条 · 阶段义务](条文补录501.lean#L600) · [第 22 条 · 条件权利行使](条文补录901.lean#L753) |
| [辽宁省实施《中华人民共和国工会法》规定](原文/辽宁省实施《中华人民共和国工会法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f) | 42 | [第 3 条 · 办理程度核对](条文补录2501.lean#L312) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L586) · [第 8 条 · 支持职责核对](条文补录2801.lean#L416) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 12 条 · 条件许可行为](条文补录901.lean#L766) · [第 13 条 · 期限余量](数值规则.lean#L637) · [第 14 条 · 数量上限](条文补录101.lean#L885) · [第 15 条 · 义务](行为规范002.lean#L952) · [第 16 条 · 组织职责核对](条文补录2801.lean#L429) · [第 17 条 · 阶段义务](条文补录501.lean#L613) · [第 18 条 · 如实提供](条文补录1201.lean#L819) · [第 19 条 · 阶段义务](条文补录501.lean#L626) · [第 22 条 · 会同职责核对](条文补录2801.lean#L442) · [第 23 条 · 支持职责核对](条文补录2801.lean#L455) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L362) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 30 条 · 并列行为核对](条文补录2301.lean#L278) · [第 31 条 · 条件权利行使](条文补录901.lean#L779) · [第 34 条 · 义务](行为规范002.lean#L956) · [第 36 条 · 日数余量](条文补录001.lean#L2232) · [第 38 条 · 义务](行为规范002.lean#L960) · [第 40 条 · 条件许可行为](条文补录901.lean#L792) |
| [辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352) | 28 | [第 5 条 · 日数余量](条文补录001.lean#L2245) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L376) · [第 11 条 · 条件许可行为](条文补录901.lean#L805) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 13 条 · 义务](行为规范002.lean#L967) · [第 14 条 · 分句条件义务](条文补录601.lean#L1119) · [第 16 条 · 条件权利行使](条文补录901.lean#L818) · [第 17 条 · 条件义务](条文补录401.lean#L1185) · [第 22 条 · 条件禁止](条文补录401.lean#L1198) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 25 条 · 办理管理主体](条文补录2201.lean#L688) · [第 26 条 · 期限余量](数值规则.lean#L650) |
| [辽宁省实施《中华人民共和国未成年人保护法》规定](原文/辽宁省实施《中华人民共和国未成年人保护法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58) | 35 | [第 2 条 · 村居委员会职责](条文补录701.lean#L287) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 4 条 · 分句条件义务](条文补录601.lean#L1132) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 9 条 · 义务](行为规范002.lean#L974) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 11 条 · 规定要求核对](条文补录1401.lean#L364) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L265) · [第 13 条 · 加强工作](条文补录1701.lean#L337) · [第 15 条 · 并列行为核对](条文补录2301.lean#L292) · [第 17 条 · 条件义务](条文补录401.lean#L1211) · [第 18 条 · 办理程度核对](条文补录2501.lean#L338) · [第 20 条 · 明示途径核对](条文补录2701.lean#L194) · [第 22 条 · 义务](行为规范002.lean#L978) · [第 24 条 · 立即办理](条文补录1201.lean#L832) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 28 条 · 条件权利行使](条文补录901.lean#L831) · [第 29 条 · 分句条件义务](条文补录601.lean#L1145) · [第 32 条 · 期限余量](数值规则.lean#L663) |
| [辽宁省实施《中华人民共和国村民委员会组织法》办法](原文/辽宁省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47) | 22 | [第 5 条 · 分项义务](条文补录301.lean#L1307) · [第 6 条 · 及时办理](条文补录1201.lean#L845) · [第 8 条 · 主体许可行为](条文补录901.lean#L844) · [第 10 条 · 比例下限](条文补录101.lean#L896) · [第 11 条 · 清单职权适用](条文补录2001.lean#L251) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L600) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 15 条 · 过半数](条文补录101.lean#L911) · [第 16 条 · 数量下限](条文补录101.lean#L925) · [第 17 条 · 义务](行为规范001.lean#L350) · [第 18 条 · 并列义务](条文补录401.lean#L1224) · [第 19 条 · 并列两项任务](条文补录1101.lean#L650) · [第 20 条 · 条件义务](条文补录401.lean#L1237) · [第 21 条 · 组织实施主体](条文补录2201.lean#L727) |
| [辽宁省实施《中华人民共和国民族区域自治法》办法](原文/辽宁省实施《中华人民共和国民族区域自治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce) | 34 | [第 2 条 · 并列两项任务](条文补录1101.lean#L663) · [第 3 条 · 期限余量](数值规则.lean#L676) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L844) · [第 5 条 · 当时履责分支核对](条文补录3701.lean#L390) · [第 6 条 · 并列义务](条文补录401.lean#L1276) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 9 条 · 义务](行为规范002.lean#L985) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1158) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 15 条 · 并列两项任务](条文补录1101.lean#L676) · [第 17 条 · 层级履行核对](条文补录4701.lean#L118) · [第 18 条 · 并列四项任务](条文补录1101.lean#L689) · [第 19 条 · 并列依据核对](条文补录2301.lean#L306) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1171) · [第 21 条 · 制定文件](条文补录1601.lean#L857) · [第 22 条 · 行动优先性核对](条文补录2501.lean#L364) · [第 24 条 · 并列两项任务](条文补录1101.lean#L702) · [第 25 条 · 阶段义务](条文补录501.lean#L639) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L481) · [第 27 条 · 并列三项任务](条文补录1101.lean#L715) · [第 29 条 · 加强工作](条文补录1701.lean#L363) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 31 条 · 并列三项任务](条文补录1101.lean#L728) · [第 32 条 · 明示途径核对](条文补录2701.lean#L233) · [第 33 条 · 并列行为核对](条文补录2301.lean#L320) |
| [辽宁省实施《中华人民共和国气象法》办法](原文/辽宁省实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa) | 23 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 4 条 · 可选组织及规划](条文补录3101.lean#L614) · [第 5 条 · 义务](行为规范002.lean#L992) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 7 条 · 县级以上职责](条文补录701.lean#L313) · [第 8 条 · 条件义务](条文补录401.lean#L1289) · [第 9 条 · 条件禁止](条文补录401.lean#L1302) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 12 条 · 并列行为核对](条文补录2301.lean#L334) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 14 条 · 义务](行为规范002.lean#L996) · [第 15 条 · 组织实施主体](条文补录2201.lean#L740) · [第 16 条 · 义务](行为规范002.lean#L1000) · [第 20 条 · 罚款上限](条文补录101.lean#L938) · [第 21 条 · 任一情形](条文补录001.lean#L2263) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L277) |
| [辽宁省实施《中华人民共和国水法》办法](原文/辽宁省实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87) | 41 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 各级职责](条文补录701.lean#L326) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 5 条 · 义务](行为规范002.lean#L1007) · [第 6 条 · 义务](行为规范002.lean#L1011) · [第 9 条 · 规划方案核对](条文补录1401.lean#L390) · [第 10 条 · 阶段义务](条文补录501.lean#L652) · [第 11 条 · 条件禁止](条文补录401.lean#L1315) · [第 13 条 · 义务](行为规范002.lean#L1015) · [第 14 条 · 明示途径核对](条文补录2701.lean#L246) · [第 15 条 · 主体权利行使](条文补录901.lean#L857) · [第 16 条 · 明示途径核对](条文补录2701.lean#L259) · [第 17 条 · 办理管理主体](条文补录2201.lean#L753) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 19 条 · 禁止行为](条文补录001.lean#L2278) · [第 20 条 · 会同分工核对](条文补录4401.lean#L28) · [第 21 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 23 条 · 条件义务](条文补录401.lean#L1328) · [第 25 条 · 编制文件](条文补录1601.lean#L870) · [第 26 条 · 义务](行为规范002.lean#L1019) · [第 27 条 · 及时办理](条文补录1201.lean#L871) · [第 29 条 · 制定编制主体](条文补录2201.lean#L766) · [第 31 条 · 列举事迹择一核对](条文补录4201.lean#L291) · [第 33 条 · 罚款区间](数值规则.lean#L689) · [第 34 条 · 条件许可行为](条文补录901.lean#L870) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 39 条 · 履职行为行政处分核对](条文补录3401.lean#L138) |
| [辽宁省实施《中华人民共和国献血法》办法](原文/辽宁省实施《中华人民共和国献血法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4) | 22 | [第 3 条 · 鼓励事项](条文补录1501.lean#L544) · [第 5 条 · 义务](行为规范002.lean#L1026) · [第 9 条 · 可选办理方式](条文补录3101.lean#L628) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 11 条 · 清单权利适用](条文补录2001.lean#L265) · [第 13 条 · 阶段义务](条文补录501.lean#L665) · [第 15 条 · 任一情形](条文补录001.lean#L2301) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L767) |
| [辽宁省实施《中华人民共和国矿山安全法》办法](原文/辽宁省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3) | 59 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 3 条 · 加强工作](条文补录1701.lean#L376) · [第 6 条 · 义务](行为规范002.lean#L1033) · [第 9 条 · 标准规范核对](条文补录1401.lean#L403) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 13 条 · 并列义务](条文补录401.lean#L1341) · [第 14 条 · 条件禁止](条文补录401.lean#L1354) · [第 16 条 · 编制文件](条文补录1601.lean#L883) · [第 18 条 · 清单义务适用](条文补录2001.lean#L279) · [第 21 条 · 义务](行为规范002.lean#L1037) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 23 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 25 条 · 义务](行为规范002.lean#L1041) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L305) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 29 条 · 列举前两项分别核对](条文补录6101.lean#L266) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L896) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 35 条 · 义务](行为规范002.lean#L1045) · [第 37 条 · 义务](行为规范002.lean#L1049) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 39 条 · 义务](行为规范002.lean#L1053) · [第 41 条 · 数量下限](条文补录101.lean#L954) · [第 42 条 · 义务](行为规范002.lean#L1057) · [第 44 条 · 义务](行为规范002.lean#L1061) · [第 45 条 · 义务](行为规范002.lean#L1065) · [第 46 条 · 义务](行为规范002.lean#L1069) · [第 48 条 · 义务](行为规范002.lean#L1073) · [第 50 条 · 条件权利行使](条文补录901.lean#L883) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L319) · [第 54 条 · 任一情形](条文补录001.lean#L2317) · [第 56 条 · 条件许可行为](条文补录901.lean#L896) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 58 条 · 办理管理主体](条文补录2201.lean#L779) |
| [辽宁省实施《中华人民共和国科学技术进步法》办法](原文/辽宁省实施《中华人民共和国科学技术进步法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d) | 56 | [第 9 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 12 条 · 办理程度核对](条文补录2501.lean#L377) · [第 13 条 · 办理程度核对](条文补录2501.lean#L390) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L909) · [第 15 条 · 并列两项任务](条文补录1101.lean#L741) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 17 条 · 义务](行为规范001.lean#L357) · [第 18 条 · 义务](行为规范001.lean#L361) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 20 条 · 义务](行为规范001.lean#L365) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L325) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L342) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 33 条 · 主体许可行为](条文补录901.lean#L909) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 39 条 · 各级职责](条文补录701.lean#L339) · [第 44 条 · 数量下限](条文补录101.lean#L970) · [第 48 条 · 义务](行为规范001.lean#L369) · [第 49 条 · 政策表述与资格](条文补录1901.lean#L741) · [第 50 条 · 可选组织及规划](条文补录3101.lean#L642) · [第 51 条 · 义务](行为规范001.lean#L373) · [第 52 条 · 可选组织及规划](条文补录3101.lean#L656) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L333) · [第 55 条 · 办理管理主体](条文补录2201.lean#L792) |
| [辽宁省实施《中华人民共和国红十字会法》办法](原文/辽宁省实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c) | 21 | [第 3 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 6 条 · 明示途径核对](条文补录2701.lean#L285) · [第 7 条 · 鼓励事项](条文补录1501.lean#L558) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L670) · [第 11 条 · 可选办理方式](条文补录3101.lean#L684) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L1184) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 14 条 · 并列行为核对](条文补录2301.lean#L348) · [第 17 条 · 禁止](行为规范001.lean#L380) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L357) · [第 20 条 · 义务](行为规范001.lean#L384) |
| [辽宁省实施《中华人民共和国野生动物保护法》办法](原文/辽宁省实施《中华人民共和国野生动物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901) | 42 | [第 6 条 · 制定编制主体](条文补录2201.lean#L805) · [第 9 条 · 条件义务](条文补录401.lean#L1367) · [第 10 条 · 及时办理](条文补录1201.lean#L884) · [第 11 条 · 立即办理](条文补录1201.lean#L897) · [第 12 条 · 制定编制主体](条文补录2201.lean#L818) · [第 13 条 · 义务](行为规范002.lean#L1080) · [第 14 条 · 义务](行为规范002.lean#L1084) · [第 16 条 · 分句条件义务](条文补录601.lean#L1197) · [第 18 条 · 义务](行为规范002.lean#L1088) · [第 22 条 · 条件义务](条文补录401.lean#L1380) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 27 条 · 并列行为核对](条文补录2301.lean#L362) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 29 条 · 任一情形](条文补录001.lean#L2334) · [第 37 条 · 司法机关追究分支](条文补录1001.lean#L793) |
| [辽宁省实施《中华人民共和国防洪法》办法](原文/辽宁省实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954) | 46 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 4 条 · 义务](行为规范002.lean#L1095) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L922) · [第 9 条 · 义务](行为规范002.lean#L1099) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 14 条 · 组织职责核对](条文补录2801.lean#L494) · [第 15 条 · 义务](行为规范002.lean#L1103) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L372) · [第 18 条 · 清单禁止适用](条文补录2001.lean#L293) · [第 19 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 20 条 · 标准规范核对](条文补录1401.lean#L416) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 23 条 · 义务](行为规范002.lean#L1107) · [第 24 条 · 义务](行为规范002.lean#L1111) · [第 25 条 · 义务](行为规范002.lean#L1115) · [第 26 条 · 义务](行为规范002.lean#L1119) · [第 28 条 · 制定编制主体](条文补录2201.lean#L831) · [第 29 条 · 义务](行为规范002.lean#L1123) · [第 32 条 · 组织实施主体](条文补录2201.lean#L844) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L935) · [第 35 条 · 义务](行为规范002.lean#L1127) · [第 36 条 · 义务](行为规范002.lean#L1131) · [第 37 条 · 义务](行为规范002.lean#L1135) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 39 条 · 办理程度核对](条文补录2501.lean#L403) · [第 40 条 · 罚款区间](数值规则.lean#L702) · [第 41 条 · 罚款上限](条文补录101.lean#L982) · [第 42 条 · 任一情形](条文补录001.lean#L2351) · [第 43 条 · 组织实施主体](条文补录2201.lean#L857) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L806) |
| [辽宁省客运出租汽车管理条例](原文/辽宁省客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839) | 64 | [第 2 条 · 地域和事项](条文补录301.lean#L1334) · [第 4 条 · 直接负责事项](条文补录801.lean#L566) · [第 5 条 · 行动优先性核对](条文补录2501.lean#L416) · [第 6 条 · 并列五项任务](条文补录1101.lean#L754) · [第 7 条 · 层级履行核对](条文补录4701.lean#L133) · [第 8 条 · 条件许可行为](条文补录901.lean#L922) · [第 9 条 · 决定审批主体](条文补录2201.lean#L870) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L432) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 12 条 · 清单义务适用](条文补录2001.lean#L307) · [第 13 条 · 清单义务适用](条文补录2001.lean#L321) · [第 14 条 · 分项义务](条文补录301.lean#L1350) · [第 15 条 · 日数余量](条文补录001.lean#L2366) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 17 条 · 期限余量](数值规则.lean#L715) · [第 18 条 · 全部条件](条文补录001.lean#L2381) · [第 19 条 · 日数余量](条文补录001.lean#L2399) · [第 20 条 · 提前量](条文补录101.lean#L998) · [第 22 条 · 分项义务](条文补录301.lean#L1371) · [第 23 条 · 分项义务](条文补录301.lean#L1396) · [第 24 条 · 禁止行为](条文补录001.lean#L2412) · [第 25 条 · 登记备案要求](条文补录2401.lean#L193) · [第 26 条 · 义务](行为规范002.lean#L1142) · [第 27 条 · 分项义务](条文补录301.lean#L1422) · [第 28 条 · 分项义务](条文补录301.lean#L1442) · [第 30 条 · 分项义务](条文补录301.lean#L1460) · [第 31 条 · 分项义务](条文补录301.lean#L1485) · [第 32 条 · 两项禁止](条文补录601.lean#L1210) · [第 34 条 · 签署事项核对](条文补录3001.lean#L194) · [第 35 条 · 列举前两项分别核对](条文补录6101.lean#L300) · [第 37 条 · 分项义务](条文补录301.lean#L1508) · [第 38 条 · 分项义务](条文补录301.lean#L1529) · [第 39 条 · 条件义务](条文补录401.lean#L1393) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 41 条 · 义务](行为规范002.lean#L1146) · [第 42 条 · 义务](行为规范002.lean#L1150) · [第 43 条 · 义务](行为规范002.lean#L1154) · [第 44 条 · 义务](行为规范002.lean#L1158) · [第 45 条 · 条件禁止](条文补录401.lean#L1406) · [第 46 条 · 任一情形](条文补录001.lean#L2429) · [第 47 条 · 任一情形](条文补录001.lean#L2445) · [第 48 条 · 禁止](行为规范002.lean#L1162) · [第 49 条 · 义务](行为规范002.lean#L1166) · [第 50 条 · 工作日数余量](条文补录001.lean#L2463) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L347) · [第 53 条 · 任一情形](条文补录001.lean#L2477) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L361) · [第 56 条 · 条件许可行为](条文补录901.lean#L935) · [第 57 条 · 限期指令核对](条文补录2601.lean#L194) · [第 59 条 · 任一情形](条文补录001.lean#L2492) · [第 60 条 · 条件许可行为](条文补录901.lean#L948) · [第 61 条 · 任一情形](条文补录001.lean#L2508) · [第 62 条 · 法律法规转致](条文补录1001.lean#L819) |
| [辽宁省就业促进条例](原文/辽宁省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L1550) · [第 4 条 · 义务](行为规范003.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 8 条 · 事后授权分支核对](条文补录3701.lean#L446) · [第 9 条 · 阶段义务](条文补录501.lean#L678) · [第 10 条 · 义务](行为规范003.lean#L16) · [第 11 条 · 并列行为核对](条文补录2301.lean#L376) · [第 13 条 · 义务](行为规范003.lean#L20) · [第 14 条 · 义务](行为规范003.lean#L24) · [第 15 条 · 义务](行为规范003.lean#L28) · [第 16 条 · 禁止行为](条文补录001.lean#L2526) · [第 18 条 · 义务](行为规范003.lean#L32) · [第 19 条 · 义务](行为规范003.lean#L36) · [第 20 条 · 义务](行为规范003.lean#L40) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L691) · [第 23 条 · 原则适用核对](条文补录3801.lean#L278) · [第 24 条 · 并列三项任务](条文补录1101.lean#L767) · [第 25 条 · 禁止行为](条文补录001.lean#L2544) · [第 26 条 · 义务](行为规范003.lean#L44) · [第 27 条 · 义务](行为规范003.lean#L48) · [第 28 条 · 鼓励事项](条文补录1501.lean#L572) · [第 29 条 · 义务](行为规范003.lean#L52) · [第 30 条 · 义务](行为规范003.lean#L56) · [第 32 条 · 义务](行为规范003.lean#L60) · [第 33 条 · 义务](行为规范003.lean#L64) · [第 35 条 · 许可条件与方式](条文补录2101.lean#L506) · [第 36 条 · 列举前两项分别核对](条文补录6101.lean#L317) · [第 38 条 · 列举行为行政处分核对](条文补录3401.lean#L152) |
| [辽宁省市场中介组织管理条例](原文/辽宁省市场中介组织管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L1566) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 6 条 · 义务](行为规范003.lean#L71) · [第 7 条 · 义务](行为规范003.lean#L75) · [第 8 条 · 条件权利行使](条文补录901.lean#L961) · [第 9 条 · 法律法规转致](条文补录1001.lean#L832) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1223) · [第 11 条 · 义务](行为规范003.lean#L79) · [第 12 条 · 两项禁止](条文补录601.lean#L1236) · [第 14 条 · 条件义务](条文补录401.lean#L1419) · [第 17 条 · 义务](行为规范003.lean#L83) · [第 18 条 · 加强工作](条文补录1701.lean#L389) · [第 19 条 · 禁止行为](条文补录001.lean#L2568) · [第 21 条 · 义务](行为规范003.lean#L87) · [第 22 条 · 及时办理](条文补录1201.lean#L910) · [第 23 条 · 阶段义务](条文补录501.lean#L704) · [第 24 条 · 办理程度核对](条文补录2501.lean#L442) · [第 25 条 · 登记备案要求](条文补录2401.lean#L206) · [第 28 条 · 义务](行为规范003.lean#L91) · [第 29 条 · 义务](行为规范003.lean#L95) · [第 30 条 · 条件下的两项禁止](条文补录601.lean#L1249) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L355) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 33 条 · 罚款区间](数值规则.lean#L729) · [第 34 条 · 罚款区间](条文补录001.lean#L2591) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L375) |
| [辽宁省市政公用设施保护条例](原文/辽宁省市政公用设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af) | 42 | [第 4 条 · 职责分工事项](条文补录801.lean#L596) · [第 5 条 · 制定编制主体](条文补录2201.lean#L883) · [第 7 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 禁止行为](条文补录001.lean#L2604) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1262) · [第 10 条 · 条件禁止](条文补录401.lean#L1432) · [第 11 条 · 禁止](行为规范003.lean#L102) · [第 12 条 · 禁止](行为规范003.lean#L106) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L923) · [第 14 条 · 义务](行为规范003.lean#L110) · [第 15 条 · 禁止行为](条文补录001.lean#L2621) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L936) · [第 17 条 · 条件义务](条文补录401.lean#L1445) · [第 18 条 · 禁止行为](条文补录001.lean#L2641) · [第 19 条 · 条件义务](条文补录401.lean#L1458) · [第 21 条 · 并列行为核对](条文补录2301.lean#L390) · [第 22 条 · 禁止行为](条文补录001.lean#L2660) · [第 23 条 · 必经手续要求](条文补录3501.lean#L41) · [第 24 条 · 禁止行为](条文补录001.lean#L2682) · [第 25 条 · 期限余量](数值规则.lean#L742) · [第 26 条 · 禁止](行为规范003.lean#L114) · [第 27 条 · 禁止行为](条文补录001.lean#L2701) · [第 28 条 · 禁止](行为规范003.lean#L118) · [第 29 条 · 必经手续要求](条文补录3501.lean#L55) · [第 31 条 · 禁止行为](条文补录001.lean#L2722) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L370) · [第 33 条 · 禁止](行为规范003.lean#L122) · [第 34 条 · 罚款上限](条文补录101.lean#L1010) · [第 35 条 · 罚款上限](条文补录101.lean#L1022) · [第 37 条 · 司法机关追究分支](条文补录1001.lean#L858) · [第 38 条 · 司法机关追究分支](条文补录1001.lean#L871) |
| [辽宁省建设工程质量条例](原文/辽宁省建设工程质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17) | 44 | [第 3 条 · 法律法规转致](条文补录1001.lean#L884) · [第 4 条 · 职责分工事项](条文补录801.lean#L611) · [第 6 条 · 主体权利行使](条文补录901.lean#L974) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 10 条 · 阶段义务](条文补录501.lean#L717) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L949) · [第 12 条 · 禁止](行为规范001.lean#L391) · [第 13 条 · 义务](行为规范001.lean#L395) · [第 14 条 · 禁止](行为规范001.lean#L399) · [第 15 条 · 分句条件义务](条文补录601.lean#L1275) · [第 16 条 · 义务](行为规范001.lean#L403) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 18 条 · 并列两项任务](条文补录1101.lean#L780) · [第 20 条 · 分项义务](条文补录301.lean#L1582) · [第 21 条 · 义务](行为规范001.lean#L407) · [第 24 条 · 分项义务](条文补录301.lean#L1600) · [第 25 条 · 阶段义务](条文补录501.lean#L730) · [第 28 条 · 条件许可行为](条文补录901.lean#L987) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L387) · [第 30 条 · 义务](行为规范001.lean#L411) · [第 31 条 · 义务](行为规范001.lean#L415) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 33 条 · 义务](行为规范001.lean#L419) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L417) · [第 38 条 · 司法机关追究分支](条文补录1001.lean#L897) · [第 39 条 · 司法机关追究分支](条文补录1001.lean#L910) · [第 40 条 · 司法机关追究分支](条文补录1001.lean#L923) · [第 41 条 · 法律法规转致](条文补录1001.lean#L936) · [第 42 条 · 条件许可行为](条文补录901.lean#L1000) |
| [辽宁省开发区条例](原文/辽宁省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771) | 38 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 6 条 · 批准或同意等前提](条文补录501.lean#L743) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L1288) · [第 8 条 · 义务](行为规范001.lean#L426) · [第 9 条 · 可选办理方式](条文补录3101.lean#L698) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 11 条 · 义务](行为规范001.lean#L430) · [第 12 条 · 义务](行为规范001.lean#L434) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 16 条 · 编制文件](条文补录1601.lean#L1000) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L1013) · [第 18 条 · 鼓励事项](条文补录1501.lean#L586) · [第 20 条 · 义务](行为规范001.lean#L438) · [第 23 条 · 逐项分工核对](条文补录4301.lean#L108) · [第 26 条 · 加强工作](条文补录1701.lean#L402) · [第 27 条 · 义务](行为规范001.lean#L442) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L1026) · [第 35 条 · 义务](行为规范001.lean#L446) · [第 36 条 · 禁止](行为规范001.lean#L450) |
| [辽宁省志愿服务条例](原文/辽宁省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931) | 39 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1039) · [第 4 条 · 并列义务](条文补录401.lean#L1471) · [第 9 条 · 逐项权利核对](条文补录4301.lean#L124) · [第 10 条 · 分项义务](条文补录301.lean#L1619) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L712) · [第 14 条 · 周期办理](条文补录1201.lean#L962) · [第 15 条 · 义务](行为规范003.lean#L129) · [第 16 条 · 义务](行为规范003.lean#L133) · [第 17 条 · 义务](行为规范003.lean#L137) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L726) · [第 22 条 · 适应关系核对](条文补录2701.lean#L311) · [第 23 条 · 任一情形](条文补录001.lean#L2743) · [第 24 条 · 清单义务适用](条文补录2001.lean#L335) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 26 条 · 阶段义务](条文补录501.lean#L756) · [第 27 条 · 阶段义务](条文补录501.lean#L769) · [第 29 条 · 公示公开要求](条文补录2401.lean#L219) · [第 30 条 · 两项禁止](条文补录601.lean#L1301) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 34 条 · 办理程度核对](条文补录2501.lean#L455) · [第 35 条 · 主体许可行为](条文补录901.lean#L1013) · [第 36 条 · 依法办理主体核对](条文补录5501.lean#L96) · [第 38 条 · 已有规定转致核对](条文补录3301.lean#L82) |
| [辽宁省惩戒严重失信行为规定](原文/辽宁省惩戒严重失信行为规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c) | 12 | [第 7 条 · 期限余量](数值规则.lean#L755) · [第 9 条 · 清单义务适用](条文补录2001.lean#L349) · [第 10 条 · 条件义务](条文补录401.lean#L1484) · [第 11 条 · 制定文件](条文补录1601.lean#L1052) · [第 12 条 · 施行日](条文补录001.lean#L2761) |
| [辽宁省技术市场管理条例](原文/辽宁省技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f) | 27 | [第 6 条 · 义务](行为规范003.lean#L144) · [第 8 条 · 清单许可适用](条文补录2001.lean#L363) · [第 10 条 · 禁止行为](条文补录001.lean#L2774) · [第 12 条 · 全部条件](条文补录002.lean#L14) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L432) · [第 17 条 · 期限余量](数值规则.lean#L769) · [第 18 条 · 条件许可行为](条文补录901.lean#L1026) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 23 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L962) |
| [辽宁省文化市场管理条例](原文/辽宁省文化市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19) | 28 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 5 条 · 职责分工事项](条文补录801.lean#L641) · [第 9 条 · 期限余量](数值规则.lean#L782) · [第 10 条 · 分句条件义务](条文补录601.lean#L1314) · [第 11 条 · 分项义务](条文补录301.lean#L1643) · [第 12 条 · 义务](行为规范003.lean#L151) · [第 13 条 · 未满周岁](条文补录101.lean#L1033) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L462) · [第 15 条 · 主体权利行使](条文补录901.lean#L1052) · [第 17 条 · 义务](行为规范003.lean#L155) · [第 18 条 · 分项义务](条文补录301.lean#L1667) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 22 条 · 任一情形](条文补录002.lean#L32) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L477) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L324) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1014) |
| [辽宁省文明行为促进条例](原文/辽宁省文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L1686) · [第 5 条 · 义务](行为规范003.lean#L162) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L172) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L188) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L204) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L236) · [第 23 条 · 县级以上职责](条文补录701.lean#L352) · [第 24 条 · 并列四项任务](条文补录1101.lean#L806) · [第 25 条 · 并列三项任务](条文补录1101.lean#L819) · [第 27 条 · 义务](行为规范003.lean#L166) · [第 30 条 · 鼓励事项](条文补录1501.lean#L600) · [第 31 条 · 义务](行为规范003.lean#L170) · [第 33 条 · 义务](行为规范003.lean#L174) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 38 条 · 责任转致核对](条文补录3301.lean#L96) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 41 条 · 施行日](条文补录002.lean#L50) |
| [辽宁省旅游条例](原文/辽宁省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935) | 55 | [第 3 条 · 并列四项任务](条文补录1101.lean#L832) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 义务](行为规范003.lean#L181) · [第 7 条 · 规划方案核对](条文补录1401.lean#L429) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 9 条 · 结合情形核对](条文补录2701.lean#L337) · [第 11 条 · 并列两项任务](条文补录1101.lean#L845) · [第 12 条 · 鼓励事项](条文补录1501.lean#L614) · [第 14 条 · 支持职责核对](条文补录2801.lean#L520) · [第 15 条 · 会同分工核对](条文补录4401.lean#L44) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L740) · [第 18 条 · 规划方案核对](条文补录1401.lean#L442) · [第 19 条 · 条件义务](条文补录401.lean#L1497) · [第 20 条 · 义务](行为规范003.lean#L185) · [第 21 条 · 并列三项任务](条文补录1101.lean#L858) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 23 条 · 并列原则核对](条文补录1401.lean#L455) · [第 25 条 · 分项义务](条文补录301.lean#L1702) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 27 条 · 逐项权利核对](条文补录4301.lean#L252) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L268) · [第 29 条 · 义务](行为规范003.lean#L189) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L385) · [第 33 条 · 分项义务](条文补录301.lean#L1723) · [第 34 条 · 组织职责核对](条文补录2801.lean#L533) · [第 35 条 · 义务](行为规范003.lean#L193) · [第 36 条 · 标准规范核对](条文补录1401.lean#L468) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1340) · [第 39 条 · 义务](行为规范003.lean#L197) · [第 40 条 · 并列两项任务](条文补录1101.lean#L871) · [第 42 条 · 并列行为核对](条文补录2301.lean#L418) · [第 43 条 · 期限余量](数值规则.lean#L795) · [第 44 条 · 义务](行为规范003.lean#L201) · [第 45 条 · 义务](行为规范003.lean#L205) · [第 47 条 · 分句条件义务](条文补录601.lean#L1353) · [第 49 条 · 责令事项核对](条文补录2601.lean#L208) · [第 51 条 · 责令事项核对](条文补录2601.lean#L222) · [第 52 条 · 责令事项核对](条文补录2601.lean#L236) · [第 54 条 · 任一情形](条文补录002.lean#L63) |
| [辽宁省机关团体企业事业单位治安保卫工作条例](原文/辽宁省机关团体企业事业单位治安保卫工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b) | 21 | [第 12 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 14 条 · 司法机关追究分支](条文补录1001.lean#L1040) · [第 15 条 · 罚款区间](数值规则.lean#L811) · [第 17 条 · 条件许可行为](条文补录901.lean#L1065) · [第 18 条 · 义务](行为规范003.lean#L212) |
| [辽宁省机动车污染防治条例](原文/辽宁省机动车污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a) | 32 | [第 3 条 · 地域和事项](条文补录301.lean#L1742) · [第 5 条 · 职责分工事项](条文补录801.lean#L671) · [第 6 条 · 标准规范核对](条文补录1401.lean#L481) · [第 7 条 · 并列三项任务](条文补录1101.lean#L884) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 9 条 · 义务](行为规范003.lean#L219) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 11 条 · 标准规范核对](条文补录1401.lean#L494) · [第 12 条 · 层级权限核对](条文补录4701.lean#L148) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 14 条 · 义务与禁止](条文补录601.lean#L1366) · [第 15 条 · 义务](行为规范003.lean#L223) · [第 16 条 · 义务](行为规范003.lean#L227) · [第 17 条 · 分项义务](条文补录301.lean#L1758) · [第 18 条 · 条件禁止](条文补录401.lean#L1510) · [第 19 条 · 期限余量](数值规则.lean#L824) · [第 20 条 · 分句条件义务](条文补录601.lean#L1379) · [第 21 条 · 义务](行为规范003.lean#L231) · [第 22 条 · 义务](行为规范003.lean#L235) · [第 23 条 · 主体许可行为](条文补录901.lean#L1078) · [第 24 条 · 义务](行为规范003.lean#L239) · [第 27 条 · 限期指令核对](条文补录2601.lean#L250) · [第 28 条 · 限期指令核对](条文补录2601.lean#L264) · [第 30 条 · 罚款区间](条文补录002.lean#L83) |
| [辽宁省村民委员会选举办法](原文/辽宁省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7) | 43 | [第 2 条 · 普遍禁止](条文补录701.lean#L365) · [第 4 条 · 及时办理](条文补录1201.lean#L975) · [第 5 条 · 年满周岁](条文补录101.lean#L1044) · [第 7 条 · 直接负责事项](条文补录801.lean#L686) · [第 10 条 · 分项义务](条文补录301.lean#L1780) · [第 15 条 · 期限余量](数值规则.lean#L839) · [第 20 条 · 条件义务](条文补录401.lean#L1523) · [第 22 条 · 数量上限](条文补录101.lean#L1055) · [第 24 条 · 义务](行为规范003.lean#L246) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 28 条 · 数量上限](条文补录101.lean#L1067) · [第 34 条 · 日数余量](条文补录002.lean#L97) · [第 35 条 · 日数余量](条文补录002.lean#L110) · [第 38 条 · 数量下限](条文补录101.lean#L1080) · [第 40 条 · 列举情形之一](条文补录301.lean#L1805) · [第 41 条 · 日数余量](条文补录002.lean#L125) · [第 42 条 · 任一情形](条文补录002.lean#L138) |
| [辽宁省林业有害生物防治条例](原文/辽宁省林业有害生物防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L1824) · [第 7 条 · 义务](行为规范003.lean#L253) · [第 9 条 · 义务](行为规范003.lean#L257) · [第 10 条 · 义务](行为规范003.lean#L261) · [第 11 条 · 阶段义务](条文补录501.lean#L808) · [第 12 条 · 义务](行为规范003.lean#L265) · [第 16 条 · 条件义务](条文补录401.lean#L1536) · [第 17 条 · 义务](行为规范003.lean#L269) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L845) · [第 31 条 · 并列义务](条文补录401.lean#L1549) · [第 34 条 · 擅自行为限制](条文补录1301.lean#L858) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 37 条 · 义务](行为规范003.lean#L273) · [第 41 条 · 义务](行为规范003.lean#L277) · [第 44 条 · 任一情形](条文补录002.lean#L153) · [第 45 条 · 罚款区间](条文补录002.lean#L171) · [第 46 条 · 罚款区间](条文补录002.lean#L184) · [第 47 条 · 罚款区间](数值规则.lean#L852) · [第 48 条 · 罚款区间](条文补录002.lean#L205) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 52 条 · 施行日](条文补录002.lean#L218) |
| [辽宁省林木种子管理条例](原文/辽宁省林木种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874) | 30 | [第 3 条 · 职责分工事项](条文补录801.lean#L701) · [第 5 条 · 义务](行为规范003.lean#L284) · [第 6 条 · 义务](行为规范003.lean#L288) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 8 条 · 义务](行为规范003.lean#L292) · [第 11 条 · 期限余量](数值规则.lean#L865) · [第 13 条 · 工作日数余量](条文补录002.lean#L231) · [第 14 条 · 事后授权分支核对](条文补录3701.lean#L488) · [第 16 条 · 工作日数余量](条文补录002.lean#L246) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 21 条 · 工作日数余量](条文补录002.lean#L262) · [第 23 条 · 制定编制主体](条文补录2201.lean#L896) · [第 24 条 · 条件义务](条文补录401.lean#L1562) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1078) · [第 27 条 · 条件义务](条文补录401.lean#L1575) · [第 29 条 · 列举行为行政处分核对](条文补录3401.lean#L166) |
| [辽宁省档案条例](原文/辽宁省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L1840) · [第 4 条 · 并列三项任务](条文补录1101.lean#L897) · [第 5 条 · 支持事项](条文补录1501.lean#L628) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L642) · [第 7 条 · 并列两项任务](条文补录1101.lean#L910) · [第 8 条 · 分项义务](条文补录301.lean#L1857) · [第 9 条 · 分项义务](条文补录301.lean#L1879) · [第 10 条 · 分项义务](条文补录301.lean#L1897) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L546) · [第 13 条 · 及时办理](条文补录1201.lean#L1001) · [第 15 条 · 会同职责核对](条文补录2801.lean#L559) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1014) · [第 18 条 · 阶段义务](条文补录501.lean#L821) · [第 19 条 · 并列义务](条文补录401.lean#L1588) · [第 21 条 · 并列五项任务](条文补录1101.lean#L923) · [第 22 条 · 及时办理](条文补录1201.lean#L1027) · [第 23 条 · 两项禁止](条文补录601.lean#L1392) · [第 24 条 · 分句条件义务](条文补录601.lean#L1405) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 26 条 · 规定要求核对](条文补录1401.lean#L507) · [第 27 条 · 规定要求核对](条文补录1401.lean#L520) · [第 29 条 · 并列三项任务](条文补录1101.lean#L936) · [第 31 条 · 规定要求核对](条文补录1401.lean#L533) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 34 条 · 列举前两项分别核对](条文补录6101.lean#L334) · [第 35 条 · 及时办理](条文补录1201.lean#L1040) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 37 条 · 法律法规转致](条文补录1001.lean#L1066) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 40 条 · 施行日](条文补录002.lean#L279) |
| [辽宁省母婴保健条例](原文/辽宁省母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f) | 49 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L306) · [第 4 条 · 义务](行为规范003.lean#L299) · [第 5 条 · 村居委员会职责](条文补录701.lean#L378) · [第 6 条 · 办理程度核对](条文补录2501.lean#L481) · [第 11 条 · 阶段义务](条文补录501.lean#L834) · [第 12 条 · 任一情形](条文补录002.lean#L292) · [第 14 条 · 义务](行为规范003.lean#L303) · [第 15 条 · 义务](行为规范003.lean#L307) · [第 16 条 · 条件义务](条文补录401.lean#L1601) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 21 条 · 义务](行为规范003.lean#L311) · [第 29 条 · 义务](行为规范003.lean#L315) · [第 32 条 · 阶段义务](条文补录501.lean#L847) · [第 33 条 · 阶段义务](条文补录501.lean#L860) · [第 34 条 · 阶段义务](条文补录501.lean#L873) · [第 35 条 · 制定文件](条文补录1601.lean#L1117) · [第 36 条 · 主体许可行为](条文补录901.lean#L1091) · [第 39 条 · 任一情形](条文补录002.lean#L308) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 45 条 · 文书及材料核对](条文补录3001.lean#L207) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1092) |
| [辽宁省民办教育促进条例](原文/辽宁省民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7) | 34 | [第 3 条 · 义务](行为规范003.lean#L322) · [第 5 条 · 义务](行为规范003.lean#L326) · [第 6 条 · 条件义务](条文补录401.lean#L1614) · [第 7 条 · 制定编制主体](条文补录2201.lean#L909) · [第 8 条 · 日数余量](条文补录002.lean#L324) · [第 9 条 · 规定要求核对](条文补录1401.lean#L546) · [第 10 条 · 日数余量](条文补录002.lean#L343) · [第 11 条 · 期限余量](数值规则.lean#L879) · [第 12 条 · 义务](行为规范003.lean#L330) · [第 13 条 · 义务](行为规范003.lean#L334) · [第 15 条 · 义务](行为规范003.lean#L338) · [第 16 条 · 主体许可行为](条文补录901.lean#L1104) · [第 17 条 · 义务](行为规范003.lean#L342) · [第 18 条 · 义务](行为规范003.lean#L346) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L400) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L1130) · [第 21 条 · 义务](行为规范003.lean#L350) · [第 22 条 · 日数余量](条文补录002.lean#L356) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 24 条 · 制定编制主体](条文补录2201.lean#L922) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L545) · [第 30 条 · 日数余量](条文补录002.lean#L369) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L492) |
| [辽宁省气象灾害防御条例](原文/辽宁省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a) | 34 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L572) · [第 5 条 · 直接负责事项](条文补录801.lean#L716) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L532) · [第 7 条 · 会同办理](条文补录1201.lean#L1053) · [第 9 条 · 及时办理](条文补录1201.lean#L1066) · [第 11 条 · 并列四项任务](条文补录1101.lean#L949) · [第 12 条 · 并列两项任务](条文补录1101.lean#L962) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L391) · [第 15 条 · 加强工作](条文补录1701.lean#L415) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L545) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L884) · [第 21 条 · 加强工作](条文补录1701.lean#L428) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L558) · [第 23 条 · 分句条件义务](条文补录601.lean#L1418) · [第 24 条 · 及时办理](条文补录1201.lean#L1079) · [第 25 条 · 义务](行为规范003.lean#L357) · [第 26 条 · 分句条件义务](条文补录601.lean#L1431) · [第 27 条 · 义务与禁止](条文补录601.lean#L1444) · [第 28 条 · 鼓励事项](条文补录1501.lean#L656) · [第 29 条 · 义务](行为规范003.lean#L361) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 32 条 · 罚款区间](数值规则.lean#L892) · [第 34 条 · 施行日](条文补录002.lean#L384) |
| [辽宁省水产苗种管理条例](原文/辽宁省水产苗种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b) | 27 | [第 5 条 · 义务](行为规范003.lean#L368) · [第 8 条 · 义务](行为规范003.lean#L372) · [第 9 条 · 义务](行为规范003.lean#L376) · [第 10 条 · 义务](行为规范003.lean#L380) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 14 条 · 全部条件](条文补录002.lean#L397) · [第 15 条 · 义务](行为规范003.lean#L384) · [第 18 条 · 义务](行为规范003.lean#L388) · [第 20 条 · 期限余量](数值规则.lean#L905) · [第 21 条 · 普遍禁止](条文补录701.lean#L404) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1143) · [第 23 条 · 任一情形](条文补录002.lean#L414) · [第 24 条 · 任一情形](条文补录002.lean#L430) |
| [辽宁省水利工程管理条例](原文/辽宁省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L1918) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L585) · [第 4 条 · 职责分工事项](条文补录801.lean#L731) · [第 5 条 · 并列两项任务](条文补录1101.lean#L975) · [第 6 条 · 阶段义务](条文补录501.lean#L886) · [第 7 条 · 规划方案核对](条文补录1401.lean#L559) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L494) · [第 10 条 · 依规办理核对](条文补录3801.lean#L320) · [第 13 条 · 条件禁止](条文补录401.lean#L1627) · [第 14 条 · 数量下限](条文补录101.lean#L1095) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L1156) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L1169) · [第 17 条 · 鼓励事项](条文补录1501.lean#L670) · [第 20 条 · 决定审批主体](条文补录2201.lean#L935) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L507) · [第 24 条 · 清单禁止适用](条文补录2001.lean#L377) · [第 26 条 · 分句条件义务](条文补录601.lean#L1457) · [第 27 条 · 登记备案要求](条文补录2401.lean#L232) · [第 28 条 · 依规办理核对](条文补录3801.lean#L334) · [第 29 条 · 鼓励事项](条文补录1501.lean#L684) · [第 32 条 · 义务](行为规范003.lean#L395) · [第 33 条 · 义务](行为规范003.lean#L399) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L507) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 36 条 · 禁止](行为规范003.lean#L403) · [第 38 条 · 罚款区间](数值规则.lean#L919) · [第 40 条 · 罚款区间](条文补录002.lean#L446) · [第 41 条 · 罚款区间](条文补录002.lean#L459) · [第 42 条 · 任一情形](条文补录002.lean#L476) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L403) · [第 45 条 · 施行日](条文补录002.lean#L492) |
| [辽宁省水土保持条例](原文/辽宁省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b) | 46 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L348) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L311) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L598) · [第 5 条 · 直接负责事项](条文补录801.lean#L746) · [第 6 条 · 义务](行为规范003.lean#L410) · [第 7 条 · 义务](行为规范003.lean#L414) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L571) · [第 11 条 · 协调关系核对](条文补录2701.lean#L363) · [第 12 条 · 规划方案核对](条文补录1401.lean#L572) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L502) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L351) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 20 条 · 数量上限](条文补录101.lean#L1108) · [第 21 条 · 分项义务](条文补录301.lean#L1936) · [第 25 条 · 并列行为核对](条文补录2301.lean#L432) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 27 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L1182) · [第 30 条 · 义务](行为规范003.lean#L418) · [第 31 条 · 办理管理主体](条文补录2201.lean#L948) · [第 33 条 · 办理管理主体](条文补录2201.lean#L961) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 36 条 · 开展活动](条文补录1701.lean#L441) · [第 37 条 · 义务](行为规范003.lean#L422) · [第 38 条 · 责令事项核对](条文补录2601.lean#L278) · [第 39 条 · 责令改正主体](条文补录2201.lean#L974) · [第 42 条 · 限期指令核对](条文补录2601.lean#L292) · [第 43 条 · 限期指令核对](条文补录2601.lean#L306) · [第 44 条 · 任一情形](条文补录002.lean#L505) · [第 45 条 · 处罚转致核对](条文补录3301.lean#L110) |
| [辽宁省水文条例](原文/辽宁省水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L1954) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1195) · [第 5 条 · 加强工作](条文补录1701.lean#L454) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 7 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 8 条 · 规划方案核对](条文补录1401.lean#L585) · [第 10 条 · 义务](行为规范003.lean#L429) · [第 11 条 · 义务](行为规范003.lean#L433) · [第 12 条 · 义务](行为规范003.lean#L437) · [第 13 条 · 决定审批主体](条文补录2201.lean#L987) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 16 条 · 组织职责核对](条文补录2801.lean#L611) · [第 17 条 · 组织实施主体](条文补录2201.lean#L1000) · [第 19 条 · 并列三项任务](条文补录1101.lean#L988) · [第 21 条 · 禁止](行为规范003.lean#L441) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L899) · [第 23 条 · 并列义务](条文补录401.lean#L1640) · [第 27 条 · 罚款区间](数值规则.lean#L932) · [第 28 条 · 罚款区间](条文补录002.lean#L524) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L417) · [第 30 条 · 处罚转致核对](条文补录3301.lean#L124) |
| [辽宁省水污染防治条例](原文/辽宁省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21) | 52 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 4 条 · 及时办理](条文补录1201.lean#L1092) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L417) · [第 8 条 · 明示途径核对](条文补录2701.lean#L389) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L1208) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1001) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 13 条 · 及时办理](条文补录1201.lean#L1105) · [第 14 条 · 数量下限](条文补录101.lean#L1121) · [第 16 条 · 会同办理](条文补录1201.lean#L1118) · [第 17 条 · 分项禁止](条文补录301.lean#L1970) · [第 18 条 · 条件义务](条文补录401.lean#L1653) · [第 19 条 · 办理依据核对](条文补录3801.lean#L362) · [第 20 条 · 并列三项任务](条文补录1101.lean#L1014) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 22 条 · 条件义务](条文补录401.lean#L1666) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 25 条 · 条件义务](条文补录401.lean#L1679) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L597) · [第 28 条 · 义务](行为规范003.lean#L448) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 31 条 · 条件义务](条文补录401.lean#L1692) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 35 条 · 普遍禁止](条文补录701.lean#L430) · [第 36 条 · 分项禁止](条文补录301.lean#L1991) · [第 37 条 · 分项禁止](条文补录302.lean#L14) · [第 38 条 · 分项禁止](条文补录302.lean#L37) · [第 40 条 · 制定文件](条文补录1601.lean#L1234) · [第 41 条 · 义务](行为规范003.lean#L452) · [第 42 条 · 许可条件与依据](条文补录2101.lean#L558) · [第 43 条 · 任一情形](条文补录002.lean#L542) · [第 44 条 · 罚款区间](条文补录002.lean#L561) · [第 45 条 · 罚款区间](条文补录002.lean#L577) · [第 46 条 · 罚款区间](条文补录002.lean#L595) · [第 47 条 · 罚款区间](条文补录002.lean#L608) · [第 48 条 · 罚款区间](数值规则.lean#L945) · [第 49 条 · 罚款区间](条文补录002.lean#L621) · [第 50 条 · 罚款区间](条文补录002.lean#L634) · [第 51 条 · 处罚转致核对](条文补录3301.lean#L138) |
| [辽宁省河道管理条例](原文/辽宁省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156) | 41 | [第 2 条 · 地域和事项](条文补录302.lean#L59) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L624) · [第 5 条 · 义务](行为规范003.lean#L459) · [第 7 条 · 加强工作](条文补录1701.lean#L467) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L537) · [第 9 条 · 办理管理主体](条文补录2201.lean#L1013) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1470) · [第 18 条 · 普遍禁止](条文补录701.lean#L443) · [第 19 条 · 义务](行为规范003.lean#L463) · [第 20 条 · 衔接关系核对](条文补录2701.lean#L402) · [第 21 条 · 条件义务](条文补录401.lean#L1705) · [第 22 条 · 分句条件义务](条文补录601.lean#L1483) · [第 23 条 · 条件义务](条文补录401.lean#L1718) · [第 24 条 · 义务](行为规范003.lean#L467) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 26 条 · 数量上限](条文补录101.lean#L1133) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 29 条 · 义务](行为规范003.lean#L471) · [第 30 条 · 义务与禁止](条文补录601.lean#L1496) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 33 条 · 义务](行为规范003.lean#L475) · [第 34 条 · 义务](行为规范003.lean#L479) · [第 35 条 · 并列义务](条文补录401.lean#L1731) · [第 36 条 · 罚款区间](数值规则.lean#L958) · [第 37 条 · 罚款区间](条文补录002.lean#L651) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 40 条 · 法律法规转致](条文补录1001.lean#L1118) · [第 41 条 · 施行日](条文补录002.lean#L664) |
| [辽宁省河长湖长制条例](原文/辽宁省河长湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029) | 26 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1247) · [第 6 条 · 分项义务](条文补录302.lean#L75) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L552) · [第 8 条 · 公告发布主体](条文补录2201.lean#L1026) · [第 9 条 · 分项义务](条文补录302.lean#L98) · [第 10 条 · 分项义务](条文补录302.lean#L118) · [第 11 条 · 分项义务](条文补录302.lean#L138) · [第 12 条 · 分项义务](条文补录302.lean#L157) · [第 13 条 · 分项义务](条文补录302.lean#L177) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L623) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L1260) · [第 18 条 · 加强工作](条文补录1701.lean#L480) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 20 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 21 条 · 周期办理](条文补录1201.lean#L1131) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1273) · [第 23 条 · 及时办理](条文补录1201.lean#L1144) · [第 25 条 · 任一情形](条文补录002.lean#L677) |
| [辽宁省法律援助条例](原文/辽宁省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842) | 41 | [第 2 条 · 地域和事项](条文补录302.lean#L197) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L456) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 8 条 · 列举情形择一核对](条文补录4201.lean#L431) · [第 9 条 · 可选申请及提议](条文补录3101.lean#L768) · [第 10 条 · 任一情形](条文补录002.lean#L693) · [第 11 条 · 日数余量](条文补录002.lean#L710) · [第 12 条 · 条件义务](条文补录401.lean#L1744) · [第 14 条 · 日数余量](条文补录002.lean#L729) · [第 15 条 · 清单义务适用](条文补录2001.lean#L391) · [第 16 条 · 任一情形](条文补录002.lean#L747) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L1509) · [第 18 条 · 工作日数余量](条文补录002.lean#L767) · [第 19 条 · 任一情形](条文补录002.lean#L785) · [第 21 条 · 期限余量](数值规则.lean#L971) · [第 22 条 · 列举情形之一](条文补录302.lean#L213) · [第 23 条 · 任一情形](条文补录002.lean#L802) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 25 条 · 日数余量](条文补录002.lean#L819) · [第 26 条 · 义务](行为规范003.lean#L486) · [第 27 条 · 制定编制主体](条文补录2201.lean#L1039) · [第 29 条 · 逐项权利核对](条文补录4301.lean#L284) · [第 30 条 · 分项义务](条文补录302.lean#L237) · [第 31 条 · 逐项权利核对](条文补录4301.lean#L300) · [第 32 条 · 分项义务](条文补录302.lean#L259) · [第 33 条 · 条件义务](条文补录401.lean#L1757) · [第 36 条 · 责令事项核对](条文补录2601.lean#L320) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L445) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1131) |
| [辽宁省法治宣传教育条例](原文/辽宁省法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00) | 35 | [第 2 条 · 地域和事项](条文补录302.lean#L278) · [第 4 条 · 鼓励事项](条文补录1501.lean#L698) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L636) · [第 11 条 · 分句条件义务](条文补录601.lean#L1522) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L1299) · [第 13 条 · 义务](行为规范001.lean#L457) · [第 15 条 · 义务](行为规范001.lean#L461) · [第 16 条 · 周期办理](条文补录1201.lean#L1157) · [第 17 条 · 义务](行为规范001.lean#L465) · [第 18 条 · 义务](行为规范001.lean#L469) · [第 21 条 · 义务](行为规范001.lean#L473) · [第 22 条 · 加强工作](条文补录1701.lean#L493) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 24 条 · 义务](行为规范001.lean#L477) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L1312) · [第 27 条 · 结合情形核对](条文补录2701.lean#L441) · [第 30 条 · 鼓励事项](条文补录1501.lean#L712) · [第 31 条 · 明示途径核对](条文补录2701.lean#L454) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L1325) · [第 33 条 · 主体许可行为](条文补录901.lean#L1117) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L459) |
| [辽宁省流动人口管理条例](原文/辽宁省流动人口管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9) | 22 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 8 条 · 阶段义务](条文补录501.lean#L912) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 17 条 · 罚款上限](条文补录101.lean#L1145) · [第 18 条 · 罚款上限](条文补录101.lean#L1158) · [第 20 条 · 义务](行为规范001.lean#L484) |
| [辽宁省测绘地理信息条例](原文/辽宁省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1) | 40 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L376) · [第 3 条 · 并列行为核对](条文补录2301.lean#L446) · [第 5 条 · 鼓励职责核对](条文补录2801.lean#L637) · [第 6 条 · 加强工作](条文补录1701.lean#L506) · [第 7 条 · 义务](行为规范003.lean#L493) · [第 8 条 · 分项义务](条文补录302.lean#L294) · [第 9 条 · 义务](行为规范003.lean#L497) · [第 10 条 · 禁止](行为规范003.lean#L501) · [第 11 条 · 义务](行为规范003.lean#L505) · [第 14 条 · 数量上限](条文补录101.lean#L1171) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 16 条 · 并列行为核对](条文补录2301.lean#L460) · [第 17 条 · 条件义务](条文补录401.lean#L1770) · [第 18 条 · 义务](行为规范003.lean#L509) · [第 19 条 · 义务](行为规范003.lean#L513) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1535) · [第 21 条 · 期限余量](数值规则.lean#L988) · [第 22 条 · 阶段义务](条文补录501.lean#L925) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1170) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L567) · [第 25 条 · 义务](行为规范003.lean#L517) · [第 27 条 · 并列义务](条文补录401.lean#L1783) · [第 28 条 · 条件义务](条文补录401.lean#L1796) · [第 29 条 · 义务](行为规范003.lean#L521) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1079) · [第 31 条 · 义务](行为规范003.lean#L525) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L649) · [第 34 条 · 义务](行为规范003.lean#L529) · [第 35 条 · 义务](行为规范003.lean#L533) · [第 36 条 · 义务](行为规范003.lean#L537) · [第 37 条 · 义务](行为规范003.lean#L541) · [第 38 条 · 责令事项核对](条文补录2601.lean#L334) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L473) |
| [辽宁省海洋渔业船舶安全条例](原文/辽宁省海洋渔业船舶安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d) | 35 | [第 3 条 · 加强工作力度核对](条文补录2801.lean#L650) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L662) · [第 5 条 · 并列四项任务](条文补录1101.lean#L1092) · [第 6 条 · 义务](行为规范003.lean#L548) · [第 7 条 · 义务](行为规范003.lean#L552) · [第 8 条 · 分项禁止](条文补录302.lean#L312) · [第 9 条 · 义务](行为规范003.lean#L556) · [第 10 条 · 并列行为核对](条文补录2301.lean#L474) · [第 12 条 · 清单义务适用](条文补录2001.lean#L405) · [第 13 条 · 分项义务](条文补录302.lean#L333) · [第 15 条 · 义务](行为规范003.lean#L560) · [第 16 条 · 两项禁止](条文补录601.lean#L1548) · [第 18 条 · 条件义务](条文补录401.lean#L1809) · [第 19 条 · 义务](行为规范003.lean#L564) · [第 21 条 · 会同办理](条文补录1201.lean#L1183) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 25 条 · 罚款区间](条文补录002.lean#L834) · [第 26 条 · 罚款区间](条文补录002.lean#L847) · [第 27 条 · 罚款区间](条文补录002.lean#L860) · [第 29 条 · 罚款区间](条文补录002.lean#L873) · [第 30 条 · 罚款区间](条文补录002.lean#L887) · [第 31 条 · 罚款区间](数值规则.lean#L1003) · [第 32 条 · 任一情形](条文补录002.lean#L900) |
| [辽宁省消费者权益保护条例](原文/辽宁省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf) | 59 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L390) · [第 3 条 · 原则适用核对](条文补录3801.lean#L404) · [第 5 条 · 并列行动分别核对](条文补录6001.lean#L415) · [第 6 条 · 主体权利行使](条文补录901.lean#L1130) · [第 8 条 · 分句条件义务](条文补录601.lean#L1561) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L582) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L430) · [第 12 条 · 立即办理](条文补录1201.lean#L1196) · [第 13 条 · 明示记载内容核对](条文补录3001.lean#L220) · [第 14 条 · 阶段义务](条文补录501.lean#L938) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L1338) · [第 18 条 · 日数余量](条文补录002.lean#L923) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L1351) · [第 20 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 21 条 · 禁止行为](条文补录002.lean#L938) · [第 23 条 · 任一情形](条文补录002.lean#L962) · [第 25 条 · 提前量](条文补录101.lean#L1188) · [第 27 条 · 义务](行为规范003.lean#L571) · [第 28 条 · 两项禁止](条文补录601.lean#L1574) · [第 29 条 · 任一情形](条文补录002.lean#L981) · [第 30 条 · 阶段禁止](条文补录501.lean#L951) · [第 31 条 · 条件义务](条文补录401.lean#L1822) · [第 32 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 35 条 · 义务](行为规范003.lean#L575) · [第 36 条 · 义务](行为规范003.lean#L579) · [第 37 条 · 义务](行为规范003.lean#L583) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 42 条 · 条件许可行为](条文补录901.lean#L1143) · [第 43 条 · 许可条件与依据](条文补录2101.lean#L597) · [第 44 条 · 期限余量](数值规则.lean#L1016) · [第 46 条 · 工作日数余量](条文补录002.lean#L999) · [第 47 条 · 工作日数余量](条文补录002.lean#L1013) · [第 48 条 · 日数余量](条文补录002.lean#L1026) · [第 49 条 · 同案两步履行核对](条文补录6001.lean#L445) · [第 50 条 · 法律法规转致](条文补录1001.lean#L1144) · [第 52 条 · 法律法规转致](条文补录1001.lean#L1157) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 57 条 · 列举行为行政处分核对](条文补录3401.lean#L180) |
| [辽宁省消防条例](原文/辽宁省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96) | 67 | [第 2 条 · 地域和事项](条文补录302.lean#L355) · [第 4 条 · 各级职责](条文补录701.lean#L469) · [第 6 条 · 义务](行为规范003.lean#L590) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L316) · [第 10 条 · 清单义务适用](条文补录2001.lean#L419) · [第 12 条 · 村居委员会职责](条文补录701.lean#L482) · [第 15 条 · 义务](行为规范003.lean#L594) · [第 17 条 · 分句条件义务](条文补录601.lean#L1587) · [第 20 条 · 义务](行为规范003.lean#L598) · [第 21 条 · 条件义务](条文补录402.lean#L15) · [第 22 条 · 分句条件义务](条文补录601.lean#L1600) · [第 23 条 · 条件义务](条文补录402.lean#L28) · [第 24 条 · 禁止行为](条文补录002.lean#L1040) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 28 条 · 鼓励事项](条文补录1501.lean#L726) · [第 30 条 · 条件义务](条文补录402.lean#L41) · [第 34 条 · 鼓励事项](条文补录1501.lean#L740) · [第 35 条 · 义务](行为规范003.lean#L602) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 37 条 · 义务](行为规范003.lean#L606) · [第 39 条 · 加强工作](条文补录1701.lean#L519) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L1209) · [第 42 条 · 办理管理主体](条文补录2201.lean#L1052) · [第 43 条 · 周期办理](条文补录1201.lean#L1222) · [第 45 条 · 立即办理](条文补录1201.lean#L1235) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 48 条 · 同案履行及禁止核对](条文补录6001.lean#L460) · [第 49 条 · 条件义务](条文补录402.lean#L54) · [第 50 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 52 条 · 期限余量](数值规则.lean#L1029) · [第 53 条 · 会同办理](条文补录1201.lean#L1248) · [第 54 条 · 工作日数余量](条文补录002.lean#L1057) · [第 55 条 · 义务](行为规范003.lean#L610) · [第 56 条 · 义务](行为规范003.lean#L614) · [第 58 条 · 依指定依据办理](条文补录1201.lean#L1261) · [第 59 条 · 加强工作](条文补录1701.lean#L532) · [第 60 条 · 鼓励事项](条文补录1501.lean#L754) · [第 61 条 · 任一情形](条文补录002.lean#L1073) · [第 62 条 · 任一情形](条文补录002.lean#L1088) · [第 63 条 · 任一情形](条文补录002.lean#L1103) · [第 64 条 · 罚款区间](条文补录002.lean#L1118) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 66 条 · 列举行为处分核对](条文补录3401.lean#L194) · [第 67 条 · 施行日](条文补录002.lean#L1131) |
| [辽宁省涉案物品估价管理条例](原文/辽宁省涉案物品估价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4) | 24 | [第 3 条 · 地域和事项](条文补录302.lean#L371) · [第 6 条 · 义务](行为规范003.lean#L621) · [第 9 条 · 并列行为核对](条文补录2301.lean#L488) · [第 11 条 · 期限余量](数值规则.lean#L1042) · [第 12 条 · 日数余量](条文补录002.lean#L1144) · [第 18 条 · 司法机关追究分支](条文补录1001.lean#L1196) · [第 20 条 · 司法机关追究分支](条文补录1001.lean#L1209) |
| [辽宁省清真食品生产经营管理条例](原文/辽宁省清真食品生产经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2) | 28 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L418) · [第 4 条 · 职责分工事项](条文补录801.lean#L776) · [第 5 条 · 层级履行核对](条文补录4701.lean#L163) · [第 6 条 · 全部条件](条文补录002.lean#L1157) · [第 7 条 · 条件禁止](条文补录402.lean#L67) · [第 8 条 · 期限余量](数值规则.lean#L1057) · [第 9 条 · 条件义务](条文补录402.lean#L80) · [第 10 条 · 普遍禁止](条文补录701.lean#L495) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 13 条 · 并列行为核对](条文补录2301.lean#L502) · [第 14 条 · 组织实施主体](条文补录2201.lean#L1065) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 18 条 · 条件义务](条文补录402.lean#L93) · [第 20 条 · 罚款区间](条文补录002.lean#L1173) · [第 21 条 · 罚款区间](条文补录002.lean#L1194) · [第 22 条 · 任一情形](条文补录002.lean#L1207) · [第 23 条 · 罚款区间](条文补录002.lean#L1229) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 26 条 · 责令事项核对](条文补录2601.lean#L348) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L530) |
| [辽宁省渔业船舶监督检验条例](原文/辽宁省渔业船舶监督检验条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898) | 23 | [第 4 条 · 原则适用核对](条文补录3801.lean#L432) · [第 7 条 · 日数余量](条文补录002.lean#L1242) · [第 8 条 · 日数余量](条文补录002.lean#L1259) · [第 9 条 · 期限余量](数值规则.lean#L1070) · [第 11 条 · 并列行为核对](条文补录2301.lean#L516) · [第 16 条 · 义务](行为规范003.lean#L628) · [第 17 条 · 义务与禁止](条文补录601.lean#L1613) · [第 18 条 · 条件许可行为](条文补录901.lean#L1156) · [第 19 条 · 任一情形](条文补录002.lean#L1274) · [第 21 条 · 义务](行为规范003.lean#L632) |
| [辽宁省渔港管理条例](原文/辽宁省渔港管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1) | 27 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L446) · [第 5 条 · 直接负责事项](条文补录801.lean#L791) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 8 条 · 条件义务](条文补录402.lean#L106) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L546) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 16 条 · 事前履责分支核对](条文补录3701.lean#L544) · [第 18 条 · 阶段禁止](条文补录501.lean#L964) · [第 19 条 · 办理管理主体](条文补录2201.lean#L1078) · [第 20 条 · 任一情形](条文补录002.lean#L1290) · [第 21 条 · 任一情形](条文补录002.lean#L1308) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L1235) · [第 23 条 · 司法机关追究分支](条文补录1001.lean#L1248) |
| [辽宁省渔船管理条例](原文/辽宁省渔船管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921) | 54 | [第 4 条 · 义务](行为规范001.lean#L491) · [第 38 条 · 禁止](行为规范001.lean#L495) · [第 51 条 · 司法机关追究分支](条文补录1001.lean#L1261) |
| [辽宁省湿地保护条例](原文/辽宁省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e) | 42 | [第 2 条 · 数量上限](条文补录101.lean#L1200) · [第 3 条 · 并列原则核对](条文补录1401.lean#L598) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L508) · [第 5 条 · 直接负责事项](条文补录801.lean#L806) · [第 6 条 · 义务](行为规范003.lean#L639) · [第 7 条 · 并列依据核对](条文补录2301.lean#L530) · [第 8 条 · 周期办理](条文补录1201.lean#L1274) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L559) · [第 10 条 · 登记备案要求](条文补录2401.lean#L245) · [第 11 条 · 义务](行为规范003.lean#L643) · [第 12 条 · 义务](行为规范003.lean#L647) · [第 13 条 · 义务](行为规范003.lean#L651) · [第 14 条 · 分句条件义务](条文补录601.lean#L1626) · [第 15 条 · 数量上限](条文补录101.lean#L1213) · [第 16 条 · 义务](行为规范003.lean#L655) · [第 18 条 · 禁止行为](条文补录002.lean#L1329) · [第 20 条 · 普遍禁止](条文补录701.lean#L521) · [第 21 条 · 义务](行为规范003.lean#L659) · [第 23 条 · 义务](行为规范003.lean#L663) · [第 26 条 · 义务](行为规范003.lean#L667) · [第 27 条 · 主体许可行为](条文补录901.lean#L1169) · [第 28 条 · 标准规范核对](条文补录1401.lean#L611) · [第 29 条 · 办理程度核对](条文补录2501.lean#L572) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 33 条 · 阶段义务](条文补录501.lean#L977) · [第 34 条 · 义务](行为规范003.lean#L671) · [第 35 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 36 条 · 加强工作](条文补录1701.lean#L545) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L1364) · [第 39 条 · 罚款区间](数值规则.lean#L1083) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 41 条 · 法律法规转致](条文补录1001.lean#L1287) · [第 42 条 · 施行日](条文补录002.lean#L1347) |
| [辽宁省煤矿安全生产监督管理条例](原文/辽宁省煤矿安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7) | 40 | [第 2 条 · 地域和事项](条文补录302.lean#L387) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L663) · [第 5 条 · 职责分工事项](条文补录801.lean#L821) · [第 7 条 · 义务](行为规范003.lean#L678) · [第 9 条 · 数量下限](条文补录101.lean#L1225) · [第 10 条 · 义务](行为规范003.lean#L682) · [第 11 条 · 分项义务](条文补录302.lean#L403) · [第 13 条 · 条件义务](条文补录402.lean#L119) · [第 14 条 · 义务](行为规范003.lean#L686) · [第 15 条 · 义务](行为规范003.lean#L690) · [第 16 条 · 义务](行为规范003.lean#L694) · [第 17 条 · 义务](行为规范003.lean#L698) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 19 条 · 阶段义务](条文补录501.lean#L990) · [第 20 条 · 义务](行为规范003.lean#L702) · [第 21 条 · 义务](行为规范003.lean#L706) · [第 23 条 · 义务](行为规范003.lean#L710) · [第 24 条 · 义务](行为规范003.lean#L714) · [第 27 条 · 义务](行为规范003.lean#L718) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L1287) · [第 29 条 · 义务](行为规范003.lean#L722) · [第 31 条 · 罚款区间](数值规则.lean#L1096) · [第 32 条 · 罚款区间](条文补录002.lean#L1360) · [第 33 条 · 罚款区间](条文补录002.lean#L1376) · [第 34 条 · 任一情形](条文补录002.lean#L1390) · [第 35 条 · 责令事项核对](条文补录2601.lean#L362) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 38 条 · 列举行为行政处分核对](条文补录3401.lean#L208) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1118) |
| [辽宁省爱国卫生管理条例](原文/辽宁省爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269) | 29 | [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L102) · [第 6 条 · 义务](行为规范003.lean#L729) · [第 9 条 · 义务](行为规范003.lean#L733) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L676) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L534) · [第 20 条 · 义务与禁止](条文补录601.lean#L1639) · [第 22 条 · 罚款区间](数值规则.lean#L1109) · [第 23 条 · 罚款区间](条文补录002.lean#L1405) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L467) |
| [辽宁省牛河梁遗址保护条例](原文/辽宁省牛河梁遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9) | 21 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 直接负责事项](条文补录801.lean#L836) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1377) · [第 6 条 · 义务](行为规范003.lean#L740) · [第 7 条 · 依法履行事项核对](条文补录5501.lean#L124) · [第 9 条 · 阶段义务](条文补录501.lean#L1003) · [第 10 条 · 义务](行为规范003.lean#L744) · [第 11 条 · 义务](行为规范003.lean#L748) · [第 13 条 · 登记备案要求](条文补录2401.lean#L258) · [第 14 条 · 义务](行为规范003.lean#L752) · [第 15 条 · 支持职责核对](条文补录2801.lean#L689) · [第 16 条 · 鼓励事项](条文补录1501.lean#L768) · [第 17 条 · 义务](行为规范003.lean#L756) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L1339) · [第 19 条 · 罚款上限](条文补录101.lean#L1237) · [第 20 条 · 法律法规转致](条文补录1001.lean#L1352) · [第 21 条 · 施行日](条文补录002.lean#L1422) |
| [辽宁省物业管理条例](原文/辽宁省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65) | 88 | [第 2 条 · 地域和事项](条文补录302.lean#L428) · [第 3 条 · 原则适用核对](条文补录3801.lean#L460) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1390) · [第 5 条 · 职责分工事项](条文补录801.lean#L851) · [第 6 条 · 村居委员会职责](条文补录701.lean#L547) · [第 7 条 · 义务](行为规范003.lean#L763) · [第 8 条 · 条件义务](条文补录402.lean#L132) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1652) · [第 10 条 · 数量下限](条文补录101.lean#L1248) · [第 11 条 · 义务](行为规范003.lean#L767) · [第 14 条 · 阶段义务](条文补录501.lean#L1016) · [第 15 条 · 条件义务](条文补录402.lean#L145) · [第 18 条 · 列举条件择一核对](条文补录4201.lean#L487) · [第 19 条 · 日数余量](条文补录002.lean#L1435) · [第 20 条 · 办理管理主体](条文补录2201.lean#L1091) · [第 21 条 · 日数余量](条文补录002.lean#L1449) · [第 22 条 · 清单义务适用](条文补录2001.lean#L433) · [第 23 条 · 日数余量](条文补录002.lean#L1464) · [第 25 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 26 条 · 列举情形之一](条文补录302.lean#L444) · [第 27 条 · 分句条件义务](条文补录601.lean#L1665) · [第 29 条 · 可选组织及规划](条文补录3101.lean#L782) · [第 31 条 · 日数余量](条文补录002.lean#L1485) · [第 32 条 · 日数余量](条文补录002.lean#L1506) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 34 条 · 分项义务](条文补录302.lean#L464) · [第 35 条 · 期限余量](数值规则.lean#L1125) · [第 36 条 · 条件义务](条文补录402.lean#L158) · [第 37 条 · 分项禁止](条文补录302.lean#L488) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L636) · [第 40 条 · 日数余量](条文补录002.lean#L1526) · [第 41 条 · 义务](行为规范003.lean#L771) · [第 42 条 · 会同分工核对](条文补录4401.lean#L76) · [第 43 条 · 阶段义务](条文补录501.lean#L1029) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L1678) · [第 45 条 · 分句条件义务](条文补录601.lean#L1691) · [第 46 条 · 日数余量](条文补录002.lean#L1541) · [第 47 条 · 义务](行为规范003.lean#L775) · [第 48 条 · 列举前两项归类核对](条文补录6101.lean#L368) · [第 50 条 · 阶段义务](条文补录501.lean#L1042) · [第 51 条 · 数量下限](条文补录101.lean#L1259) · [第 52 条 · 数量下限](条文补录101.lean#L1272) · [第 54 条 · 阶段禁止](条文补录501.lean#L1055) · [第 57 条 · 数量上限](条文补录101.lean#L1284) · [第 58 条 · 义务](行为规范003.lean#L779) · [第 60 条 · 日数余量](条文补录002.lean#L1562) · [第 61 条 · 义务](行为规范003.lean#L783) · [第 62 条 · 数量下限](条文补录101.lean#L1297) · [第 63 条 · 义务](行为规范003.lean#L787) · [第 65 条 · 条件义务](条文补录402.lean#L171) · [第 67 条 · 并列行为核对](条文补录2301.lean#L544) · [第 68 条 · 禁止](行为规范003.lean#L791) · [第 69 条 · 数量上限](条文补录101.lean#L1311) · [第 70 条 · 条件下的两项义务](条文补录601.lean#L1704) · [第 71 条 · 分项禁止](条文补录302.lean#L510) · [第 74 条 · 义务](行为规范003.lean#L795) · [第 75 条 · 条件义务](条文补录402.lean#L184) · [第 77 条 · 分句条件义务](条文补录601.lean#L1717) · [第 79 条 · 数量下限](条文补录101.lean#L1323) · [第 80 条 · 并列义务](条文补录402.lean#L197) · [第 82 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 84 条 · 罚款区间](条文补录002.lean#L1576) · [第 85 条 · 罚款区间](条文补录002.lean#L1593) · [第 86 条 · 任一情形](条文补录002.lean#L1610) |
| [辽宁省生活饮用水卫生监督管理条例](原文/辽宁省生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc) | 41 | [第 2 条 · 地域和事项](条文补录302.lean#L540) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1403) · [第 4 条 · 职责分工事项](条文补录801.lean#L866) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L560) · [第 6 条 · 组织开展活动](条文补录1701.lean#L558) · [第 11 条 · 义务](行为规范003.lean#L802) · [第 12 条 · 数量下限](条文补录101.lean#L1342) · [第 14 条 · 并列义务](条文补录402.lean#L210) · [第 15 条 · 数量下限](条文补录101.lean#L1358) · [第 16 条 · 并列义务](条文补录402.lean#L223) · [第 18 条 · 两项禁止](条文补录601.lean#L1730) · [第 20 条 · 规定要求核对](条文补录1401.lean#L624) · [第 21 条 · 两项禁止](条文补录601.lean#L1743) · [第 22 条 · 义务](行为规范003.lean#L806) · [第 23 条 · 结合特定情况办理](条文补录1801.lean#L675) · [第 24 条 · 依规办理核对](条文补录3801.lean#L474) · [第 25 条 · 义务](行为规范003.lean#L810) · [第 27 条 · 义务](行为规范003.lean#L814) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L558) · [第 30 条 · 义务](行为规范003.lean#L818) · [第 32 条 · 并列义务](条文补录402.lean#L236) · [第 33 条 · 罚款区间](条文补录002.lean#L1629) · [第 34 条 · 罚款区间](条文补录002.lean#L1654) · [第 35 条 · 罚款区间](数值规则.lean#L1142) · [第 36 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L501) · [第 41 条 · 施行日](条文补录002.lean#L1678) |
| [辽宁省电信管理条例](原文/辽宁省电信管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa) | 52 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L488) · [第 4 条 · 义务](行为规范003.lean#L825) · [第 5 条 · 条件禁止](条文补录402.lean#L249) · [第 6 条 · 全部条件](条文补录002.lean#L1691) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L1416) · [第 8 条 · 普遍禁止](条文补录701.lean#L573) · [第 9 条 · 禁止](行为规范003.lean#L829) · [第 11 条 · 禁止](行为规范003.lean#L833) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 13 条 · 日数余量](条文补录002.lean#L1711) · [第 14 条 · 主体许可行为](条文补录901.lean#L1182) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L475) · [第 16 条 · 提前量](条文补录101.lean#L1371) · [第 17 条 · 禁止行为](条文补录002.lean#L1727) · [第 20 条 · 义务](行为规范003.lean#L837) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L1429) · [第 22 条 · 义务](行为规范003.lean#L841) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L688) · [第 24 条 · 事前履责分支核对](条文补录3701.lean#L572) · [第 25 条 · 依规办理核对](条文补录3801.lean#L502) · [第 26 条 · 直接负责事项](条文补录801.lean#L881) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L1300) · [第 29 条 · 禁止](行为规范003.lean#L845) · [第 31 条 · 并列义务](条文补录402.lean#L262) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 33 条 · 义务](行为规范003.lean#L849) · [第 35 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 36 条 · 禁止行为](条文补录002.lean#L1746) · [第 42 条 · 罚款区间](数值规则.lean#L1158) · [第 43 条 · 罚款区间](条文补录002.lean#L1770) · [第 46 条 · 限期指令核对](条文补录2601.lean#L376) · [第 48 条 · 限期指令核对](条文补录2601.lean#L390) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1378) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L1391) |
| [辽宁省电力设施保护条例](原文/辽宁省电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e) | 41 | [第 2 条 · 地域和事项](条文补录302.lean#L556) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 6 条 · 普遍禁止](条文补录701.lean#L586) · [第 7 条 · 阶段义务](条文补录501.lean#L1068) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L585) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1756) · [第 19 条 · 条件权利行使](条文补录901.lean#L1195) · [第 24 条 · 分项禁止](条文补录302.lean#L573) · [第 25 条 · 日数余量](条文补录002.lean#L1784) · [第 26 条 · 分项义务](条文补录302.lean#L593) · [第 27 条 · 禁止](行为规范003.lean#L856) · [第 28 条 · 禁止](行为规范003.lean#L860) · [第 29 条 · 条件许可行为](条文补录901.lean#L1208) · [第 30 条 · 期限余量](数值规则.lean#L1171) · [第 31 条 · 任一情形](条文补录002.lean#L1802) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 33 条 · 限期指令核对](条文补录2601.lean#L404) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L515) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L529) · [第 38 条 · 法律法规转致](条文补录1001.lean#L1404) · [第 39 条 · 列举行为行政处分核对](条文补录3401.lean#L222) |
| [辽宁省电梯安全管理条例](原文/辽宁省电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d) | 48 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L371) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L599) · [第 6 条 · 并列行为核对](条文补录2301.lean#L558) · [第 7 条 · 义务](行为规范003.lean#L867) · [第 8 条 · 义务](行为规范003.lean#L871) · [第 9 条 · 义务](行为规范003.lean#L875) · [第 11 条 · 义务](行为规范003.lean#L879) · [第 13 条 · 分项义务](条文补录302.lean#L611) · [第 14 条 · 鼓励事项](条文补录1501.lean#L782) · [第 16 条 · 数量下限](条文补录101.lean#L1383) · [第 18 条 · 义务](行为规范003.lean#L883) · [第 20 条 · 清单义务适用](条文补录2001.lean#L447) · [第 21 条 · 禁止行为](条文补录002.lean#L1820) · [第 22 条 · 任一情形](条文补录002.lean#L1838) · [第 24 条 · 日数余量](条文补录002.lean#L1855) · [第 25 条 · 列举情形之一](条文补录302.lean#L633) · [第 26 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 28 条 · 义务](行为规范003.lean#L887) · [第 29 条 · 义务](行为规范003.lean#L891) · [第 30 条 · 义务](行为规范003.lean#L895) · [第 31 条 · 并列方式核对](条文补录2301.lean#L572) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 34 条 · 及时办理](条文补录1201.lean#L1313) · [第 35 条 · 工作日数余量](条文补录002.lean#L1868) · [第 36 条 · 督促职责核对](条文补录2801.lean#L702) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1442) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L1455) · [第 39 条 · 义务](行为规范003.lean#L899) · [第 40 条 · 义务](行为规范003.lean#L903) · [第 41 条 · 期限余量](数值规则.lean#L1185) · [第 42 条 · 履职行为处分核对](条文补录3401.lean#L236) · [第 43 条 · 罚款区间](条文补录002.lean#L1882) · [第 44 条 · 罚款区间](条文补录002.lean#L1895) · [第 45 条 · 罚款区间](条文补录002.lean#L1910) · [第 46 条 · 罚款区间](条文补录002.lean#L1927) · [第 47 条 · 罚款区间](条文补录002.lean#L1940) · [第 48 条 · 施行日](条文补录002.lean#L1956) |
| [辽宁省畜禽产品质量安全管理条例](原文/辽宁省畜禽产品质量安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d) | 45 | [第 5 条 · 职责分工事项](条文补录801.lean#L896) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1170) · [第 7 条 · 义务](行为规范003.lean#L910) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L727) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L1326) · [第 11 条 · 数量下限](条文补录101.lean#L1395) · [第 12 条 · 分句条件义务](条文补录601.lean#L1769) · [第 14 条 · 禁止行为](条文补录002.lean#L1969) · [第 15 条 · 阶段义务](条文补录501.lean#L1081) · [第 16 条 · 义务](行为规范003.lean#L914) · [第 17 条 · 条件义务](条文补录402.lean#L275) · [第 19 条 · 条件禁止](条文补录402.lean#L288) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 21 条 · 数量下限](条文补录101.lean#L1407) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1468) · [第 23 条 · 义务](行为规范003.lean#L918) · [第 24 条 · 数量下限](条文补录101.lean#L1419) · [第 26 条 · 逐项权限核对](条文补录4301.lean#L332) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L740) · [第 30 条 · 分句条件义务](条文补录601.lean#L1782) · [第 31 条 · 义务](行为规范003.lean#L922) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L1481) · [第 35 条 · 责令事项核对](条文补录2601.lean#L418) · [第 39 条 · 依法办理主体核对](条文补录5501.lean#L138) · [第 40 条 · 依法办理主体核对](条文补录5501.lean#L152) · [第 41 条 · 责令事项核对](条文补录2601.lean#L432) · [第 43 条 · 任一情形](条文补录002.lean#L1987) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1417) |
| [辽宁省畜禽屠宰管理条例](原文/辽宁省畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6) | 44 | [第 2 条 · 地域和事项](条文补录302.lean#L655) · [第 7 条 · 义务](行为规范003.lean#L929) · [第 8 条 · 义务](行为规范003.lean#L933) · [第 9 条 · 义务](行为规范003.lean#L937) · [第 10 条 · 全部条件](条文补录002.lean#L2006) · [第 13 条 · 并列义务](条文补录402.lean#L301) · [第 14 条 · 普遍禁止](条文补录701.lean#L612) · [第 17 条 · 数量下限](条文补录101.lean#L1430) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 19 条 · 数量下限](条文补录101.lean#L1441) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L586) · [第 21 条 · 普遍禁止](条文补录701.lean#L625) · [第 22 条 · 数量下限](条文补录101.lean#L1456) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 25 条 · 分项义务](条文补录302.lean#L672) · [第 26 条 · 两项禁止](条文补录601.lean#L1795) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L1494) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L1507) · [第 30 条 · 清单许可适用](条文补录2001.lean#L461) · [第 33 条 · 罚款区间](条文补录002.lean#L2027) · [第 34 条 · 罚款区间](条文补录002.lean#L2041) · [第 35 条 · 罚款区间](条文补录002.lean#L2054) · [第 36 条 · 罚款区间](条文补录002.lean#L2067) · [第 37 条 · 罚款区间](条文补录002.lean#L2081) · [第 38 条 · 罚款区间](条文补录002.lean#L2097) · [第 39 条 · 罚款区间](数值规则.lean#L1198) · [第 40 条 · 罚款区间](条文补录002.lean#L2110) · [第 41 条 · 罚款区间](条文补录002.lean#L2123) · [第 42 条 · 列举行为行政处分核对](条文补录3401.lean#L250) |
| [辽宁省矛盾纠纷多元预防化解条例](原文/辽宁省矛盾纠纷多元预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c) | 57 | [第 2 条 · 条件履责分支核对](条文补录3701.lean#L600) · [第 4 条 · 分项义务](条文补录302.lean#L693) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1520) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L598) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L753) · [第 11 条 · 及时办理](条文补录1201.lean#L1339) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L1533) · [第 14 条 · 义务](行为规范003.lean#L944) · [第 15 条 · 多项原则分项复核](条文补录5901.lean#L386) · [第 16 条 · 加强工作](条文补录1701.lean#L571) · [第 17 条 · 周期办理](条文补录1201.lean#L1352) · [第 18 条 · 义务](行为规范003.lean#L948) · [第 19 条 · 义务](行为规范003.lean#L952) · [第 20 条 · 义务](行为规范003.lean#L956) · [第 21 条 · 义务](行为规范003.lean#L960) · [第 22 条 · 结合情形核对](条文补录2701.lean#L506) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1546) · [第 27 条 · 当时履责分支核对](条文补录3701.lean#L614) · [第 29 条 · 分句条件义务](条文补录601.lean#L1808) · [第 30 条 · 并列行为核对](条文补录2301.lean#L586) · [第 31 条 · 通知告知要求](条文补录2401.lean#L271) · [第 33 条 · 义务](行为规范003.lean#L964) · [第 34 条 · 逐项权限核对](条文补录4301.lean#L348) · [第 35 条 · 义务](行为规范003.lean#L968) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 37 条 · 义务](行为规范003.lean#L972) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L1559) · [第 39 条 · 行动合法性核对](条文补录2501.lean#L611) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 46 条 · 可选委托、授权及邀请](条文补录3101.lean#L796) · [第 47 条 · 可选程序对象核对](条文补录2901.lean#L152) · [第 49 条 · 义务](行为规范003.lean#L976) · [第 50 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 51 条 · 明示途径核对](条文补录2701.lean#L519) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L543) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L557) · [第 56 条 · 已有规定转致核对](条文补录3301.lean#L180) · [第 57 条 · 施行日](条文补录002.lean#L2140) |
| [辽宁省知识产权保护条例](原文/辽宁省知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L714) · [第 4 条 · 并列原则核对](条文补录1401.lean#L637) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L715) · [第 6 条 · 职责分工事项](条文补录801.lean#L911) · [第 7 条 · 义务](行为规范003.lean#L983) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L597) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 10 条 · 义务](行为规范003.lean#L987) · [第 11 条 · 义务](行为规范003.lean#L991) · [第 12 条 · 义务](行为规范003.lean#L995) · [第 13 条 · 义务](行为规范003.lean#L999) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 15 条 · 义务](行为规范003.lean#L1003) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1196) · [第 18 条 · 并列义务](条文补录402.lean#L314) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 21 条 · 推进职责核对](条文补录2801.lean#L728) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L1821) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L1572) · [第 26 条 · 提前量](条文补录101.lean#L1468) · [第 27 条 · 义务](行为规范003.lean#L1007) · [第 28 条 · 义务](行为规范003.lean#L1011) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L741) · [第 30 条 · 批准或同意等前提](条文补录501.lean#L1094) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L1585) · [第 33 条 · 条件下的义务与禁止](条文补录602.lean#L14) · [第 34 条 · 鼓励事项](条文补录1501.lean#L796) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 36 条 · 义务](行为规范003.lean#L1015) · [第 37 条 · 义务](行为规范003.lean#L1019) · [第 40 条 · 义务](行为规范003.lean#L1023) · [第 43 条 · 清单义务适用](条文补录2001.lean#L475) · [第 44 条 · 及时办理](条文补录1201.lean#L1365) · [第 45 条 · 法律法规转致](条文补录1001.lean#L1430) · [第 46 条 · 任一情形](条文补录002.lean#L2153) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1443) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 49 条 · 施行日](条文补录002.lean#L2168) |
| [辽宁省石油勘探开发环境保护条例](原文/辽宁省石油勘探开发环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a) | 29 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L516) · [第 4 条 · 职责分工事项](条文补录801.lean#L926) · [第 5 条 · 义务](行为规范003.lean#L1030) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 9 条 · 阶段义务](条文补录501.lean#L1107) · [第 10 条 · 工作日数余量](条文补录002.lean#L2181) · [第 11 条 · 义务](行为规范003.lean#L1034) · [第 13 条 · 日数余量](条文补录002.lean#L2195) · [第 15 条 · 义务](行为规范003.lean#L1038) · [第 17 条 · 义务](行为规范003.lean#L1042) · [第 19 条 · 及时办理](条文补录1201.lean#L1378) · [第 20 条 · 义务](行为规范003.lean#L1046) · [第 21 条 · 义务](行为规范003.lean#L1050) · [第 23 条 · 罚款区间](条文补录002.lean#L2208) · [第 24 条 · 罚款区间](数值规则.lean#L1211) · [第 25 条 · 罚款区间](条文补录002.lean#L2227) · [第 27 条 · 条件许可行为](条文补录901.lean#L1221) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1469) |
| [辽宁省矿产资源管理条例](原文/辽宁省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9) | 50 | [第 3 条 · 加强工作力度核对](条文补录2801.lean#L754) · [第 6 条 · 条件义务](条文补录402.lean#L327) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1391) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L767) · [第 9 条 · 办理管理主体](条文补录2201.lean#L1104) · [第 11 条 · 清单义务适用](条文补录2001.lean#L489) · [第 12 条 · 义务](行为规范003.lean#L1057) · [第 13 条 · 义务](行为规范003.lean#L1061) · [第 14 条 · 义务](行为规范003.lean#L1065) · [第 15 条 · 数量上限](条文补录101.lean#L1481) · [第 16 条 · 任一情形](条文补录002.lean#L2240) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 18 条 · 义务](行为规范003.lean#L1069) · [第 20 条 · 法律法规转致](条文补录1001.lean#L1482) · [第 21 条 · 义务](行为规范003.lean#L1073) · [第 22 条 · 义务](行为规范003.lean#L1077) · [第 23 条 · 清单义务适用](条文补录2001.lean#L503) · [第 24 条 · 义务](行为规范003.lean#L1081) · [第 25 条 · 义务](行为规范003.lean#L1085) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 31 条 · 义务](行为规范003.lean#L1089) · [第 33 条 · 义务](行为规范003.lean#L1093) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L1404) · [第 36 条 · 义务](行为规范003.lean#L1097) · [第 37 条 · 加强工作](条文补录1701.lean#L584) · [第 39 条 · 限期指令核对](条文补录2601.lean#L446) · [第 40 条 · 罚款区间](条文补录002.lean#L2258) · [第 42 条 · 责令改正主体](条文补录2201.lean#L1117) · [第 45 条 · 罚款区间](数值规则.lean#L1224) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1495) |
| [辽宁省矿山综合治理条例](原文/辽宁省矿山综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b) | 39 | [第 2 条 · 地域和事项](条文补录302.lean#L730) · [第 3 条 · 原则适用核对](条文补录3801.lean#L530) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L766) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1598) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 9 条 · 规定要求核对](条文补录1401.lean#L650) · [第 10 条 · 任一情形](条文补录002.lean#L2271) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L1417) · [第 12 条 · 条件下的两项禁止](条文补录602.lean#L27) · [第 13 条 · 条件义务](条文补录402.lean#L340) · [第 14 条 · 义务](行为规范003.lean#L1104) · [第 15 条 · 义务](行为规范003.lean#L1108) · [第 16 条 · 分句条件禁止](条文补录602.lean#L40) · [第 18 条 · 义务](行为规范003.lean#L1112) · [第 19 条 · 义务](行为规范003.lean#L1116) · [第 20 条 · 条件下的两项义务](条文补录602.lean#L53) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L637) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L1611) · [第 24 条 · 义务](行为规范003.lean#L1120) · [第 25 条 · 条件禁止](条文补录402.lean#L353) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1624) · [第 27 条 · 加强工作](条文补录1701.lean#L597) · [第 28 条 · 义务](行为规范003.lean#L1124) · [第 29 条 · 义务](行为规范003.lean#L1128) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 31 条 · 决定审批主体](条文补录2201.lean#L1130) · [第 33 条 · 义务](行为规范003.lean#L1132) · [第 34 条 · 及时办理](条文补录1201.lean#L1430) · [第 35 条 · 罚款区间](条文补录002.lean#L2290) · [第 36 条 · 罚款区间](数值规则.lean#L1237) · [第 37 条 · 任一情形](条文补录002.lean#L2307) · [第 38 条 · 法律法规转致](条文补录1001.lean#L1508) |
| [辽宁省社会信用条例](原文/辽宁省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039) | 55 | [第 2 条 · 地域和事项](条文补录302.lean#L746) · [第 4 条 · 并列原则核对](条文补录1401.lean#L663) · [第 5 条 · 分项义务](条文补录302.lean#L762) · [第 6 条 · 分项义务](条文补录302.lean#L783) · [第 7 条 · 分项义务](条文补录302.lean#L807) · [第 8 条 · 并列原则核对](条文补录1401.lean#L676) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L385) · [第 12 条 · 义务](行为规范004.lean#L12) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 15 条 · 义务](行为规范004.lean#L16) · [第 16 条 · 义务](行为规范004.lean#L20) · [第 18 条 · 义务](行为规范004.lean#L24) · [第 19 条 · 义务](行为规范004.lean#L28) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L1637) · [第 22 条 · 清单许可适用](条文补录2001.lean#L517) · [第 23 条 · 义务](行为规范004.lean#L32) · [第 24 条 · 明确事项核对](条文补录3001.lean#L233) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 27 条 · 义务](行为规范004.lean#L36) · [第 29 条 · 条件义务](条文补录402.lean#L366) · [第 32 条 · 鼓励事项](条文补录1501.lean#L810) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 34 条 · 义务](行为规范004.lean#L40) · [第 35 条 · 并列义务](条文补录402.lean#L379) · [第 36 条 · 条件许可行为](条文补录901.lean#L1234) · [第 37 条 · 期限余量](数值规则.lean#L1250) · [第 39 条 · 分句条件义务](条文补录602.lean#L66) · [第 40 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 41 条 · 鼓励事项](条文补录1501.lean#L824) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 43 条 · 义务](行为规范004.lean#L44) · [第 44 条 · 义务](行为规范004.lean#L48) · [第 45 条 · 义务](行为规范004.lean#L52) · [第 46 条 · 义务与禁止](条文补录602.lean#L79) · [第 47 条 · 义务](行为规范004.lean#L56) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L1650) · [第 50 条 · 义务](行为规范004.lean#L60) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L571) · [第 53 条 · 罚款区间](条文补录002.lean#L2325) |
| [辽宁省禁毒条例](原文/辽宁省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81) | 46 | [第 2 条 · 地域和事项](条文补录302.lean#L830) · [第 4 条 · 并列义务](条文补录402.lean#L392) · [第 7 条 · 结合情形核对](条文补录2701.lean#L545) · [第 9 条 · 义务](行为规范004.lean#L67) · [第 10 条 · 支持事项](条文补录1501.lean#L838) · [第 15 条 · 条件义务](条文补录402.lean#L405) · [第 20 条 · 分句条件义务](条文补录602.lean#L92) · [第 21 条 · 禁止](行为规范004.lean#L71) · [第 24 条 · 义务](行为规范004.lean#L75) · [第 26 条 · 分项义务](条文补录302.lean#L846) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L638) · [第 28 条 · 日数余量](条文补录002.lean#L2342) · [第 29 条 · 数量上限](条文补录101.lean#L1492) · [第 31 条 · 义务](行为规范004.lean#L79) · [第 35 条 · 许可条件与方式](条文补录2101.lean#L675) · [第 36 条 · 义务](行为规范004.lean#L83) · [第 37 条 · 并列三项任务](条文补录1101.lean#L1235) · [第 38 条 · 义务](行为规范004.lean#L87) · [第 39 条 · 各级职责](条文补录701.lean#L651) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L1663) · [第 42 条 · 罚款区间](数值规则.lean#L1264) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L1521) · [第 46 条 · 施行日](条文补录002.lean#L2357) |
| [辽宁省科学技术协会条例](原文/辽宁省科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f) | 37 | [第 2 条 · 地域和事项](条文补录302.lean#L867) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L401) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1676) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L780) · [第 12 条 · 鼓励事项](条文补录1501.lean#L852) · [第 14 条 · 推进职责核对](条文补录2801.lean#L793) · [第 15 条 · 组织职责核对](条文补录2801.lean#L806) · [第 16 条 · 组织开展职责核对](条文补录2801.lean#L819) · [第 17 条 · 协助职责核对](条文补录2801.lean#L832) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L845) · [第 20 条 · 组织职责核对](条文补录2801.lean#L858) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L558) · [第 23 条 · 义务](行为规范004.lean#L94) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L866) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L627) · [第 34 条 · 责任转致核对](条文补录3301.lean#L194) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L585) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1534) · [第 37 条 · 施行日](条文补录002.lean#L2370) |
| [辽宁省科技创新条例](原文/辽宁省科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98) | 56 | [第 2 条 · 地域和事项](条文补录302.lean#L883) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L871) · [第 5 条 · 直接负责事项](条文补录801.lean#L941) · [第 8 条 · 支持事项](条文补录1501.lean#L880) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 12 条 · 鼓励事项](条文补录1501.lean#L894) · [第 13 条 · 鼓励事项](条文补录1501.lean#L908) · [第 16 条 · 比例下限](条文补录101.lean#L1506) · [第 18 条 · 鼓励事项](条文补录1501.lean#L922) · [第 19 条 · 并列三项任务](条文补录1101.lean#L1261) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 21 条 · 数量下限](条文补录101.lean#L1519) · [第 22 条 · 比例下限](条文补录101.lean#L1532) · [第 23 条 · 比例下限](条文补录101.lean#L1546) · [第 25 条 · 比例上限](条文补录101.lean#L1560) · [第 26 条 · 明示途径核对](条文补录2701.lean#L571) · [第 28 条 · 办理程度核对](条文补录2501.lean#L650) · [第 32 条 · 主体许可行为](条文补录901.lean#L1247) · [第 33 条 · 可选组织及规划](条文补录3101.lean#L810) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 36 条 · 并列四项任务](条文补录1101.lean#L1274) · [第 37 条 · 许可条件与依据](条文补录2101.lean#L701) · [第 41 条 · 制定编制主体](条文补录2201.lean#L1143) · [第 42 条 · 并列行动分别核对](条文补录6001.lean#L490) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L1443) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 51 条 · 支持事项](条文补录1501.lean#L936) · [第 52 条 · 鼓励事项](条文补录1501.lean#L950) · [第 53 条 · 并列两项任务](条文补录1101.lean#L1287) · [第 54 条 · 鼓励事项](条文补录1501.lean#L964) |
| [辽宁省突发事件应对条例](原文/辽宁省突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6) | 45 | [第 2 条 · 单类引用要求核对](条文补录5201.lean#L642) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L664) · [第 6 条 · 并列义务](条文补录402.lean#L418) · [第 7 条 · 鼓励事项](条文补录1501.lean#L978) · [第 8 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 9 条 · 制定文件](条文补录1601.lean#L1689) · [第 11 条 · 可选议事与提交程序](条文补录3101.lean#L824) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L1702) · [第 14 条 · 并列义务](条文补录402.lean#L431) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L505) · [第 17 条 · 分项义务](条文补录302.lean#L899) · [第 21 条 · 结合特定情况办理](条文补录1801.lean#L779) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L1715) · [第 23 条 · 并列三项任务](条文补录1101.lean#L1313) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L792) · [第 25 条 · 义务](行为规范001.lean#L502) · [第 27 条 · 立即办理](条文补录1201.lean#L1456) · [第 28 条 · 立即办理](条文补录1201.lean#L1469) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L520) · [第 30 条 · 及时办理](条文补录1201.lean#L1482) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 35 条 · 及时办理](条文补录1201.lean#L1495) · [第 36 条 · 清单职权适用](条文补录2001.lean#L531) · [第 37 条 · 立即办理](条文补录1201.lean#L1508) · [第 39 条 · 义务](行为规范001.lean#L506) · [第 41 条 · 条件义务](条文补录402.lean#L444) · [第 42 条 · 可选办理方式](条文补录3101.lean#L838) |
| [辽宁省精神卫生条例](原文/辽宁省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d) | 20 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1728) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1741) · [第 7 条 · 数量下限](条文补录101.lean#L1573) · [第 11 条 · 义务](行为规范004.lean#L101) · [第 13 条 · 组织职责核对](条文补录2801.lean#L884) · [第 17 条 · 罚款区间](数值规则.lean#L1277) · [第 20 条 · 施行日](条文补录002.lean#L2383) |
| [辽宁省绿色建筑条例](原文/辽宁省绿色建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L920) · [第 3 条 · 推动职责核对](条文补录2801.lean#L897) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1754) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 7 条 · 义务](行为规范004.lean#L108) · [第 8 条 · 义务](行为规范004.lean#L112) · [第 10 条 · 登记备案要求](条文补录2401.lean#L284) · [第 11 条 · 义务](行为规范004.lean#L116) · [第 12 条 · 义务](行为规范004.lean#L120) · [第 13 条 · 义务](行为规范004.lean#L124) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 15 条 · 编制文件](条文补录1601.lean#L1767) · [第 16 条 · 义务](行为规范004.lean#L128) · [第 17 条 · 义务](行为规范004.lean#L132) · [第 19 条 · 标准规范核对](条文补录1401.lean#L689) · [第 20 条 · 分项义务](条文补录302.lean#L936) · [第 21 条 · 义务](行为规范004.lean#L136) · [第 23 条 · 制定编制主体](条文补录2201.lean#L1156) · [第 24 条 · 鼓励事项](条文补录1501.lean#L992) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 31 条 · 加强工作](条文补录1701.lean#L610) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L1048) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 36 条 · 结合情形核对](条文补录2701.lean#L597) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 39 条 · 任一情形](条文补录002.lean#L2396) · [第 40 条 · 罚款区间](条文补录002.lean#L2413) · [第 41 条 · 罚款区间](条文补录002.lean#L2429) · [第 42 条 · 责令事项核对](条文补录2601.lean#L460) · [第 43 条 · 责令事项核对](条文补录2601.lean#L474) · [第 44 条 · 罚款区间](数值规则.lean#L1292) · [第 45 条 · 责令事项核对](条文补录2601.lean#L488) · [第 49 条 · 施行日](条文补录002.lean#L2443) |
| [辽宁省罢免和补选各级人民代表大会代表程序的规定](原文/辽宁省罢免和补选各级人民代表大会代表程序的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d) | 25 | [第 2 条 · 主体权利行使](条文补录901.lean#L1260) · [第 5 条 · 书面可选程序核对](条文补录5801.lean#L38) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L402) · [第 7 条 · 期限余量](数值规则.lean#L1305) · [第 12 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 14 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 21 条 · 决定审批主体](条文补录2201.lean#L1169) |
| [辽宁省老年人权益保障条例](原文/辽宁省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7) | 55 | [第 2 条 · 地域和事项](条文补录302.lean#L957) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1780) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1793) · [第 7 条 · 职责分工事项](条文补录801.lean#L956) · [第 8 条 · 组织开展活动](条文补录1701.lean#L623) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L1521) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L663) · [第 12 条 · 分句条件义务](条文补录602.lean#L105) · [第 15 条 · 及时办理](条文补录1201.lean#L1534) · [第 16 条 · 村居委员会职责](条文补录701.lean#L677) · [第 18 条 · 办理程度核对](条文补录2501.lean#L676) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1352) · [第 21 条 · 办理程度核对](条文补录2501.lean#L689) · [第 22 条 · 分句条件义务](条文补录602.lean#L118) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L1806) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L364) · [第 25 条 · 并列三项任务](条文补录1101.lean#L1365) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1378) · [第 27 条 · 加强工作](条文补录1701.lean#L636) · [第 28 条 · 义务](行为规范001.lean#L513) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1547) · [第 30 条 · 主体许可行为](条文补录901.lean#L1273) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L657) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L1819) · [第 34 条 · 支持事项](条文补录1501.lean#L1090) · [第 35 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L610) · [第 37 条 · 加强工作](条文补录1701.lean#L649) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L805) · [第 40 条 · 未满周岁](条文补录101.lean#L1591) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L623) · [第 43 条 · 条件义务](条文补录402.lean#L457) · [第 44 条 · 支持事项](条文补录1501.lean#L1104) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L818) · [第 48 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L910) · [第 50 条 · 组织开展活动](条文补录1701.lean#L662) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1547) |
| [辽宁省职业教育条例](原文/辽宁省职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef) | 58 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L117) · [第 4 条 · 并列五项任务](条文补录1101.lean#L1430) · [第 5 条 · 职责分工事项](条文补录801.lean#L971) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L1560) · [第 7 条 · 政策表述与资格](条文补录1901.lean#L1217) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 9 条 · 会同办理](条文补录1201.lean#L1573) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L831) · [第 11 条 · 并列四项任务](条文补录1101.lean#L1443) · [第 12 条 · 可选办理方式](条文补录3101.lean#L852) · [第 13 条 · 义务](行为规范004.lean#L143) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L672) · [第 18 条 · 规定要求核对](条文补录1401.lean#L702) · [第 19 条 · 建立与健全事项](条文补录1602.lean#L12) · [第 20 条 · 义务](行为规范004.lean#L147) · [第 21 条 · 义务](行为规范004.lean#L151) · [第 22 条 · 义务](行为规范004.lean#L155) · [第 23 条 · 义务](行为规范004.lean#L159) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L687) · [第 25 条 · 禁止行为](条文补录002.lean#L2456) · [第 26 条 · 建立与健全事项](条文补录1602.lean#L25) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 28 条 · 义务](行为规范004.lean#L163) · [第 29 条 · 义务](行为规范004.lean#L167) · [第 30 条 · 规定要求核对](条文补录1401.lean#L715) · [第 31 条 · 义务与禁止](条文补录602.lean#L131) · [第 32 条 · 禁止行为](条文补录002.lean#L2474) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 35 条 · 并列两项任务](条文补录1101.lean#L1469) · [第 36 条 · 支持事项](条文补录1501.lean#L1160) · [第 37 条 · 义务](行为规范004.lean#L171) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L844) · [第 40 条 · 义务](行为规范004.lean#L175) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 42 条 · 建立与健全事项](条文补录1602.lean#L38) · [第 43 条 · 会同办理](条文补录1201.lean#L1586) · [第 44 条 · 加强工作](条文补录1701.lean#L675) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 50 条 · 比例下限](条文补录101.lean#L1607) · [第 51 条 · 义务](行为规范004.lean#L179) · [第 52 条 · 条件许可行为](条文补录901.lean#L1286) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1560) · [第 57 条 · 法律行政法规转致](条文补录1001.lean#L1573) |
| [辽宁省职工劳动权益保障条例](原文/辽宁省职工劳动权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L973) · [第 5 条 · 义务](行为规范004.lean#L186) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L642) · [第 8 条 · 义务](行为规范004.lean#L190) · [第 9 条 · 签署事项核对](条文补录3001.lean#L246) · [第 10 条 · 日数余量](条文补录002.lean#L2492) · [第 11 条 · 日数余量](条文补录002.lean#L2505) · [第 13 条 · 禁止](行为规范004.lean#L194) · [第 14 条 · 义务](行为规范004.lean#L198) · [第 15 条 · 义务](行为规范004.lean#L202) · [第 16 条 · 义务](行为规范004.lean#L206) · [第 17 条 · 条件义务](条文补录402.lean#L470) · [第 18 条 · 日数余量](条文补录002.lean#L2518) · [第 19 条 · 日数余量](条文补录002.lean#L2532) · [第 21 条 · 清单义务适用](条文补录2001.lean#L545) · [第 23 条 · 日数余量](条文补录002.lean#L2546) · [第 25 条 · 分句条件义务](条文补录602.lean#L144) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L636) · [第 28 条 · 义务](行为规范004.lean#L210) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L649) · [第 30 条 · 数量上限](条文补录101.lean#L1620) · [第 31 条 · 条件义务](条文补录402.lean#L483) · [第 32 条 · 层级履行核对](条文补录4701.lean#L178) · [第 33 条 · 制定编制主体](条文补录2201.lean#L1182) · [第 34 条 · 义务](行为规范004.lean#L214) · [第 35 条 · 及时办理](条文补录1201.lean#L1599) · [第 37 条 · 日数余量](条文补录002.lean#L2559) · [第 39 条 · 期限余量](数值规则.lean#L1320) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L656) · [第 41 条 · 条件许可行为](条文补录901.lean#L1299) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 43 条 · 并列行为核对](条文补录2301.lean#L600) · [第 44 条 · 分句条件义务](条文补录602.lean#L157) · [第 45 条 · 责令事项核对](条文补录2601.lean#L502) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1586) |
| [辽宁省节约用水条例](原文/辽宁省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0) | 42 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L132) · [第 3 条 · 并列原则核对](条文补录1401.lean#L728) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L51) · [第 5 条 · 配合职责核对](条文补录2801.lean#L923) · [第 6 条 · 并列行为核对](条文补录2301.lean#L614) · [第 7 条 · 加强工作](条文补录1701.lean#L688) · [第 8 条 · 义务](行为规范004.lean#L221) · [第 9 条 · 义务](行为规范004.lean#L225) · [第 10 条 · 条件义务](条文补录402.lean#L496) · [第 11 条 · 义务](行为规范004.lean#L229) · [第 12 条 · 义务](行为规范004.lean#L233) · [第 13 条 · 条件义务](条文补录402.lean#L509) · [第 14 条 · 制定编制主体](条文补录2201.lean#L1195) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L857) · [第 17 条 · 加强工作](条文补录1701.lean#L701) · [第 18 条 · 义务](行为规范004.lean#L237) · [第 19 条 · 行动优先性核对](条文补录2501.lean#L702) · [第 21 条 · 义务](行为规范004.lean#L241) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1482) · [第 24 条 · 分句条件义务](条文补录602.lean#L170) · [第 25 条 · 制定文件](条文补录1602.lean#L64) · [第 26 条 · 条件义务](条文补录402.lean#L522) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 29 条 · 组织活动](条文补录1701.lean#L714) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1495) · [第 31 条 · 并列两项任务](条文补录1101.lean#L1508) · [第 32 条 · 义务](行为规范004.lean#L245) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1521) · [第 34 条 · 义务](行为规范004.lean#L249) · [第 35 条 · 罚款区间](条文补录002.lean#L2574) · [第 36 条 · 罚款区间](条文补录002.lean#L2587) · [第 37 条 · 罚款区间](数值规则.lean#L1333) · [第 38 条 · 罚款区间](条文补录002.lean#L2600) · [第 39 条 · 罚款区间](条文补录002.lean#L2613) · [第 40 条 · 履职行为行政处分核对](条文补录3401.lean#L264) · [第 41 条 · 法律法规转致](条文补录1001.lean#L1599) · [第 42 条 · 施行日](条文补录002.lean#L2630) |
| [辽宁省节约能源条例](原文/辽宁省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae) | 40 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 6 条 · 职责分工事项](条文补录801.lean#L986) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L936) · [第 11 条 · 办理程度核对](条文补录2501.lean#L715) · [第 12 条 · 条件禁止](条文补录402.lean#L535) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 15 条 · 义务](行为规范004.lean#L256) · [第 16 条 · 义务](行为规范004.lean#L260) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L380) · [第 19 条 · 义务](行为规范004.lean#L264) · [第 20 条 · 义务](行为规范004.lean#L268) · [第 21 条 · 义务与禁止](条文补录602.lean#L183) · [第 22 条 · 标准规范核对](条文补录1401.lean#L741) · [第 24 条 · 条件义务](条文补录402.lean#L548) · [第 25 条 · 义务](行为规范004.lean#L272) · [第 27 条 · 义务](行为规范004.lean#L276) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 30 条 · 义务](行为规范004.lean#L280) · [第 31 条 · 义务](行为规范004.lean#L284) · [第 32 条 · 义务](行为规范004.lean#L288) · [第 33 条 · 义务](行为规范004.lean#L292) · [第 34 条 · 罚款区间](数值规则.lean#L1346) · [第 35 条 · 依法办理主体核对](条文补录5501.lean#L166) · [第 36 条 · 罚款区间](条文补录002.lean#L2643) · [第 38 条 · 倍数罚款](条文补录101.lean#L1637) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1612) |
| [辽宁省行政审批中介服务管理条例](原文/辽宁省行政审批中介服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495) | 40 | [第 3 条 · 地域和事项](条文补录302.lean#L990) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L949) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L883) · [第 6 条 · 义务](行为规范004.lean#L299) · [第 8 条 · 组织活动](条文补录1701.lean#L727) · [第 10 条 · 义务](行为规范004.lean#L303) · [第 11 条 · 义务](行为规范004.lean#L307) · [第 12 条 · 义务](行为规范004.lean#L311) · [第 13 条 · 义务](行为规范004.lean#L315) · [第 14 条 · 禁止行为](条文补录002.lean#L2657) · [第 16 条 · 义务](行为规范004.lean#L319) · [第 17 条 · 并列四项任务](条文补录1101.lean#L1534) · [第 18 条 · 义务](行为规范004.lean#L323) · [第 19 条 · 办理程度核对](条文补录2501.lean#L728) · [第 21 条 · 义务](行为规范004.lean#L327) · [第 23 条 · 义务与禁止](条文补录602.lean#L196) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L741) · [第 25 条 · 义务与禁止](条文补录602.lean#L209) · [第 27 条 · 数量下限](条文补录101.lean#L1651) · [第 28 条 · 义务](行为规范004.lean#L331) · [第 29 条 · 义务](行为规范004.lean#L335) · [第 30 条 · 义务与禁止](条文补录602.lean#L222) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L754) · [第 32 条 · 义务](行为规范004.lean#L339) · [第 33 条 · 义务](行为规范004.lean#L343) · [第 34 条 · 任一情形](条文补录002.lean#L2674) · [第 35 条 · 义务](行为规范004.lean#L347) · [第 36 条 · 罚款区间](数值规则.lean#L1359) · [第 37 条 · 任一情形](条文补录002.lean#L2693) · [第 38 条 · 清单许可适用](条文补录2001.lean#L559) |
| [辽宁省行政执法条例](原文/辽宁省行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d) | 44 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L544) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L702) · [第 5 条 · 直接负责事项](条文补录801.lean#L1001) · [第 6 条 · 两项禁止](条文补录602.lean#L235) · [第 9 条 · 决定审批主体](条文补录2201.lean#L1208) · [第 12 条 · 义务](行为规范004.lean#L354) · [第 15 条 · 适应关系核对](条文补录2701.lean#L662) · [第 16 条 · 分句条件义务](条文补录602.lean#L248) · [第 17 条 · 条件义务](条文补录402.lean#L561) · [第 18 条 · 义务](行为规范004.lean#L358) · [第 19 条 · 列举情形择一核对](条文补录4201.lean#L599) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L396) · [第 22 条 · 分句条件义务](条文补录602.lean#L261) · [第 23 条 · 办理程度核对](条文补录2501.lean#L767) · [第 24 条 · 期限余量](数值规则.lean#L1379) · [第 26 条 · 义务](行为规范004.lean#L362) · [第 29 条 · 条件许可行为](条文补录901.lean#L1312) · [第 30 条 · 义务](行为规范004.lean#L366) · [第 31 条 · 义务](行为规范004.lean#L370) · [第 32 条 · 周期办理](条文补录1201.lean#L1612) · [第 33 条 · 义务](行为规范004.lean#L374) · [第 35 条 · 分句条件义务](条文补录602.lean#L274) · [第 36 条 · 报告报送要求](条文补录2401.lean#L297) · [第 37 条 · 听取职责核对](条文补录2801.lean#L962) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L535) · [第 39 条 · 义务](行为规范004.lean#L378) · [第 40 条 · 并列义务](条文补录402.lean#L574) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L613) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L627) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L675) |
| [辽宁省计算机信息系统安全管理条例](原文/辽宁省计算机信息系统安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4) | 30 | [第 6 条 · 义务](行为规范004.lean#L385) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L431) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 10 条 · 条件义务](条文补录402.lean#L587) · [第 11 条 · 期限余量](数值规则.lean#L1393) · [第 12 条 · 条件义务](条文补录402.lean#L600) · [第 15 条 · 逐年办理](条文补录1201.lean#L1625) · [第 18 条 · 条件义务](条文补录402.lean#L613) · [第 20 条 · 阶段义务](条文补录501.lean#L1120) · [第 23 条 · 条件许可行为](条文补录901.lean#L1325) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1638) |
| [辽宁省计量监督条例](原文/辽宁省计量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa) | 46 | [第 4 条 · 并列主体权利核对](条文补录5401.lean#L25) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L717) · [第 8 条 · 分项义务](条文补录302.lean#L1006) · [第 11 条 · 并列行为核对](条文补录2301.lean#L628) · [第 13 条 · 普遍禁止](条文补录701.lean#L690) · [第 14 条 · 普遍禁止](条文补录701.lean#L703) · [第 15 条 · 必经手续要求](条文补录3501.lean#L69) · [第 17 条 · 分句条件禁止](条文补录602.lean#L287) · [第 19 条 · 普遍禁止](条文补录701.lean#L716) · [第 21 条 · 禁止行为](条文补录003.lean#L14) · [第 23 条 · 分句条件禁止](条文补录602.lean#L300) · [第 28 条 · 阶段义务](条文补录501.lean#L1133) · [第 29 条 · 两项禁止](条文补录602.lean#L313) · [第 30 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 32 条 · 义务](行为规范004.lean#L392) · [第 33 条 · 阶段义务](条文补录501.lean#L1146) · [第 34 条 · 列举事迹择一核对](条文补录4201.lean#L641) · [第 35 条 · 罚款上限](条文补录101.lean#L1662) · [第 37 条 · 罚款上限](条文补录101.lean#L1673) · [第 38 条 · 罚款上限](条文补录101.lean#L1685) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1651) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1664) |
| [辽宁省财政监督条例](原文/辽宁省财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7) | 23 | [第 4 条 · 义务](行为规范004.lean#L399) · [第 6 条 · 义务](行为规范004.lean#L403) · [第 7 条 · 并列义务](条文补录402.lean#L626) · [第 8 条 · 阶段义务](条文补录501.lean#L1159) · [第 9 条 · 义务与禁止](条文补录602.lean#L326) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L655) · [第 11 条 · 日数余量](条文补录003.lean#L34) · [第 13 条 · 期限余量](数值规则.lean#L1410) · [第 14 条 · 日数余量](条文补录003.lean#L51) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L866) · [第 18 条 · 条件许可行为](条文补录901.lean#L1338) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L1638) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1677) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L1690) |
| [辽宁省货物运输车辆超限超载治理条例](原文/辽宁省货物运输车辆超限超载治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1) | 36 | [第 2 条 · 地域和事项](条文补录302.lean#L1025) · [第 3 条 · 原则适用核对](条文补录3801.lean#L558) · [第 5 条 · 建立与健全事项](条文补录1602.lean#L77) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1547) · [第 7 条 · 条件义务](条文补录402.lean#L639) · [第 8 条 · 规定要求核对](条文补录1401.lean#L754) · [第 9 条 · 条件义务](条文补录402.lean#L652) · [第 10 条 · 分项义务](条文补录302.lean#L1042) · [第 11 条 · 禁止行为](条文补录003.lean#L69) · [第 12 条 · 及时办理](条文补录1201.lean#L1651) · [第 13 条 · 清单义务适用](条文补录2001.lean#L573) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 15 条 · 义务](行为规范004.lean#L410) · [第 16 条 · 义务](行为规范004.lean#L414) · [第 19 条 · 分句条件义务](条文补录602.lean#L339) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L780) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L793) · [第 22 条 · 条件义务](条文补录402.lean#L665) · [第 25 条 · 义务](行为规范004.lean#L418) · [第 27 条 · 义务](行为规范004.lean#L422) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L669) · [第 31 条 · 任一情形](条文补录003.lean#L86) · [第 32 条 · 任一情形](条文补录003.lean#L103) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1703) |
| [辽宁省边境沿海地区边防管理条例](原文/辽宁省边境沿海地区边防管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083) | 33 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L572) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L446) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L975) · [第 6 条 · 直接负责事项](条文补录801.lean#L1016) · [第 7 条 · 加强工作](条文补录1701.lean#L740) · [第 8 条 · 条件义务](条文补录402.lean#L678) · [第 11 条 · 须事先取得批准](条文补录1301.lean#L1339) · [第 12 条 · 义务](行为规范004.lean#L429) · [第 13 条 · 日数余量](条文补录003.lean#L118) · [第 16 条 · 阶段义务](条文补录501.lean#L1172) · [第 17 条 · 并列行为核对](条文补录2301.lean#L642) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1664) · [第 20 条 · 规定要求核对](条文补录1401.lean#L767) · [第 23 条 · 罚款区间](条文补录003.lean#L133) · [第 24 条 · 罚款区间](条文补录003.lean#L150) · [第 25 条 · 罚款区间](条文补录003.lean#L163) · [第 26 条 · 罚款区间](条文补录003.lean#L176) · [第 27 条 · 罚款区间](数值规则.lean#L1424) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1716) · [第 30 条 · 法律法规转致](条文补录1001.lean#L1729) · [第 33 条 · 施行日](条文补录003.lean#L193) |
| [辽宁省道路交通安全违法行为罚款执行标准规定](原文/辽宁省道路交通安全违法行为罚款执行标准规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055) | 52 | [第 2 条 · 地域和事项](条文补录302.lean#L1063) · [第 5 条 · 条件许可行为](条文补录901.lean#L1351) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 7 条 · 期限余量](数值规则.lean#L1437) · [第 8 条 · 任一情形](条文补录003.lean#L206) · [第 9 条 · 任一情形](条文补录003.lean#L222) · [第 10 条 · 任一情形](条文补录003.lean#L237) · [第 12 条 · 任一情形](条文补录003.lean#L255) · [第 13 条 · 任一情形](条文补录003.lean#L271) · [第 14 条 · 任一情形](条文补录003.lean#L287) · [第 15 条 · 任一情形](条文补录003.lean#L303) · [第 16 条 · 任一情形](条文补录003.lean#L321) · [第 17 条 · 任一情形](条文补录003.lean#L339) · [第 18 条 · 任一情形](条文补录003.lean#L357) · [第 19 条 · 任一情形](条文补录003.lean#L375) · [第 20 条 · 任一情形](条文补录003.lean#L394) · [第 23 条 · 任一情形](条文补录003.lean#L411) · [第 24 条 · 任一情形](条文补录003.lean#L429) · [第 25 条 · 列举情形之一](条文补录302.lean#L1079) · [第 26 条 · 任一情形](条文补录003.lean#L451) · [第 27 条 · 任一情形](条文补录003.lean#L473) · [第 28 条 · 任一情形](条文补录003.lean#L498) · [第 29 条 · 任一情形](条文补录003.lean#L517) |
| [辽宁省道路运输管理条例](原文/辽宁省道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514) | 51 | [第 5 条 · 义务](行为规范004.lean#L436) · [第 6 条 · 义务](行为规范004.lean#L440) · [第 7 条 · 条件下的两项义务](条文补录602.lean#L352) · [第 8 条 · 并列五项任务](条文补录1101.lean#L1560) · [第 9 条 · 义务](行为规范004.lean#L444) · [第 10 条 · 分句条件义务](条文补录602.lean#L365) · [第 11 条 · 义务](行为规范004.lean#L448) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 13 条 · 义务与禁止](条文补录602.lean#L378) · [第 14 条 · 义务](行为规范004.lean#L452) · [第 17 条 · 条件禁止](条文补录402.lean#L691) · [第 18 条 · 条件下的两项义务](条文补录602.lean#L391) · [第 19 条 · 条件义务](条文补录402.lean#L704) · [第 20 条 · 条件下的义务与禁止](条文补录602.lean#L404) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L727) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 26 条 · 义务](行为规范004.lean#L456) · [第 27 条 · 分项禁止](条文补录302.lean#L1107) · [第 30 条 · 义务](行为规范004.lean#L460) · [第 31 条 · 条件义务](条文补录402.lean#L717) · [第 32 条 · 分句条件义务](条文补录602.lean#L417) · [第 33 条 · 普遍禁止](条文补录701.lean#L729) · [第 34 条 · 分项禁止](条文补录302.lean#L1131) · [第 35 条 · 义务](行为规范004.lean#L464) · [第 37 条 · 义务](行为规范004.lean#L468) · [第 38 条 · 规划方案核对](条文补录1401.lean#L780) · [第 39 条 · 条件义务](条文补录402.lean#L730) · [第 40 条 · 义务](行为规范004.lean#L472) · [第 41 条 · 义务](行为规范004.lean#L476) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L684) · [第 43 条 · 两类引用要求核对](条文补录5201.lean#L732) · [第 45 条 · 义务](行为规范004.lean#L480) · [第 46 条 · 罚款区间](条文补录003.lean#L536) · [第 47 条 · 罚款区间](数值规则.lean#L1455) · [第 48 条 · 任一情形](条文补录003.lean#L553) · [第 49 条 · 日数余量](条文补录003.lean#L572) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L683) |
| [辽宁省邮政条例](原文/辽宁省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb) | 44 | [第 2 条 · 地域和事项](条文补录302.lean#L1150) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 4 条 · 单类引用要求核对](条文补录5201.lean#L747) · [第 5 条 · 职责分工事项](条文补录801.lean#L1031) · [第 6 条 · 义务](行为规范004.lean#L487) · [第 8 条 · 各级职责](条文补录701.lean#L742) · [第 9 条 · 义务](行为规范004.lean#L491) · [第 10 条 · 并列义务](条文补录402.lean#L743) · [第 11 条 · 禁止](行为规范004.lean#L495) · [第 12 条 · 义务](行为规范004.lean#L499) · [第 14 条 · 义务](行为规范004.lean#L503) · [第 15 条 · 日数余量](条文补录003.lean#L588) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L762) · [第 17 条 · 禁止行为](条文补录003.lean#L607) · [第 18 条 · 期限余量](数值规则.lean#L1470) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L1185) · [第 20 条 · 并列三项任务](条文补录1101.lean#L1573) · [第 21 条 · 两项禁止](条文补录602.lean#L430) · [第 23 条 · 义务](行为规范004.lean#L507) · [第 24 条 · 日数余量](条文补录003.lean#L625) · [第 25 条 · 禁止行为](条文补录003.lean#L638) · [第 26 条 · 签署事项核对](条文补录3001.lean#L259) · [第 27 条 · 数量下限](条文补录101.lean#L1697) · [第 28 条 · 符合要求核对](条文补录3801.lean#L586) · [第 29 条 · 数量下限](条文补录101.lean#L1709) · [第 30 条 · 先义务后禁止分句核对](条文补录4901.lean#L97) · [第 31 条 · 并列义务](条文补录402.lean#L756) · [第 32 条 · 阶段义务](条文补录501.lean#L1198) · [第 33 条 · 条件许可行为](条文补录901.lean#L1364) · [第 34 条 · 数量下限](条文补录101.lean#L1720) · [第 35 条 · 罚款区间](条文补录003.lean#L655) · [第 36 条 · 罚款区间](条文补录003.lean#L668) · [第 37 条 · 罚款区间](条文补录003.lean#L683) · [第 38 条 · 罚款区间](条文补录003.lean#L696) · [第 39 条 · 责令事项核对](条文补录2601.lean#L516) · [第 40 条 · 罚款区间](条文补录003.lean#L709) · [第 41 条 · 罚款上限](条文补录101.lean#L1732) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1742) |
| [辽宁省铁路安全管理条例](原文/辽宁省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362) | 39 | [第 2 条 · 地域和事项](条文补录302.lean#L1166) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L461) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L806) · [第 5 条 · 直接负责事项](条文补录801.lean#L1046) · [第 6 条 · 职责分工事项](条文补录801.lean#L1061) · [第 7 条 · 义务](行为规范004.lean#L514) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 9 条 · 加强工作](条文补录1701.lean#L753) · [第 10 条 · 周期办理](条文补录1201.lean#L1677) · [第 11 条 · 建立与健全事项](条文补录1602.lean#L90) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1586) · [第 13 条 · 义务](行为规范004.lean#L518) · [第 15 条 · 义务](行为规范004.lean#L522) · [第 17 条 · 规定要求核对](条文补录1401.lean#L793) · [第 20 条 · 及时办理](条文补录1201.lean#L1690) · [第 21 条 · 及时办理](条文补录1201.lean#L1703) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 26 条 · 条件义务](条文补录402.lean#L769) · [第 28 条 · 期限余量](数值规则.lean#L1484) · [第 29 条 · 条件义务](条文补录402.lean#L782) · [第 31 条 · 条件义务](条文补录402.lean#L795) · [第 32 条 · 义务](行为规范004.lean#L526) · [第 33 条 · 条件权利行使](条文补录901.lean#L1377) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L697) · [第 37 条 · 罚款区间](条文补录003.lean#L722) · [第 39 条 · 施行日](条文补录003.lean#L735) |
| [辽宁省防沙治沙条例](原文/辽宁省防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e) | 37 | [第 2 条 · 地域和事项](条文补录302.lean#L1182) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L103) · [第 5 条 · 义务](行为规范001.lean#L520) · [第 6 条 · 义务](行为规范001.lean#L524) · [第 7 条 · 义务](行为规范001.lean#L528) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L443) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L688) · [第 11 条 · 公告发布主体](条文补录2201.lean#L1221) · [第 13 条 · 条件义务](条文补录402.lean#L808) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 16 条 · 义务](行为规范001.lean#L532) · [第 17 条 · 义务](行为规范001.lean#L536) · [第 18 条 · 义务](行为规范001.lean#L540) · [第 19 条 · 义务](行为规范001.lean#L544) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 21 条 · 义务](行为规范001.lean#L548) · [第 22 条 · 明示途径核对](条文补录2701.lean#L701) · [第 23 条 · 条件禁止](条文补录402.lean#L821) · [第 24 条 · 组织实施事项](条文补录1701.lean#L766) · [第 25 条 · 义务](行为规范001.lean#L552) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L166) · [第 27 条 · 并列义务](条文补录402.lean#L834) · [第 29 条 · 义务](行为规范001.lean#L556) · [第 30 条 · 义务](行为规范001.lean#L560) · [第 31 条 · 义务](行为规范001.lean#L564) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L698) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L711) · [第 34 条 · 履职行为行政处分核对](条文补录3401.lean#L278) |
| [辽宁省防范和处置金融风险条例](原文/辽宁省防范和处置金融风险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4) | 30 | [第 2 条 · 地域和事项](条文补录302.lean#L1200) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L208) · [第 4 条 · 并列原则核对](条文补录1401.lean#L806) · [第 6 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 7 条 · 职责分工事项](条文补录801.lean#L1076) · [第 8 条 · 加强工作](条文补录1701.lean#L779) · [第 9 条 · 义务](行为规范004.lean#L533) · [第 10 条 · 义务](行为规范004.lean#L537) · [第 11 条 · 并列义务](条文补录402.lean#L847) · [第 12 条 · 义务](行为规范004.lean#L541) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L740) · [第 15 条 · 义务](行为规范004.lean#L545) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 17 条 · 义务](行为规范004.lean#L549) · [第 19 条 · 并列行为核对](条文补录2301.lean#L656) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L819) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1716) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L792) · [第 24 条 · 建立或设立事项](条文补录1602.lean#L116) · [第 25 条 · 条件许可行为](条文补录901.lean#L1390) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L725) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L222) · [第 30 条 · 施行日](条文补录003.lean#L748) |
| [辽宁省防震减灾条例](原文/辽宁省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4) | 40 | [第 2 条 · 地域和事项](条文补录302.lean#L1216) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L755) · [第 4 条 · 直接负责事项](条文补录801.lean#L1091) · [第 5 条 · 组织开展活动](条文补录1701.lean#L792) · [第 6 条 · 鼓励支持职责核对](条文补录2801.lean#L988) · [第 7 条 · 义务](行为规范004.lean#L556) · [第 8 条 · 并列行为核对](条文补录2301.lean#L670) · [第 9 条 · 组织职责核对](条文补录2801.lean#L1001) · [第 10 条 · 义务](行为规范004.lean#L560) · [第 11 条 · 义务](行为规范004.lean#L564) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L131) · [第 13 条 · 义务](行为规范004.lean#L568) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L180) · [第 16 条 · 加强工作](条文补录1701.lean#L805) · [第 17 条 · 普遍禁止](条文补录701.lean#L768) · [第 18 条 · 期限余量](数值规则.lean#L1498) · [第 19 条 · 义务](行为规范004.lean#L572) · [第 21 条 · 加强工作](条文补录1701.lean#L818) · [第 22 条 · 义务](行为规范004.lean#L576) · [第 23 条 · 义务](行为规范004.lean#L580) · [第 24 条 · 组织活动](条文补录1701.lean#L831) · [第 25 条 · 周期办理](条文补录1201.lean#L1729) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1599) · [第 27 条 · 并列四项任务](条文补录1101.lean#L1612) · [第 28 条 · 义务](行为规范004.lean#L584) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1625) · [第 31 条 · 并列三项任务](条文补录1101.lean#L1638) · [第 32 条 · 依规办理核对](条文补录3801.lean#L600) · [第 33 条 · 事后履责分支核对](条文补录3701.lean#L712) · [第 34 条 · 立即办理](条文补录1201.lean#L1742) · [第 35 条 · 及时办理](条文补录1201.lean#L1755) · [第 36 条 · 义务](行为规范004.lean#L588) · [第 37 条 · 阶段义务](条文补录501.lean#L1211) · [第 38 条 · 事后履责分支核对](条文补录3701.lean#L726) |
| [辽宁省非物质文化遗产条例](原文/辽宁省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c) | 35 | [第 2 条 · 地域和事项](条文补录302.lean#L1232) · [第 5 条 · 并列义务](条文补录402.lean#L860) · [第 6 条 · 直接负责事项](条文补录801.lean#L1106) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 9 条 · 分项义务](条文补录302.lean#L1248) · [第 10 条 · 条件许可行为](条文补录901.lean#L1403) · [第 11 条 · 条件义务](条文补录402.lean#L873) · [第 12 条 · 数量下限](条文补录101.lean#L1745) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L922) · [第 14 条 · 并列行为核对](条文补录2301.lean#L684) · [第 15 条 · 全部条件](条文补录003.lean#L761) · [第 16 条 · 逐项权利核对](条文补录4301.lean#L412) · [第 17 条 · 分项义务](条文补录302.lean#L1268) · [第 19 条 · 清单义务适用](条文补录2001.lean#L587) · [第 20 条 · 逐项权利核对](条文补录4301.lean#L428) · [第 21 条 · 数量下限](条文补录101.lean#L1758) · [第 22 条 · 条件许可行为](条文补录901.lean#L1416) · [第 23 条 · 会同办理](条文补录1201.lean#L1768) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L880) · [第 28 条 · 条件义务](条文补录402.lean#L886) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 30 条 · 明示途径核对](条文补录2701.lean#L714) · [第 31 条 · 明示途径核对](条文补录2701.lean#L727) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 34 条 · 列举行为行政处分核对](条文补录3401.lean#L292) · [第 35 条 · 施行日](条文补录003.lean#L780) |
| [辽宁省预算审查监督条例](原文/辽宁省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f) | 52 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L476) · [第 4 条 · 健全或完善事项](条文补录1602.lean#L129) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1651) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 8 条 · 如实提供](条文补录1201.lean#L1781) · [第 9 条 · 主体许可行为](条文补录901.lean#L1429) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1677) · [第 12 条 · 阶段义务](条文补录501.lean#L1224) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1690) · [第 15 条 · 日数余量](条文补录003.lean#L793) · [第 17 条 · 阶段义务](条文补录501.lean#L1237) · [第 18 条 · 清单义务适用](条文补录2001.lean#L601) · [第 19 条 · 分项义务](条文补录302.lean#L1291) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L894) · [第 21 条 · 日数余量](条文补录003.lean#L808) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L444) · [第 23 条 · 逐年办理](条文补录1201.lean#L1794) · [第 24 条 · 及时办理](条文补录1201.lean#L1807) · [第 25 条 · 说明与告知内容核对](条文补录3001.lean#L272) · [第 27 条 · 日数余量](条文补录003.lean#L822) · [第 28 条 · 清单义务适用](条文补录2001.lean#L615) · [第 29 条 · 分项义务](条文补录302.lean#L1315) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L740) · [第 31 条 · 清单义务适用](条文补录2001.lean#L629) · [第 32 条 · 日数余量](条文补录003.lean#L836) · [第 33 条 · 阶段义务](条文补录501.lean#L1250) · [第 34 条 · 分项义务](条文补录302.lean#L1337) · [第 35 条 · 期限余量](数值规则.lean#L1513) · [第 39 条 · 及时办理](条文补录1201.lean#L1820) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L740) · [第 41 条 · 并列行为核对](条文补录2301.lean#L698) · [第 43 条 · 可选申请及提议](条文补录3101.lean#L908) · [第 44 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 45 条 · 报告报送要求](条文补录2401.lean#L310) · [第 46 条 · 阶段义务](条文补录501.lean#L1263) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L739) · [第 48 条 · 法律法规转致](条文补录1001.lean#L1768) · [第 49 条 · 行动与明示依据核对](条文补录2501.lean#L832) · [第 50 条 · 及时办理](条文补录1202.lean#L13) · [第 52 条 · 施行日](条文补录003.lean#L850) |
| [辽宁省风景名胜保护管理暂行条例](原文/辽宁省风景名胜保护管理暂行条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9) | 23 | [第 3 条 · 依明示要求办理](条文补录1801.lean#L935) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 9 条 · 禁止](行为规范001.lean#L571) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L419) · [第 14 条 · 办理管理主体](条文补录2201.lean#L1234) |
| [辽宁省食品安全条例](原文/辽宁省食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec) | 86 | [第 2 条 · 地域和事项](条文补录302.lean#L1358) · [第 5 条 · 建立或设立事项](条文补录1602.lean#L142) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L781) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1703) · [第 8 条 · 义务](行为规范004.lean#L595) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L550) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1716) · [第 11 条 · 主体权利行使](条文补录901.lean#L1442) · [第 12 条 · 义务](行为规范004.lean#L599) · [第 13 条 · 数量下限](条文补录101.lean#L1774) · [第 14 条 · 义务](行为规范004.lean#L603) · [第 15 条 · 义务](行为规范004.lean#L607) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 18 条 · 义务](行为规范004.lean#L611) · [第 19 条 · 登记备案要求](条文补录2401.lean#L323) · [第 20 条 · 并列四项任务](条文补录1101.lean#L1729) · [第 21 条 · 工作日数余量](条文补录003.lean#L863) · [第 22 条 · 条件义务](条文补录402.lean#L899) · [第 23 条 · 条件义务](条文补录402.lean#L912) · [第 26 条 · 会同办理](条文补录1202.lean#L26) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L456) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L754) · [第 30 条 · 期限余量](数值规则.lean#L1527) · [第 31 条 · 分项义务](条文补录302.lean#L1374) · [第 32 条 · 分项义务](条文补录302.lean#L1399) · [第 33 条 · 分句条件义务](条文补录602.lean#L469) · [第 34 条 · 条件义务](条文补录402.lean#L925) · [第 35 条 · 义务](行为规范004.lean#L615) · [第 37 条 · 义务](行为规范004.lean#L619) · [第 38 条 · 条件义务](条文补录402.lean#L938) · [第 40 条 · 数量下限](条文补录101.lean#L1787) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 45 条 · 分句条件义务](条文补录602.lean#L482) · [第 50 条 · 义务](行为规范004.lean#L623) · [第 51 条 · 义务](行为规范004.lean#L627) · [第 54 条 · 立即办理](条文补录1202.lean#L39) · [第 55 条 · 条件义务](条文补录402.lean#L951) · [第 56 条 · 条件义务](条文补录402.lean#L964) · [第 57 条 · 制定文件](条文补录1602.lean#L155) · [第 58 条 · 义务](行为规范004.lean#L631) · [第 59 条 · 并列三项任务](条文补录1101.lean#L1742) · [第 60 条 · 加强工作](条文补录1701.lean#L844) · [第 61 条 · 并列两项任务](条文补录1101.lean#L1755) · [第 62 条 · 义务](行为规范004.lean#L635) · [第 64 条 · 加强工作力度核对](条文补录2801.lean#L1014) · [第 65 条 · 义务](行为规范004.lean#L639) · [第 66 条 · 立即办理](条文补录1202.lean#L52) · [第 67 条 · 条件义务](条文补录402.lean#L977) · [第 68 条 · 并列四项任务](条文补录1101.lean#L1768) · [第 69 条 · 义务](行为规范004.lean#L643) · [第 70 条 · 并列三项任务](条文补录1101.lean#L1781) · [第 71 条 · 罚款区间](条文补录003.lean#L877) · [第 72 条 · 罚款区间](条文补录003.lean#L890) · [第 73 条 · 责令事项核对](条文补录2601.lean#L530) · [第 74 条 · 罚款区间](条文补录003.lean#L903) · [第 75 条 · 罚款区间](条文补录003.lean#L919) · [第 76 条 · 罚款区间](条文补录003.lean#L933) · [第 78 条 · 罚款区间](条文补录003.lean#L948) · [第 82 条 · 罚款区间](条文补录003.lean#L966) · [第 83 条 · 列举行为择一核对](条文补录4201.lean#L753) · [第 86 条 · 施行日](条文补录003.lean#L979) |
| [辽宁省高速公路管理条例](原文/辽宁省高速公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf) | 39 | [第 3 条 · 并列原则核对](条文补录1401.lean#L819) · [第 4 条 · 直接负责事项](条文补录801.lean#L1121) · [第 5 条 · 义务](行为规范004.lean#L650) · [第 6 条 · 义务](行为规范004.lean#L654) · [第 7 条 · 阶段义务](条文补录501.lean#L1276) · [第 8 条 · 及时办理](条文补录1202.lean#L65) · [第 9 条 · 加强工作](条文补录1701.lean#L857) · [第 10 条 · 禁止行为](条文补录003.lean#L992) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L1289) · [第 16 条 · 标准规范核对](条文补录1401.lean#L832) · [第 18 条 · 分句条件义务](条文补录602.lean#L495) · [第 19 条 · 阶段义务](条文补录501.lean#L1302) · [第 22 条 · 阶段禁止](条文补录501.lean#L1315) · [第 23 条 · 条件义务](条文补录402.lean#L990) · [第 24 条 · 阶段义务](条文补录501.lean#L1328) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L845) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L460) · [第 31 条 · 任一情形](条文补录003.lean#L1013) · [第 36 条 · 条件许可行为](条文补录901.lean#L1455) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1781) |
| [辽宁省黑土地保护条例](原文/辽宁省黑土地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757) | 34 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L491) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L794) · [第 5 条 · 直接负责事项](条文补录801.lean#L1136) · [第 6 条 · 及时办理](条文补录1202.lean#L78) · [第 7 条 · 普遍禁止](条文补录701.lean#L807) · [第 8 条 · 并列四项任务](条文补录1101.lean#L1794) · [第 9 条 · 义务](行为规范004.lean#L661) · [第 10 条 · 义务](行为规范004.lean#L665) · [第 11 条 · 层级履行核对](条文补录4701.lean#L193) · [第 12 条 · 纳入或列入事项](条文补录1602.lean#L168) · [第 13 条 · 义务](行为规范004.lean#L669) · [第 14 条 · 义务](行为规范004.lean#L673) · [第 15 条 · 义务](行为规范004.lean#L677) · [第 16 条 · 组织职责核对](条文补录2801.lean#L1027) · [第 19 条 · 加强工作](条文补录1701.lean#L870) · [第 20 条 · 条件义务](条文补录402.lean#L1003) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1174) · [第 23 条 · 办理程度核对](条文补录2501.lean#L858) · [第 25 条 · 条件义务](条文补录402.lean#L1016) · [第 27 条 · 阶段义务](条文补录501.lean#L1341) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L922) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L767) · [第 30 条 · 倍数罚款](条文补录101.lean#L1799) · [第 31 条 · 罚款区间](条文补录003.lean#L1029) · [第 32 条 · 罚款区间](数值规则.lean#L1543) · [第 34 条 · 施行日](条文补录003.lean#L1043) |
| [辽宁省公共卫生应急管理条例](原文/辽宁省公共卫生应急管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0996b40120ba) | 待核 | — |
| [辽宁省契税具体适用税率的调整方案](原文/辽宁省契税具体适用税率的调整方案.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184eb97169551af) | 待核 | — |
| [辽宁省实施《中华人民共和国森林法》办法](原文/辽宁省实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08f795e025a) | 待核 | — |
| [辽宁省实施契税法授权事项的方案](原文/辽宁省实施契税法授权事项的方案.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c306822df2c2b) | 待核 | — |
| [辽宁省渔业管理条例](原文/辽宁省渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ae94b61631364) | 待核 | — |
| [辽宁省港口管理规定](原文/辽宁省港口管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225814401825da693da2d73) | 待核 | — |
| [辽宁省统计管理条例](原文/辽宁省统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae7e62059f5) | 待核 | — |
