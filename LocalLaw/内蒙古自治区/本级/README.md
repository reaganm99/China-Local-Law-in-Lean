# 内蒙古自治区地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **196 件**。其中 194 件合计 **9,234 条**，2 件条数待核。已开始 194 件，含 2750 条规则和 50 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [内蒙古自治区人口与计划生育条例](https://wjw.nmg.gov.cn/ztlm/dqzt/fzjs/flfg/dfflfg/202606/t20260602_2911192.html)

2022年1月7日第六次修正。

> 第三十条　依法办理结婚登记的夫妻增加婚假十五日；符合本条例规定生育子女的夫妻，女方除享受国家规定的产假外，生育第一、二个子女的增加产假六十日，生育第三个子女的增加产假九十日，并给予男方护理假二十五日；符合本条例规定生育子女的夫妻，在子女三周岁以前，每年给予双方各十日育儿假。
> 休假期间的工资、奖金、福利等待遇不变。

[第 30 条 · 第一款（增加产假） · 查看 Lean 形式化](内蒙古自治区人口与计划生育条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def extraDays (ordinal : Nat) : Option Nat :=
  if ordinal = 1 ∨ ordinal = 2 then some 60
  else if ordinal = 3 then some 90
  else none

theorem ninety_iff (ordinal : Nat) :
    extraDays ordinal = some 90 ↔ ordinal = 3 := by
  unfold extraDays
  split
  · simp <;> omega
  · split <;> simp <;> omega

example : extraDays 2 = some 60 ∧ extraDays 3 = some 90 := by decide
example : extraDays 4 = none := by decide
```

</details>

### [内蒙古自治区人民代表大会常务委员会任免工作办法](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2)

索引公布日 2025-09-30，施行日 2025-11-01。

> 第二十五条　撤职案应当写明撤职的对象和理由，并提供有关的材料。
> 撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
> 撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。

[第 25 条 · 撤职案的表决方式及通过票数 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤职案的表决方式及通过票数。表决采用无记名投票，赞成票应超过全体组成人员人数的一半。 -/
def removalVotePasses (secretBallot : Bool) (votesFor totalMembers : Nat) : Bool :=
  secretBallot && decide (totalMembers < 2 * votesFor)

theorem halfOfAllMembersDoesNotPassRemoval (votesFor : Nat) :
    removalVotePasses true votesFor (2 * votesFor) = false := by
  simp [removalVotePasses]

example : removalVotePasses true 6 10 = true := by decide
example : removalVotePasses false 6 10 = false := by decide
```

</details>

> 第三十一条　提请常务委员会任命的国家机关工作人员，在两次常务委员会会议上均未获通过的，不得再提请任命同一职务。

[第 31 条 · 同一职务的再次提请 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一职务的再次提请。国家机关工作人员的任命案在两次常委会会议上均未获通过后，禁止再提请任命同一职务。失败次数仅统计有关任命案在常委会会议上未获通过的次数。 -/
def renominationBarred (failures : Nat) (samePosition : Bool) : Bool :=
  decide (2 ≤ failures) && samePosition

theorem twoFailuresBarSamePosition (samePosition : Bool) :
    renominationBarred 2 samePosition = samePosition := by rfl

example : renominationBarred 2 true = true := by decide
example : renominationBarred 1 true = false := by decide
```

</details>

> 第三十七条　新的一届自治区人民政府领导人员依法选举产生后，自治区主席应当在两个月内提请常务委员会决定任命自治区人民政府秘书长、厅长、委员会主任等政府组成人员。凡未提请重新任命的人员，其职务自行终止，不再办理免职手续。

[第 37 条 · 新一届自治区政府领导人员依法选举产生后的提请 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新一届自治区政府领导人员依法选举产生后的提请。在该条适用的换届情形下，用自依法选举产生起的月数检查政府组成人员的提请日期，并对未提请重新任命者标记职务自行终止及无须办理免职手续。 -/
def newGovernmentNominationTimely (monthsElapsed : Nat) : Bool :=
  decide (monthsElapsed ≤ 2)

def originalOfficeEndsWithoutRemoval (renominated : Bool) : Bool :=
  !renominated

theorem noRenominationEndsOfficeWithoutRemoval :
    originalOfficeEndsWithoutRemoval false = true := by rfl

example : newGovernmentNominationTimely 2 = true := by decide
example : newGovernmentNominationTimely 3 = false := by decide
example : originalOfficeEndsWithoutRemoval true = false := by decide
```

</details>

### [内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373)

索引公布日 2023-07-31，施行日 2023-07-31。

> 第四条　盟工作委员会由主任、副主任和委员组成。
> 盟工作委员会的主任、副主任和委员由自治区人民代表大会常务委员会任免。
> 盟工作委员会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务。

[第 4 条 · 盟工作委员会组成人员任职限制 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 盟工作委员会组成人员任职限制。组成人员不得兼任行政、监察、审判或检察机关职务 -/
def memberOfficeCompatibility (administrative supervisory judicial procuratorial : Bool) :
    Bool :=
  !(administrative || supervisory || judicial || procuratorial)

theorem supervision_office_is_incompatible (administrative judicial procuratorial : Bool) :
    memberOfficeCompatibility administrative true judicial procuratorial = false := by
  simp [memberOfficeCompatibility]

example : memberOfficeCompatibility false false false false = true := by decide
example : memberOfficeCompatibility false false true false = false := by decide
```

</details>

> 第七条　盟工作委员会按照自治区人民代表大会常务委员会的工作计划和部署，结合本盟的具体情况，开展工作。
> 盟工作委员会每年至少向自治区人民代表大会常务委员会或者常务委员会主任会议汇报一次工作。

[第 7 条 · 盟工作委员会年度汇报 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 盟工作委员会年度汇报。每年至少向自治区人大常委会或其主任会议汇报一次 -/
def annualReportsSufficient (standingCommittee directorsMeeting : Nat) : Bool :=
  1 ≤ standingCommittee + directorsMeeting

theorem directors_meeting_report_when_no_standing_committee_report (directorsMeeting : Nat)
    (h : annualReportsSufficient 0 directorsMeeting = true) : 1 ≤ directorsMeeting := by
  simpa [annualReportsSufficient] using h

example : annualReportsSufficient 0 1 = true := by decide
example : annualReportsSufficient 0 0 = false := by decide
```

</details>

> 第十一条　盟工作委员会会议由主任召集，主任也可以委托副主任召集。盟工作委员会会议一般每季度至少召开一次。
> 属于盟工作委员会职责范围内的重大问题，由盟工作委员会会议讨论决定。

[第 11 条 · 盟工作委员会会议召集及通常频次 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 盟工作委员会会议召集及通常频次。主任可直接召集或委托副主任召集，通常每季至少召开一次 -/
def quarterlyMeetingOrdinaryRequirements (directorConvenes deputyConvenes
    delegated : Bool) (meetings : Nat) : Bool :=
  (directorConvenes || (deputyConvenes && delegated)) && (1 ≤ meetings)

theorem meeting_count_does_not_replace_authorized_convocation (meetings : Nat) :
    quarterlyMeetingOrdinaryRequirements false true false meetings = false := by
  simp [quarterlyMeetingOrdinaryRequirements]

example : quarterlyMeetingOrdinaryRequirements false true true 1 = true := by decide
example : quarterlyMeetingOrdinaryRequirements true false false 0 = false := by decide
```

</details>

### [内蒙古自治区人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b)

索引公布日 2023-07-31，施行日 2023-07-31。

> 第六条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
> 常务委员会举行会议的时候，常务委员会组成人员应当出席会议；因病或者其他特殊原因不能出席的，通过常委会办公厅向常务委员会主任书面请假。
> 常务委员会办公厅应当向常务委员会主任报告常务委员会组成人员出席会议的情况和缺席的原因。
> 遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。

[第 6 条 · 常委会会议出席人数门槛 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议出席人数门槛。出席人数须超过全体组成人员的一半。 -/
def hasQuorum (members present : Nat) : Bool :=
  decide (members < 2 * present)

theorem exact_half_fails_quorum (present : Nat) :
    hasQuorum (2 * present) present = false := by
  simp [hasQuorum]

example : hasQuorum 10 6 = true := by decide
example : hasQuorum 10 5 = false := by decide
```

</details>

> 第十六条　向自治区人民代表大会常务委员会提出的议案，应当在常务委员会会议举行三十日前，送交常务委员会办公厅。
> 临时召集的常务委员会会议不适用前款规定。
> 向常务委员会提出议案，应当同时提出议案文本和说明。

[第 16 条 · 提交议案的期限与附送材料 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会议事规则.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提交议案的期限与附送材料。常规会议议案须至少提前三十日送交办公厅，临时召集会议免适用该期限，两种会议均须同时提出议案文本和说明。 -/
def meetsSubmissionRequirements (temporary : Bool) (daysAhead : Nat)
    (textProvided explanationProvided : Bool) : Bool :=
  (temporary || decide (30 ≤ daysAhead)) && textProvided && explanationProvided

theorem temporary_meeting_still_requires_documents (daysAhead : Nat)
    (textProvided explanationProvided : Bool) :
    meetsSubmissionRequirements true daysAhead textProvided explanationProvided =
      (textProvided && explanationProvided) := by
  rfl

example : meetsSubmissionRequirements false 30 true true = true := by decide
example : meetsSubmissionRequirements false 29 true true = false := by decide
example : meetsSubmissionRequirements true 0 true false = false := by decide
```

</details>

> 第二十三条　主任会议或者五分之一以上的常务委员会组成人员书面联名，可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，由全体会议决定。
> 调查委员会的主任委员、副主任委员和委员由主任会议在常务委员会组成人员和其他代表中提名，提请全体会议通过。调查委员会可以聘请有关专家参加调查工作。
> 调查委员会应当向常务委员会提出调查报告，常务委员会根据调查委员会的报告，可以作出相应的决议、决定，由有关机关执行。

[第 23 条 · 提议组织关于特定问题的调查委员会 · 查看 Lean 形式化](内蒙古自治区人民代表大会常务委员会议事规则.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提议组织关于特定问题的调查委员会。主任会议可以提出，常委会组成人员书面联名须达到全体五分之一以上，组织调查委员会由全体会议决定。 -/
def canProposeInquiry (fromChairsMeeting inWriting : Bool)
    (members signers : Nat) : Bool :=
  fromChairsMeeting || (inWriting && decide (members ≤ 5 * signers))

theorem member_proposal_requires_writing (members signers : Nat) :
    canProposeInquiry false false members signers = false := by
  rfl

example : canProposeInquiry false true 25 5 = true := by decide
example : canProposeInquiry false true 26 5 = false := by decide
example : canProposeInquiry true false 25 0 = true := by decide
```

</details>

### [内蒙古自治区旗县级人民代表大会常务委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第二十八条　常务委员会会议必须有全体组成人员过半数出席，始得举行。

[第 28 条 · 常务委员会会议出席门槛 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会会议出席门槛。举行会议要求出席人数超过全体组成人员的一半。 -/
def hasMeetingQuorum (total attending : Nat) : Bool :=
  decide (total < 2 * attending)

theorem exactlyHalfInsufficient (attending : Nat) :
    hasMeetingQuorum (2 * attending) attending = false := by simp [hasMeetingQuorum]

example : hasMeetingQuorum 11 6 = true := by decide
example : hasMeetingQuorum 10 5 = false := by decide
```

</details>

> 第二十九条　常务委员会会议议程草案，由主任会议拟定，提交常务委员会全体会议通过。
> 常务委员会举行会议，应当在会议举行十五日前，将开会日期、建议会议议程草案通知常务委员会组成人员和有关机关，对重大问题要组织常务委员会组成人员或者办事机构进行调查研究，做好会议准备工作。

[第 29 条 · 会议议程和会前准备 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议议程和会前准备。要求主任会议拟定议程草案，由全体会议通过，至少提前十五天向规定对象通知日期及议程草案。重大问题还需组织调查研究。 -/
def meetingPreparationReady (daysBefore : Nat)
    (draftByChairMeeting approvedByPlenary notifiedMembersAndOrgans
      dateIncluded draftIncluded majorIssue researchOrganized : Bool) : Bool :=
  decide (15 ≤ daysBefore) && draftByChairMeeting && approvedByPlenary &&
    notifiedMembersAndOrgans && dateIncluded && draftIncluded &&
    (!majorIssue || researchOrganized)

theorem majorIssueRequiresResearch (days : Nat) (a b c d e : Bool) :
    meetingPreparationReady days a b c d e true false = false := by
  simp [meetingPreparationReady]

example : meetingPreparationReady 15 true true true true true true true = true := by decide
example : meetingPreparationReady 14 true true true true true false false = false := by decide
example : meetingPreparationReady 15 true true true true false false false = false := by decide
```

</details>

> 第三十四条　主任会议或者五分之一以上的常务委员会组成人员书面联名，可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，由全体会议决定。
> 调查委员会由主任委员、副主任委员和委员组成，由主任会议在常务委员会组成人员和其他代表中提名，提请全体会议通过。
> 调查委员会应当向本级人民代表大会常务委员会提出调查报告。常务委员会根据调查委员会的报告，可以作出相应的决议。

[第 34 条 · 特定问题调查委员会提议和决定 · 查看 Lean 形式化](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定问题调查委员会提议和决定。主任会议或五分之一以上常务委员会组成人员书面联名可以提议组织调查委员会，再由全体会议决定。 -/
def investigationCommitteeMayOrganize (total signers : Nat)
    (chairMeetingProposal writtenJointSignature plenaryDecision : Bool) : Bool :=
  (chairMeetingProposal || (writtenJointSignature && decide (total ≤ 5 * signers))) &&
    plenaryDecision

theorem memberProposalRequiresWrittenJointSignature (total signers : Nat) (decision : Bool) :
    investigationCommitteeMayOrganize total signers false false decision = false := by
  simp [investigationCommitteeMayOrganize]

example : investigationCommitteeMayOrganize 20 4 false true true = true := by decide
example : investigationCommitteeMayOrganize 21 4 false true true = false := by decide
example : investigationCommitteeMayOrganize 20 0 true false false = false := by decide
```

</details>

### [内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第六条　苏木、乡、民族乡、镇人民代表大会会议必须有三分之二以上的代表出席，始得举行。

[第 6 条 · 人民代表大会会议的出席门槛 · 查看 Lean 形式化](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民代表大会会议的出席门槛。全体代表的三分之二以上出席才达到开会门槛。 -/
def townshipMeetingQuorum (present total : Nat) : Prop :=
  2 * total ≤ 3 * present

theorem fullAttendanceMeetsQuorum (total : Nat) :
    townshipMeetingQuorum total total := by
  unfold townshipMeetingQuorum
  omega

example : townshipMeetingQuorum 20 30 := by unfold townshipMeetingQuorum; decide
example : ¬ townshipMeetingQuorum 19 30 := by unfold townshipMeetingQuorum; decide
```

</details>

> 第十九条　苏木、乡、民族乡、镇人民代表大会设主席，并可以设副主席一至二人。主席、副主席由本级人民代表大会从代表中选出，任期同本级人民代表大会每届任期相同。
> 苏木、乡、民族乡、镇人民代表大会主席、副主席不得担任国家行政机关的职务；如果担任国家行政机关的职务，必须向本级人民代表大会辞去主席、副主席的职务。

[第 19 条 · 可设置的副主席人数 · 查看 Lean 形式化](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可设置的副主席人数。可以设置副主席一至二人，也可以不设。 -/
def deputyChairCountAllowed (count : Nat) : Prop :=
  count ≤ 2

theorem threeDeputyChairsExceedLimit : ¬ deputyChairCountAllowed 3 := by unfold deputyChairCountAllowed; decide

example : deputyChairCountAllowed 0 := by unfold deputyChairCountAllowed; decide
example : deputyChairCountAllowed 2 := by unfold deputyChairCountAllowed; decide
example : ¬ deputyChairCountAllowed 4 := by unfold deputyChairCountAllowed; decide
```

</details>

> 第二十三条　苏木、乡、民族乡、镇人民代表大会举行会议的时候，主席团或者五分之一以上代表联名，可以提出对人民代表大会主席、副主席，苏木达、副苏木达，乡长、副乡长，镇长、副镇长的罢免案，由主席团提请大会审议。罢免案应当写明罢免理由。
> 被提出罢免的人员有权在主席团会议或者大会全体会议上提出申辩意见，或者书面提出申辩意见。在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发会议。

[第 23 条 · 罢免案提出者和理由要求 · 查看 Lean 形式化](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罢免案提出者和理由要求。举行会议期间，由主席团或五分之一以上代表联名提出罢免案，案文应写明罢免理由。 -/
def removalMotionMeetsRequirements (meetingInSession byPresidium reasonsStated : Bool)
    (signers total : Nat) : Bool :=
  reasonsStated && meetingInSession && (byPresidium || decide (total ≤ 5 * signers))

theorem removalMotionNeedsReasons
    (meetingInSession byPresidium : Bool) (signers total : Nat) :
    removalMotionMeetsRequirements meetingInSession byPresidium false signers total = false := by
  rfl

example : removalMotionMeetsRequirements true false true 8 40 = true := by decide
example : removalMotionMeetsRequirements true false true 7 40 = false := by decide
example : removalMotionMeetsRequirements false true true 0 40 = false := by decide
```

</details>

### [内蒙古自治区规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10cb77f9e)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第二条　自治区人民政府、设区的市人民政府制定的规章，对违反行政管理秩序的行为设定罚款的，适用本规定。

[第 2 条 · 第二条规定的适用入口 · 查看 Lean 形式化](内蒙古自治区规章设定罚款限额规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条规定的适用入口。自治区人民政府或者设区的市人民政府制定的规章对违反行政管理秩序的行为设定罚款时，满足本条适用入口。第四条另规定排除情形。 -/
inductive RuleMaker where
  | autonomousRegion | districtCity | other
  deriving DecidableEq

def entersScope (maker : RuleMaker) (setsFineForOrderViolation : Bool) : Bool :=
  decide (maker = .autonomousRegion ∨ maker = .districtCity) && setsFineForOrderViolation

theorem districtCityRuleEntersScope : entersScope .districtCity true = true := by decide

example : entersScope .autonomousRegion true = true := by decide
example : entersScope .districtCity false = false := by decide
example : entersScope .other true = false := by decide
```

</details>

> 第三条　尚未制定法律、法规，因行政管理迫切需要依法先以政府规章设定罚款的，设定的罚款数额最高不得超过10万元，且不得超过法律、法规对相似违法行为的罚款数额；涉及公民生命健康安全、金融安全、生态环境保护、历史文化保护、有限自然资源开发利用、矿山企业安全生产且有危害后果的，设定的罚款数额最高不得超过20万元。

[第 3 条 · 第三条设定罚款的数额上限 · 查看 Lean 形式化](内蒙古自治区规章设定罚款限额规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条设定罚款的数额上限。以尚未制定适用法律、法规且因行政管理迫切需要依法先以政府规章设定罚款为前提。一般情形受十万元和已确认相似行为罚款额双重约束。列举领域且有危害后果时，本模型只校验二十万元的绝对上限。金额按整元计。 -/
inductive ListedField where
  | lifeAndHealth | financialSafety | ecologicalProtection | historicalCulture
  | limitedNaturalResources | miningProductionSafety

def absoluteFineCap (listedField : Option ListedField) (harmOccurred : Bool) : Nat :=
  if listedField.isSome && harmOccurred then 200000 else 100000

def withinOrdinaryFineBounds (amount : Nat) (comparableLimit : Option Nat) : Bool :=
  decide (amount ≤ absoluteFineCap none false) &&
    (comparableLimit.map (fun limit => decide (amount ≤ limit))).getD true

theorem ordinaryFineFailsLowerComparableLimit (amount limit : Nat) (h : limit < amount) :
    withinOrdinaryFineBounds amount (some limit) = false := by
  simp [withinOrdinaryFineBounds, Nat.not_le.mpr h]

example : withinOrdinaryFineBounds 100000 (some 100000) = true := by decide
example : withinOrdinaryFineBounds 100000 (some 99999) = false := by decide
example : withinOrdinaryFineBounds 100001 none = false := by decide
example : absoluteFineCap (some .ecologicalProtection) true = 200000 := by decide
example : absoluteFineCap (some .ecologicalProtection) false = 100000 := by decide
example : absoluteFineCap none true = 100000 := by decide
```

</details>

> 第四条　法律、法规已经设定了罚款，规章需要在其范围内作具体规定的，不适用本规定。

[第 4 条 · 第四条既有上位罚款的适用排除 · 查看 Lean 形式化](内蒙古自治区规章设定罚款限额规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条既有上位罚款的适用排除。法律、法规已经设定罚款时，规章在其范围内作具体规定的情形排除适用本规定。 -/
def appliesAfterExistingFineException
    (maker : RuleMaker) (setsFineForOrderViolation existingFine detailsWithinExistingScope : Bool) :
    Bool :=
  entersScope maker setsFineForOrderViolation && !(existingFine && detailsWithinExistingScope)

theorem existingFineExcludesOtherwiseInScope (maker : RuleMaker) (setsFine : Bool) :
    appliesAfterExistingFineException maker setsFine true true = false := by
  simp [appliesAfterExistingFineException]

example : appliesAfterExistingFineException .autonomousRegion true true true = false := by decide
example : appliesAfterExistingFineException .districtCity true false false = true := by decide
example : appliesAfterExistingFineException .other true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [内蒙古自治区人口与计划生育条例](原文/内蒙古自治区人口与计划生育条例.md) | [法源](https://wjw.nmg.gov.cn/ztlm/dqzt/fzjs/flfg/dfflfg/202606/t20260602_2911192.html) | 42 | [30](内蒙古自治区人口与计划生育条例.lean#L16) |
| [内蒙古自治区人民代表大会常务委员会任免工作办法](原文/内蒙古自治区人民代表大会常务委员会任免工作办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2) | 38 | [25](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L11) · [31](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L28) · [37](内蒙古自治区人民代表大会常务委员会任免工作办法.lean#L42) |
| [内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例](原文/内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373) | 23 | [4](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L11) · [7](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L29) · [第 8 条 · 分项义务](条文补录301.lean#L55) · [11](内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例.lean#L45) |
| [内蒙古自治区人民代表大会常务委员会议事规则](原文/内蒙古自治区人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b) | 43 | [6](内蒙古自治区人民代表大会常务委员会议事规则.lean#L11) · [16](内蒙古自治区人民代表大会常务委员会议事规则.lean#L29) · [23](内蒙古自治区人民代表大会常务委员会议事规则.lean#L50) |
| [内蒙古自治区旗县级人民代表大会常务委员会工作条例](原文/内蒙古自治区旗县级人民代表大会常务委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523) | 58 | [28](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L11) · [29](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L25) · [34](内蒙古自治区旗县级人民代表大会常务委员会工作条例.lean#L46) |
| [内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例](原文/内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537) | 24 | [6](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L11) · [19](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L27) · [23](内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例.lean#L42) |
| [内蒙古自治区规章设定罚款限额规定](原文/内蒙古自治区规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10cb77f9e) | 5 | [2](内蒙古自治区规章设定罚款限额规定.lean#L11) · [3](内蒙古自治区规章设定罚款限额规定.lean#L29) · [4](内蒙古自治区规章设定罚款限额规定.lean#L56) |
| [内蒙古自治区专利促进与保护条例](原文/内蒙古自治区专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4) | 52 | [第 4 条 · 义务](行为规范002.lean#L678) · [第 6 条 · 义务](行为规范002.lean#L682) · [第 7 条 · 义务](行为规范002.lean#L686) · [第 8 条 · 义务](行为规范002.lean#L690) · [第 9 条 · 义务](行为规范002.lean#L694) · [第 10 条 · 义务](行为规范002.lean#L698) · [第 11 条 · 义务](行为规范002.lean#L702) · [第 13 条 · 义务](行为规范002.lean#L706) · [第 15 条 · 义务](行为规范002.lean#L710) · [第 17 条 · 义务](行为规范002.lean#L714) · [第 18 条 · 义务](行为规范002.lean#L718) · [第 24 条 · 义务](行为规范002.lean#L722) · [第 29 条 · 义务](行为规范002.lean#L726) · [第 30 条 · 义务](行为规范002.lean#L730) · [第 31 条 · 期限余量](数值规则.lean#L11) · [第 32 条 · 义务](行为规范002.lean#L734) · [第 38 条 · 义务](行为规范002.lean#L738) · [第 39 条 · 义务](行为规范002.lean#L742) · [第 40 条 · 义务](行为规范002.lean#L746) · [第 41 条 · 列举情形之一](条文补录301.lean#L14) · [第 42 条 · 义务](行为规范002.lean#L750) · [第 43 条 · 义务](行为规范002.lean#L754) · [第 44 条 · 义务](行为规范002.lean#L758) · [第 47 条 · 罚款区间](条文补录001.lean#L14) · [第 48 条 · 罚款区间](条文补录001.lean#L27) · [第 49 条 · 罚款区间](条文补录001.lean#L40) · [第 50 条 · 罚款区间](条文补录001.lean#L53) · [第 52 条 · 施行日](条文补录001.lean#L66) |
| [内蒙古自治区中医药条例](原文/内蒙古自治区中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d) | 58 | [第 5 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 义务](行为规范001.lean#L24) · [第 13 条 · 义务](行为规范001.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L32) · [第 17 条 · 义务](行为规范001.lean#L36) · [第 18 条 · 义务](行为规范001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L44) · [第 24 条 · 义务](行为规范001.lean#L48) · [第 26 条 · 义务](行为规范001.lean#L52) · [第 33 条 · 义务](行为规范001.lean#L56) · [第 35 条 · 义务](行为规范001.lean#L60) · [第 36 条 · 义务](行为规范001.lean#L64) · [第 43 条 · 义务](行为规范001.lean#L68) · [第 44 条 · 义务](行为规范001.lean#L72) · [第 46 条 · 义务](行为规范001.lean#L76) · [第 47 条 · 义务](行为规范001.lean#L80) · [第 52 条 · 义务](行为规范001.lean#L84) · [第 53 条 · 义务](行为规范001.lean#L88) · [第 54 条 · 义务](行为规范001.lean#L92) |
| [内蒙古自治区中小企业促进条例](原文/内蒙古自治区中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2) | 57 | [第 3 条 · 义务](行为规范001.lean#L99) · [第 4 条 · 义务](行为规范001.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L107) · [第 8 条 · 义务](行为规范001.lean#L111) · [第 13 条 · 义务](行为规范001.lean#L115) · [第 14 条 · 义务](行为规范001.lean#L119) · [第 15 条 · 义务](行为规范001.lean#L123) · [第 16 条 · 义务](行为规范001.lean#L127) · [第 22 条 · 义务](行为规范001.lean#L131) · [第 23 条 · 义务](行为规范001.lean#L135) · [第 24 条 · 义务](行为规范001.lean#L139) · [第 27 条 · 义务](行为规范001.lean#L143) · [第 29 条 · 义务](行为规范001.lean#L147) · [第 30 条 · 义务](行为规范001.lean#L151) · [第 31 条 · 义务](行为规范001.lean#L155) · [第 33 条 · 义务](行为规范001.lean#L159) · [第 34 条 · 义务](行为规范001.lean#L163) · [第 35 条 · 义务](行为规范001.lean#L167) · [第 37 条 · 义务](行为规范001.lean#L171) · [第 40 条 · 义务](行为规范001.lean#L175) · [第 41 条 · 义务](行为规范001.lean#L179) · [第 42 条 · 义务](行为规范001.lean#L183) · [第 43 条 · 义务](行为规范001.lean#L187) · [第 44 条 · 义务](行为规范001.lean#L191) · [第 46 条 · 义务](行为规范001.lean#L195) · [第 47 条 · 义务](行为规范001.lean#L199) · [第 53 条 · 义务](行为规范001.lean#L203) · [第 55 条 · 义务](行为规范001.lean#L207) |
| [内蒙古自治区义务植树条例](原文/内蒙古自治区义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1) | 23 | [第 3 条 · 年满周岁](条文补录101.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L214) · [第 13 条 · 义务](行为规范001.lean#L218) |
| [内蒙古自治区乌兰牧骑条例](原文/内蒙古自治区乌兰牧骑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8) | 26 | [第 6 条 · 义务](行为规范001.lean#L225) · [第 12 条 · 义务](行为规范001.lean#L229) · [第 13 条 · 义务](行为规范001.lean#L233) · [第 15 条 · 义务](行为规范001.lean#L237) · [第 16 条 · 义务](行为规范001.lean#L241) · [第 18 条 · 义务](行为规范001.lean#L245) · [第 20 条 · 义务](行为规范001.lean#L249) · [第 21 条 · 义务](行为规范001.lean#L253) |
| [内蒙古自治区乌海市及周边地区大气污染防治条例](原文/内蒙古自治区乌海市及周边地区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225) | 39 | [第 6 条 · 义务](行为规范002.lean#L765) · [第 8 条 · 义务](行为规范002.lean#L769) · [第 12 条 · 义务](行为规范002.lean#L773) · [第 16 条 · 义务](行为规范002.lean#L777) · [第 20 条 · 义务](行为规范002.lean#L781) · [第 29 条 · 义务](行为规范002.lean#L785) · [第 30 条 · 义务](行为规范002.lean#L789) · [第 31 条 · 义务](行为规范002.lean#L793) · [第 32 条 · 义务](行为规范002.lean#L797) · [第 34 条 · 罚款区间](数值规则.lean#L25) · [第 35 条 · 罚款区间](条文补录001.lean#L79) · [第 36 条 · 罚款区间](条文补录001.lean#L92) · [第 37 条 · 罚款区间](条文补录001.lean#L107) |
| [内蒙古自治区人工影响天气管理条例](原文/内蒙古自治区人工影响天气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0) | 37 | [第 4 条 · 义务](行为规范002.lean#L804) · [第 5 条 · 义务](行为规范002.lean#L808) · [第 8 条 · 义务](行为规范002.lean#L812) · [第 9 条 · 义务](行为规范002.lean#L816) · [第 13 条 · 义务](行为规范002.lean#L820) · [第 15 条 · 义务](行为规范002.lean#L824) · [第 23 条 · 义务](行为规范002.lean#L828) · [第 24 条 · 义务](行为规范002.lean#L832) · [第 25 条 · 义务](行为规范002.lean#L836) · [第 30 条 · 期限余量](数值规则.lean#L38) · [第 32 条 · 分项禁止](条文补录301.lean#L36) · [第 35 条 · 罚款上限](条文补录101.lean#L27) |
| [内蒙古自治区人才发展促进条例](原文/内蒙古自治区人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2) | 69 | [第 6 条 · 义务](行为规范002.lean#L843) · [第 13 条 · 义务](行为规范002.lean#L847) · [第 16 条 · 义务](行为规范002.lean#L851) · [第 18 条 · 义务](行为规范002.lean#L855) · [第 19 条 · 义务](行为规范002.lean#L859) · [第 20 条 · 义务](行为规范002.lean#L863) · [第 21 条 · 义务](行为规范002.lean#L867) · [第 22 条 · 义务](行为规范002.lean#L871) · [第 23 条 · 义务](行为规范002.lean#L875) · [第 25 条 · 义务](行为规范002.lean#L879) · [第 26 条 · 义务](行为规范002.lean#L883) · [第 28 条 · 义务](行为规范002.lean#L887) · [第 29 条 · 义务](行为规范002.lean#L891) · [第 30 条 · 义务](行为规范002.lean#L895) · [第 31 条 · 义务](行为规范002.lean#L899) · [第 32 条 · 义务](行为规范002.lean#L903) · [第 33 条 · 义务](行为规范002.lean#L907) · [第 40 条 · 义务](行为规范002.lean#L911) · [第 43 条 · 义务](行为规范002.lean#L915) · [第 44 条 · 义务](行为规范002.lean#L919) · [第 45 条 · 义务](行为规范002.lean#L923) · [第 46 条 · 义务](行为规范002.lean#L927) · [第 47 条 · 义务](行为规范002.lean#L931) · [第 48 条 · 义务](行为规范002.lean#L935) · [第 49 条 · 义务](行为规范002.lean#L939) · [第 53 条 · 义务](行为规范002.lean#L943) · [第 54 条 · 义务](行为规范002.lean#L947) · [第 57 条 · 义务](行为规范002.lean#L951) · [第 58 条 · 义务](行为规范002.lean#L955) · [第 59 条 · 义务](行为规范002.lean#L959) · [第 61 条 · 义务](行为规范002.lean#L963) · [第 63 条 · 义务](行为规范002.lean#L967) · [第 64 条 · 义务](行为规范002.lean#L971) · [第 69 条 · 施行日](条文补录001.lean#L122) |
| [内蒙古自治区人民代表大会代表建议、批评和意见处理办法](原文/内蒙古自治区人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f) | 44 | [第 9 条 · 义务](行为规范002.lean#L978) · [第 10 条 · 比例下限](条文补录101.lean#L38) · [第 17 条 · 期限余量](数值规则.lean#L51) · [第 18 条 · 义务](行为规范002.lean#L982) · [第 20 条 · 义务](行为规范002.lean#L986) · [第 22 条 · 义务](行为规范002.lean#L990) · [第 27 条 · 义务](行为规范002.lean#L994) · [第 35 条 · 义务](行为规范002.lean#L998) |
| [内蒙古自治区人民代表大会代表视察办法](原文/内蒙古自治区人民代表大会代表视察办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb) | 19 | [第 14 条 · 义务](行为规范001.lean#L260) · [第 16 条 · 义务](行为规范001.lean#L264) |
| [内蒙古自治区人民代表大会代表议案处理办法](原文/内蒙古自治区人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef) | 39 | [第 5 条 · 全部条件](条文补录001.lean#L135) · [第 10 条 · 义务](行为规范002.lean#L1005) · [第 12 条 · 过半数](条文补录101.lean#L53) · [第 18 条 · 比例下限](条文补录101.lean#L67) · [第 20 条 · 义务](行为规范002.lean#L1009) |
| [内蒙古自治区人民代表大会及其常务委员会立法条例](原文/内蒙古自治区人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7) | 87 | [第 6 条 · 义务](行为规范002.lean#L1016) · [第 7 条 · 义务](行为规范002.lean#L1020) · [第 26 条 · 过半数](条文补录101.lean#L81) · [第 41 条 · 数量下限](条文补录101.lean#L94) · [第 46 条 · 过半数](条文补录101.lean#L105) · [第 59 条 · 过半数](条文补录101.lean#L121) · [第 61 条 · 期限余量](数值规则.lean#L64) · [第 69 条 · 过半数](条文补录101.lean#L134) · [第 76 条 · 义务](行为规范002.lean#L1024) · [第 79 条 · 日数余量](条文补录001.lean#L151) |
| [内蒙古自治区人民代表大会常务委员会工作条例](原文/内蒙古自治区人民代表大会常务委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852) | 53 | [第 24 条 · 过半数](条文补录101.lean#L147) · [第 31 条 · 过半数](条文补录101.lean#L162) · [第 49 条 · 义务](行为规范001.lean#L271) · [第 51 条 · 义务](行为规范001.lean#L275) · [第 52 条 · 义务](行为规范001.lean#L279) |
| [内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定](原文/内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326) | 22 | [第 12 条 · 义务](行为规范001.lean#L286) · [第 13 条 · 义务](行为规范001.lean#L290) · [第 18 条 · 义务](行为规范001.lean#L294) |
| [内蒙古自治区人民代表大会常务委员会询问和质询的规定](原文/内蒙古自治区人民代表大会常务委员会询问和质询的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267) | 20 | [第 4 条 · 义务](行为规范001.lean#L301) |
| [内蒙古自治区人民代表大会议事规则](原文/内蒙古自治区人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1) | 79 | [第 6 条 · 比例下限](条文补录101.lean#L175) · [第 15 条 · 过半数](条文补录101.lean#L188) · [第 16 条 · 过半数](条文补录101.lean#L202) · [第 46 条 · 数量下限](条文补录101.lean#L216) · [第 64 条 · 数量上限](条文补录101.lean#L229) · [第 70 条 · 义务](行为规范001.lean#L308) · [第 73 条 · 过半数](条文补录101.lean#L240) |
| [内蒙古自治区价格监督检查条例](原文/内蒙古自治区价格监督检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115) | 18 | [第 5 条 · 义务](行为规范002.lean#L1031) · [第 6 条 · 义务](行为规范002.lean#L1035) · [第 8 条 · 任一情形](条文补录001.lean#L164) · [第 10 条 · 数量下限](条文补录101.lean#L255) · [第 13 条 · 义务](行为规范002.lean#L1039) · [第 15 条 · 义务](行为规范002.lean#L1043) |
| [内蒙古自治区企业国有资产监督管理条例](原文/内蒙古自治区企业国有资产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357) | 50 | [第 5 条 · 义务](行为规范001.lean#L315) · [第 6 条 · 义务](行为规范001.lean#L319) · [第 10 条 · 义务](行为规范001.lean#L323) · [第 12 条 · 义务](行为规范001.lean#L327) · [第 13 条 · 义务](行为规范001.lean#L331) · [第 17 条 · 义务](行为规范001.lean#L335) · [第 23 条 · 义务](行为规范001.lean#L339) · [第 28 条 · 义务](行为规范001.lean#L343) · [第 29 条 · 义务](行为规范001.lean#L347) · [第 32 条 · 义务](行为规范001.lean#L351) · [第 40 条 · 义务](行为规范001.lean#L355) · [第 41 条 · 义务](行为规范001.lean#L359) · [第 42 条 · 义务](行为规范001.lean#L363) · [第 43 条 · 义务](行为规范001.lean#L367) |
| [内蒙古自治区企业工资集体协商条例](原文/内蒙古自治区企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae) | 43 | [第 2 条 · 义务](行为规范002.lean#L1050) · [第 7 条 · 义务](行为规范002.lean#L1054) · [第 9 条 · 比例下限](条文补录101.lean#L267) · [第 15 条 · 分项义务](条文补录301.lean#L82) · [第 17 条 · 义务](行为规范002.lean#L1058) · [第 24 条 · 日数余量](条文补录001.lean#L184) · [第 27 条 · 比例下限](条文补录101.lean#L281) · [第 28 条 · 日数余量](条文补录001.lean#L199) · [第 29 条 · 日数余量](条文补录001.lean#L212) · [第 31 条 · 任一情形](条文补录001.lean#L226) · [第 36 条 · 期限余量](数值规则.lean#L77) · [第 38 条 · 任一情形](条文补录001.lean#L243) |
| [内蒙古自治区企业民主管理条例](原文/内蒙古自治区企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80) | 31 | [第 6 条 · 义务](行为规范002.lean#L1065) · [第 10 条 · 数量下限](条文补录101.lean#L296) · [第 11 条 · 比例下限](条文补录101.lean#L313) · [第 12 条 · 过半数](条文补录101.lean#L327) · [第 14 条 · 义务](行为规范002.lean#L1069) · [第 17 条 · 期限余量](数值规则.lean#L90) · [第 21 条 · 义务](行为规范002.lean#L1073) · [第 22 条 · 义务](行为规范002.lean#L1077) · [第 23 条 · 分项义务](条文补录301.lean#L104) · [第 24 条 · 工作日数余量](条文补录001.lean#L260) · [第 25 条 · 义务](行为规范002.lean#L1081) · [第 27 条 · 禁止](行为规范002.lean#L1085) |
| [内蒙古自治区企业集体合同条例](原文/内蒙古自治区企业集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c) | 38 | [第 4 条 · 义务](行为规范002.lean#L1092) · [第 10 条 · 日数余量](条文补录001.lean#L274) · [第 12 条 · 比例下限](条文补录101.lean#L342) · [第 14 条 · 义务](行为规范002.lean#L1096) · [第 16 条 · 数量上限](条文补录101.lean#L358) · [第 17 条 · 日数余量](条文补录001.lean#L287) · [第 18 条 · 日数余量](条文补录001.lean#L307) · [第 19 条 · 日数余量](条文补录001.lean#L321) · [第 21 条 · 任一情形](条文补录001.lean#L334) · [第 22 条 · 期限余量](数值规则.lean#L103) · [第 28 条 · 日数余量](条文补录001.lean#L352) · [第 31 条 · 义务](行为规范002.lean#L1100) · [第 32 条 · 任一情形](条文补录001.lean#L366) |
| [内蒙古自治区体育市场管理条例](原文/内蒙古自治区体育市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293) | 19 | [第 6 条 · 分项义务](条文补录301.lean#L124) · [第 9 条 · 全部条件](条文补录001.lean#L385) · [第 11 条 · 期限余量](数值规则.lean#L116) · [第 15 条 · 分项义务](条文补录301.lean#L144) |
| [内蒙古自治区供销合作社条例](原文/内蒙古自治区供销合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e) | 35 | [第 4 条 · 义务](行为规范002.lean#L1107) · [第 25 条 · 义务](行为规范002.lean#L1111) · [第 26 条 · 义务](行为规范002.lean#L1115) · [第 27 条 · 义务](行为规范002.lean#L1119) · [第 31 条 · 义务](行为规范002.lean#L1123) · [第 35 条 · 施行日](条文补录001.lean#L403) |
| [内蒙古自治区促进民族团结进步条例](原文/内蒙古自治区促进民族团结进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8) | 70 | [第 37 条 · 义务](行为规范001.lean#L374) · [第 38 条 · 分项义务](条文补录301.lean#L162) · [第 41 条 · 分项义务](条文补录301.lean#L181) · [第 46 条 · 义务](行为规范001.lean#L378) · [第 50 条 · 义务](行为规范001.lean#L382) · [第 58 条 · 义务](行为规范001.lean#L386) · [第 60 条 · 义务](行为规范001.lean#L390) · [第 62 条 · 义务](行为规范001.lean#L394) · [第 64 条 · 义务](行为规范001.lean#L398) |
| [内蒙古自治区促进科技成果转化条例](原文/内蒙古自治区促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284) | 44 | [第 5 条 · 义务](行为规范001.lean#L405) · [第 6 条 · 义务](行为规范001.lean#L409) · [第 7 条 · 义务](行为规范001.lean#L413) · [第 9 条 · 义务](行为规范001.lean#L417) · [第 10 条 · 义务](行为规范001.lean#L421) · [第 11 条 · 义务](行为规范001.lean#L425) · [第 15 条 · 数量下限](条文补录101.lean#L370) · [第 19 条 · 义务](行为规范001.lean#L429) · [第 22 条 · 义务](行为规范001.lean#L433) · [第 24 条 · 义务](行为规范001.lean#L437) · [第 25 条 · 义务](行为规范001.lean#L441) · [第 26 条 · 义务](行为规范001.lean#L445) · [第 31 条 · 提前量](条文补录101.lean#L383) · [第 32 条 · 比例下限](条文补录101.lean#L395) · [第 40 条 · 倍数罚款](条文补录101.lean#L413) · [第 41 条 · 倍数罚款](条文补录101.lean#L427) |
| [内蒙古自治区促进边境地区高质量发展条例](原文/内蒙古自治区促进边境地区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4) | 73 | [第 6 条 · 义务](行为规范003.lean#L12) · [第 12 条 · 义务](行为规范003.lean#L16) · [第 13 条 · 义务](行为规范003.lean#L20) · [第 15 条 · 义务](行为规范003.lean#L24) · [第 16 条 · 义务](行为规范003.lean#L28) · [第 17 条 · 义务](行为规范003.lean#L32) · [第 18 条 · 义务](行为规范003.lean#L36) · [第 19 条 · 义务](行为规范003.lean#L40) · [第 20 条 · 义务](行为规范003.lean#L44) · [第 22 条 · 义务](行为规范003.lean#L48) · [第 23 条 · 义务](行为规范003.lean#L52) · [第 24 条 · 义务](行为规范003.lean#L56) · [第 25 条 · 义务](行为规范003.lean#L60) · [第 27 条 · 义务](行为规范003.lean#L64) · [第 29 条 · 义务](行为规范003.lean#L68) · [第 32 条 · 义务](行为规范003.lean#L72) · [第 33 条 · 义务](行为规范003.lean#L76) · [第 34 条 · 义务](行为规范003.lean#L80) · [第 35 条 · 义务](行为规范003.lean#L84) · [第 36 条 · 义务](行为规范003.lean#L88) · [第 38 条 · 义务](行为规范003.lean#L92) · [第 40 条 · 义务](行为规范003.lean#L96) · [第 41 条 · 义务](行为规范003.lean#L100) · [第 42 条 · 义务](行为规范003.lean#L104) · [第 45 条 · 义务](行为规范003.lean#L108) · [第 46 条 · 义务](行为规范003.lean#L112) · [第 47 条 · 义务](行为规范003.lean#L116) · [第 48 条 · 义务](行为规范003.lean#L120) · [第 51 条 · 义务](行为规范003.lean#L124) · [第 52 条 · 义务](行为规范003.lean#L128) · [第 53 条 · 义务](行为规范003.lean#L132) · [第 54 条 · 义务](行为规范003.lean#L136) · [第 55 条 · 义务](行为规范003.lean#L140) · [第 56 条 · 义务](行为规范003.lean#L144) · [第 57 条 · 义务](行为规范003.lean#L148) · [第 58 条 · 义务](行为规范003.lean#L152) · [第 59 条 · 义务](行为规范003.lean#L156) · [第 60 条 · 义务](行为规范003.lean#L160) · [第 61 条 · 义务](行为规范003.lean#L164) · [第 62 条 · 义务](行为规范003.lean#L168) · [第 63 条 · 义务](行为规范003.lean#L172) · [第 64 条 · 义务](行为规范003.lean#L176) · [第 65 条 · 义务](行为规范003.lean#L180) · [第 66 条 · 义务](行为规范003.lean#L184) · [第 68 条 · 义务](行为规范003.lean#L188) · [第 73 条 · 施行日](条文补录001.lean#L416) |
| [内蒙古自治区保障农民工工资支付条例](原文/内蒙古自治区保障农民工工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e) | 54 | [第 9 条 · 义务](行为规范003.lean#L195) · [第 16 条 · 日数余量](条文补录001.lean#L429) · [第 17 条 · 分项义务](条文补录301.lean#L201) · [第 18 条 · 日数余量](条文补录001.lean#L443) · [第 25 条 · 日数余量](条文补录001.lean#L457) · [第 31 条 · 义务](行为规范003.lean#L199) · [第 37 条 · 工作日数余量](条文补录001.lean#L471) · [第 38 条 · 工作日数余量](条文补录001.lean#L485) · [第 39 条 · 义务](行为规范003.lean#L203) · [第 44 条 · 期限余量](数值规则.lean#L137) · [第 48 条 · 罚款区间](条文补录001.lean#L499) · [第 49 条 · 罚款区间](条文补录001.lean#L512) · [第 50 条 · 罚款区间](条文补录001.lean#L525) · [第 54 条 · 施行日](条文补录001.lean#L538) |
| [内蒙古自治区元上都遗址保护条例](原文/内蒙古自治区元上都遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce) | 37 | [第 13 条 · 义务](行为规范003.lean#L210) · [第 23 条 · 禁止行为](条文补录001.lean#L551) · [第 25 条 · 义务](行为规范003.lean#L214) · [第 26 条 · 义务](行为规范003.lean#L218) · [第 30 条 · 义务](行为规范003.lean#L222) · [第 35 条 · 罚款区间](数值规则.lean#L150) |
| [内蒙古自治区全方位建设模范自治区促进条例](原文/内蒙古自治区全方位建设模范自治区促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640) | 66 | [第 11 条 · 义务](行为规范003.lean#L229) · [第 12 条 · 义务](行为规范003.lean#L233) · [第 13 条 · 义务](行为规范003.lean#L237) · [第 16 条 · 义务](行为规范003.lean#L241) · [第 20 条 · 义务](行为规范003.lean#L245) · [第 21 条 · 义务](行为规范003.lean#L249) · [第 26 条 · 义务](行为规范003.lean#L253) · [第 27 条 · 义务](行为规范003.lean#L257) · [第 29 条 · 义务](行为规范003.lean#L261) · [第 31 条 · 义务](行为规范003.lean#L265) · [第 33 条 · 义务](行为规范003.lean#L269) · [第 34 条 · 义务](行为规范003.lean#L273) · [第 35 条 · 义务](行为规范003.lean#L277) · [第 36 条 · 义务](行为规范003.lean#L281) · [第 37 条 · 义务](行为规范003.lean#L285) · [第 38 条 · 义务](行为规范003.lean#L289) · [第 40 条 · 义务](行为规范003.lean#L293) · [第 42 条 · 义务](行为规范003.lean#L297) · [第 43 条 · 义务](行为规范003.lean#L301) · [第 44 条 · 义务](行为规范003.lean#L305) · [第 46 条 · 义务](行为规范003.lean#L309) · [第 49 条 · 义务](行为规范003.lean#L313) · [第 50 条 · 义务](行为规范003.lean#L317) · [第 58 条 · 义务](行为规范003.lean#L321) · [第 60 条 · 义务](行为规范003.lean#L325) · [第 66 条 · 施行日](条文补录001.lean#L570) |
| [内蒙古自治区全民健身条例](原文/内蒙古自治区全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000) | 58 | [第 4 条 · 义务](行为规范003.lean#L332) · [第 5 条 · 义务](行为规范003.lean#L336) · [第 6 条 · 分项义务](条文补录301.lean#L220) · [第 7 条 · 义务](行为规范003.lean#L340) · [第 8 条 · 义务](行为规范003.lean#L344) · [第 9 条 · 义务](行为规范003.lean#L348) · [第 10 条 · 义务](行为规范003.lean#L352) · [第 11 条 · 义务](行为规范003.lean#L356) · [第 12 条 · 义务](行为规范003.lean#L360) · [第 13 条 · 义务](行为规范003.lean#L364) · [第 18 条 · 义务](行为规范003.lean#L368) · [第 19 条 · 义务](行为规范003.lean#L372) · [第 20 条 · 义务](行为规范003.lean#L376) · [第 21 条 · 义务](行为规范003.lean#L380) · [第 25 条 · 分项义务](条文补录301.lean#L244) · [第 27 条 · 义务](行为规范003.lean#L384) · [第 28 条 · 义务](行为规范003.lean#L388) · [第 31 条 · 义务](行为规范003.lean#L392) · [第 41 条 · 义务](行为规范003.lean#L396) · [第 44 条 · 义务](行为规范003.lean#L400) · [第 45 条 · 数量下限](条文补录101.lean#L441) · [第 57 条 · 任一情形](条文补录001.lean#L583) |
| [内蒙古自治区公共信用信息管理条例](原文/内蒙古自治区公共信用信息管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28) | 43 | [第 4 条 · 义务](行为规范003.lean#L407) · [第 7 条 · 义务](行为规范003.lean#L411) · [第 9 条 · 日数余量](条文补录001.lean#L601) · [第 19 条 · 义务](行为规范003.lean#L415) · [第 20 条 · 数量上限](条文补录101.lean#L454) · [第 24 条 · 义务](行为规范003.lean#L419) · [第 31 条 · 分项禁止](条文补录301.lean#L264) · [第 35 条 · 期限余量](数值规则.lean#L163) · [第 36 条 · 日数余量](条文补录001.lean#L615) · [第 37 条 · 日数余量](条文补录001.lean#L628) · [第 38 条 · 日数余量](条文补录001.lean#L647) · [第 42 条 · 罚款区间](条文补录001.lean#L660) |
| [内蒙古自治区公共图书馆条例](原文/内蒙古自治区公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5) | 21 | [第 4 条 · 义务](行为规范001.lean#L452) · [第 6 条 · 义务](行为规范001.lean#L456) · [第 15 条 · 数量下限](条文补录101.lean#L467) |
| [内蒙古自治区公共安全技术防范管理条例](原文/内蒙古自治区公共安全技术防范管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903) | 29 | [第 4 条 · 义务](行为规范003.lean#L426) · [第 5 条 · 义务](行为规范003.lean#L430) · [第 16 条 · 义务](行为规范003.lean#L434) · [第 19 条 · 禁止行为](条文补录001.lean#L673) · [第 21 条 · 数量下限](条文补录101.lean#L484) · [第 23 条 · 罚款区间](条文补录001.lean#L692) · [第 25 条 · 罚款区间](条文补录001.lean#L705) · [第 26 条 · 罚款区间](数值规则.lean#L176) · [第 27 条 · 罚款区间](条文补录001.lean#L718) |
| [内蒙古自治区公司职工董事职工监事条例](原文/内蒙古自治区公司职工董事职工监事条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc) | 22 | [第 8 条 · 数量下限](条文补录101.lean#L499) · [第 9 条 · 数量上限](条文补录101.lean#L512) · [第 10 条 · 任一情形](条文补录001.lean#L731) · [第 11 条 · 过半数](条文补录101.lean#L524) · [第 12 条 · 数量上限](条文补录101.lean#L537) · [第 16 条 · 分项义务](条文补录301.lean#L284) · [第 17 条 · 义务](行为规范003.lean#L441) |
| [内蒙古自治区公安机关警务辅助人员条例](原文/内蒙古自治区公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43) | 47 | [第 5 条 · 义务](行为规范003.lean#L448) · [第 9 条 · 义务](行为规范003.lean#L452) · [第 21 条 · 年满周岁](条文补录101.lean#L548) · [第 23 条 · 任一情形](条文补录001.lean#L748) · [第 24 条 · 义务](行为规范003.lean#L456) · [第 26 条 · 分项义务](条文补录301.lean#L305) · [第 27 条 · 义务](行为规范003.lean#L460) · [第 28 条 · 义务](行为规范003.lean#L464) · [第 30 条 · 义务](行为规范003.lean#L468) · [第 34 条 · 义务](行为规范003.lean#L472) · [第 35 条 · 义务](行为规范003.lean#L476) · [第 36 条 · 义务](行为规范003.lean#L480) · [第 37 条 · 义务](行为规范003.lean#L484) · [第 44 条 · 罚款区间](数值规则.lean#L189) · [第 47 条 · 施行日](条文补录001.lean#L769) |
| [内蒙古自治区公证条例](原文/内蒙古自治区公证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c) | 30 | [第 10 条 · 义务](行为规范003.lean#L491) · [第 11 条 · 义务](行为规范003.lean#L495) · [第 12 条 · 禁止行为](条文补录001.lean#L782) · [第 13 条 · 分项禁止](条文补录301.lean#L324) · [第 16 条 · 义务](行为规范003.lean#L499) · [第 19 条 · 义务](行为规范003.lean#L503) · [第 21 条 · 义务](行为规范003.lean#L507) · [第 23 条 · 义务](行为规范003.lean#L511) · [第 24 条 · 义务](行为规范003.lean#L515) · [第 25 条 · 义务](行为规范003.lean#L519) · [第 26 条 · 义务](行为规范003.lean#L523) · [第 28 条 · 罚款区间](数值规则.lean#L202) |
| [内蒙古自治区公路工程质量监督条例](原文/内蒙古自治区公路工程质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89) | 54 | [第 4 条 · 义务](行为规范003.lean#L530) · [第 9 条 · 义务](行为规范003.lean#L534) · [第 12 条 · 义务](行为规范003.lean#L538) · [第 13 条 · 义务](行为规范003.lean#L542) · [第 14 条 · 义务](行为规范003.lean#L546) · [第 19 条 · 义务](行为规范003.lean#L550) · [第 21 条 · 义务](行为规范003.lean#L554) · [第 22 条 · 义务](行为规范003.lean#L558) · [第 26 条 · 义务](行为规范003.lean#L562) · [第 30 条 · 义务](行为规范003.lean#L566) · [第 31 条 · 义务](行为规范003.lean#L570) · [第 32 条 · 义务](行为规范003.lean#L574) · [第 33 条 · 义务](行为规范003.lean#L578) · [第 40 条 · 义务](行为规范003.lean#L582) · [第 41 条 · 义务](行为规范003.lean#L586) · [第 47 条 · 罚款区间](条文补录001.lean#L804) · [第 48 条 · 罚款区间](条文补录001.lean#L821) · [第 49 条 · 罚款区间](条文补录001.lean#L838) · [第 50 条 · 罚款区间](数值规则.lean#L219) · [第 51 条 · 罚款区间](条文补录001.lean#L851) |
| [内蒙古自治区公路条例](原文/内蒙古自治区公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f) | 47 | [第 4 条 · 义务](行为规范003.lean#L593) · [第 7 条 · 义务](行为规范003.lean#L597) · [第 10 条 · 数量下限](条文补录101.lean#L564) · [第 14 条 · 义务](行为规范003.lean#L601) · [第 17 条 · 义务](行为规范003.lean#L605) · [第 19 条 · 义务](行为规范003.lean#L609) · [第 20 条 · 义务](行为规范003.lean#L613) · [第 25 条 · 数量下限](条文补录101.lean#L577) · [第 28 条 · 义务](行为规范003.lean#L617) · [第 29 条 · 义务](行为规范003.lean#L621) · [第 30 条 · 数量下限](条文补录101.lean#L588) · [第 33 条 · 义务](行为规范003.lean#L625) · [第 34 条 · 分项义务](条文补录301.lean#L352) · [第 36 条 · 期限余量](数值规则.lean#L232) · [第 37 条 · 义务](行为规范003.lean#L629) · [第 38 条 · 分项义务](条文补录301.lean#L370) |
| [内蒙古自治区养老服务条例](原文/内蒙古自治区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223) | 80 | [第 11 条 · 义务](行为规范003.lean#L636) · [第 14 条 · 义务](行为规范003.lean#L640) · [第 16 条 · 义务](行为规范003.lean#L644) · [第 17 条 · 义务](行为规范003.lean#L648) · [第 18 条 · 义务](行为规范003.lean#L652) · [第 19 条 · 义务](行为规范003.lean#L656) · [第 21 条 · 义务](行为规范003.lean#L660) · [第 22 条 · 义务](行为规范003.lean#L664) · [第 26 条 · 义务](行为规范003.lean#L668) · [第 27 条 · 义务](行为规范003.lean#L672) · [第 28 条 · 义务](行为规范003.lean#L676) · [第 29 条 · 义务](行为规范003.lean#L680) · [第 32 条 · 义务](行为规范003.lean#L684) · [第 40 条 · 义务](行为规范003.lean#L688) · [第 42 条 · 义务](行为规范003.lean#L692) · [第 43 条 · 义务](行为规范003.lean#L696) · [第 44 条 · 义务](行为规范003.lean#L700) · [第 45 条 · 义务](行为规范003.lean#L704) · [第 46 条 · 义务](行为规范003.lean#L708) · [第 47 条 · 义务](行为规范003.lean#L712) · [第 49 条 · 义务](行为规范003.lean#L716) · [第 50 条 · 禁止行为](条文补录001.lean#L864) · [第 53 条 · 义务](行为规范003.lean#L720) · [第 54 条 · 义务](行为规范003.lean#L724) · [第 55 条 · 义务](行为规范003.lean#L728) · [第 56 条 · 义务](行为规范003.lean#L732) · [第 57 条 · 义务](行为规范003.lean#L736) · [第 61 条 · 义务](行为规范003.lean#L740) · [第 62 条 · 义务](行为规范003.lean#L744) · [第 64 条 · 义务](行为规范003.lean#L748) · [第 65 条 · 义务](行为规范003.lean#L752) · [第 67 条 · 义务](行为规范003.lean#L756) · [第 69 条 · 义务](行为规范003.lean#L760) · [第 70 条 · 义务](行为规范003.lean#L764) · [第 71 条 · 义务](行为规范003.lean#L768) · [第 75 条 · 倍数罚款](条文补录101.lean#L599) · [第 76 条 · 罚款区间](条文补录001.lean#L881) · [第 77 条 · 罚款区间](数值规则.lean#L245) |
| [内蒙古自治区农业节水灌溉条例](原文/内蒙古自治区农业节水灌溉条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4) | 36 | [第 3 条 · 义务](行为规范001.lean#L463) · [第 6 条 · 义务](行为规范001.lean#L467) · [第 8 条 · 义务](行为规范001.lean#L471) · [第 10 条 · 义务](行为规范001.lean#L475) · [第 18 条 · 义务](行为规范001.lean#L479) · [第 19 条 · 义务](行为规范001.lean#L483) · [第 21 条 · 义务](行为规范001.lean#L487) · [第 22 条 · 义务](行为规范001.lean#L491) · [第 32 条 · 罚款上限](条文补录101.lean#L613) |
| [内蒙古自治区农作物种子条例](原文/内蒙古自治区农作物种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b) | 46 | [第 5 条 · 义务](行为规范003.lean#L775) · [第 7 条 · 义务](行为规范003.lean#L779) · [第 24 条 · 列举情形之一](条文补录301.lean#L391) · [第 30 条 · 数量下限](条文补录101.lean#L624) · [第 33 条 · 义务](行为规范003.lean#L783) · [第 34 条 · 义务](行为规范003.lean#L787) · [第 40 条 · 义务](行为规范003.lean#L791) · [第 42 条 · 罚款区间](条文补录001.lean#L894) · [第 43 条 · 罚款区间](数值规则.lean#L264) |
| [内蒙古自治区农村牧区公路条例](原文/内蒙古自治区农村牧区公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73) | 61 | [第 5 条 · 义务](行为规范003.lean#L798) · [第 8 条 · 义务](行为规范003.lean#L802) · [第 14 条 · 义务](行为规范003.lean#L806) · [第 28 条 · 义务](行为规范003.lean#L810) · [第 29 条 · 义务](行为规范003.lean#L814) · [第 30 条 · 义务](行为规范003.lean#L818) · [第 32 条 · 义务](行为规范003.lean#L822) · [第 33 条 · 数量下限](条文补录101.lean#L635) · [第 37 条 · 义务](行为规范003.lean#L826) · [第 39 条 · 义务](行为规范003.lean#L830) · [第 42 条 · 义务](行为规范003.lean#L834) · [第 46 条 · 义务](行为规范003.lean#L838) · [第 48 条 · 义务](行为规范003.lean#L842) · [第 57 条 · 罚款上限](条文补录101.lean#L646) · [第 58 条 · 任一情形](条文补录001.lean#L909) |
| [内蒙古自治区农村牧区扶贫开发条例](原文/内蒙古自治区农村牧区扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c) | 50 | [第 4 条 · 义务](行为规范001.lean#L498) · [第 5 条 · 义务](行为规范001.lean#L502) · [第 8 条 · 义务](行为规范001.lean#L506) · [第 10 条 · 义务](行为规范001.lean#L510) · [第 17 条 · 义务](行为规范001.lean#L514) · [第 18 条 · 义务](行为规范001.lean#L518) · [第 20 条 · 义务](行为规范001.lean#L522) · [第 22 条 · 义务](行为规范001.lean#L526) · [第 23 条 · 义务](行为规范001.lean#L530) · [第 24 条 · 义务](行为规范001.lean#L534) · [第 25 条 · 义务](行为规范001.lean#L538) · [第 26 条 · 义务](行为规范001.lean#L542) · [第 27 条 · 义务](行为规范001.lean#L546) · [第 30 条 · 义务](行为规范001.lean#L550) · [第 31 条 · 义务](行为规范001.lean#L554) · [第 34 条 · 义务](行为规范001.lean#L558) · [第 37 条 · 义务](行为规范001.lean#L562) · [第 38 条 · 义务](行为规范001.lean#L566) · [第 43 条 · 义务](行为规范001.lean#L570) |
| [内蒙古自治区农村牧区饮用水供水条例](原文/内蒙古自治区农村牧区饮用水供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119) | 33 | [第 4 条 · 义务](行为规范001.lean#L577) · [第 15 条 · 义务](行为规范001.lean#L581) · [第 19 条 · 义务](行为规范001.lean#L585) · [第 20 条 · 提前量](条文补录101.lean#L659) · [第 25 条 · 义务](行为规范001.lean#L589) · [第 28 条 · 义务](行为规范001.lean#L593) |
| [内蒙古自治区农牧业机械化促进条例](原文/内蒙古自治区农牧业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7) | 52 | [第 5 条 · 义务](行为规范003.lean#L849) · [第 6 条 · 义务](行为规范003.lean#L853) · [第 8 条 · 义务](行为规范003.lean#L857) · [第 9 条 · 义务](行为规范003.lean#L861) · [第 11 条 · 义务](行为规范003.lean#L865) · [第 17 条 · 义务](行为规范003.lean#L869) · [第 21 条 · 义务](行为规范003.lean#L873) · [第 22 条 · 义务](行为规范003.lean#L877) · [第 27 条 · 义务](行为规范003.lean#L881) · [第 28 条 · 义务](行为规范003.lean#L885) · [第 29 条 · 义务](行为规范003.lean#L889) · [第 30 条 · 义务](行为规范003.lean#L893) · [第 44 条 · 义务](行为规范003.lean#L897) · [第 46 条 · 罚款区间](条文补录001.lean#L924) · [第 47 条 · 罚款区间](数值规则.lean#L277) · [第 48 条 · 罚款区间](条文补录001.lean#L937) · [第 49 条 · 罚款区间](条文补录001.lean#L950) · [第 50 条 · 罚款区间](条文补录001.lean#L963) |
| [内蒙古自治区农用薄膜污染防治条例](原文/内蒙古自治区农用薄膜污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e) | 30 | [第 11 条 · 义务](行为规范003.lean#L904) · [第 12 条 · 义务](行为规范003.lean#L908) · [第 18 条 · 义务](行为规范003.lean#L912) · [第 19 条 · 义务](行为规范003.lean#L916) · [第 20 条 · 义务](行为规范003.lean#L920) · [第 22 条 · 义务](行为规范003.lean#L924) · [第 23 条 · 义务](行为规范003.lean#L928) · [第 24 条 · 义务](行为规范003.lean#L932) · [第 26 条 · 罚款区间](数值规则.lean#L290) · [第 27 条 · 罚款区间](条文补录001.lean#L976) |
| [内蒙古自治区出生缺陷防治条例](原文/内蒙古自治区出生缺陷防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec) | 32 | [第 4 条 · 义务](行为规范003.lean#L939) · [第 8 条 · 义务](行为规范003.lean#L943) · [第 15 条 · 义务](行为规范003.lean#L947) · [第 16 条 · 义务](行为规范003.lean#L951) · [第 18 条 · 义务](行为规范003.lean#L955) · [第 21 条 · 义务](行为规范003.lean#L959) · [第 22 条 · 义务](行为规范003.lean#L963) · [第 23 条 · 义务](行为规范003.lean#L967) · [第 24 条 · 义务](行为规范003.lean#L971) · [第 25 条 · 义务](行为规范003.lean#L975) · [第 28 条 · 义务](行为规范003.lean#L979) · [第 32 条 · 施行日](条文补录001.lean#L989) |
| [内蒙古自治区动物防疫条例](原文/内蒙古自治区动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99) | 57 | [第 6 条 · 义务](行为规范003.lean#L986) · [第 12 条 · 义务](行为规范003.lean#L990) · [第 13 条 · 义务](行为规范003.lean#L994) · [第 16 条 · 义务](行为规范003.lean#L998) · [第 17 条 · 义务](行为规范003.lean#L1002) · [第 20 条 · 义务](行为规范003.lean#L1006) · [第 21 条 · 义务](行为规范003.lean#L1010) · [第 22 条 · 义务](行为规范003.lean#L1014) · [第 31 条 · 义务](行为规范003.lean#L1018) · [第 35 条 · 义务](行为规范003.lean#L1022) · [第 36 条 · 禁止行为](条文补录001.lean#L1002) · [第 39 条 · 义务](行为规范003.lean#L1026) · [第 42 条 · 义务](行为规范003.lean#L1030) · [第 44 条 · 义务](行为规范003.lean#L1034) · [第 46 条 · 义务](行为规范003.lean#L1038) · [第 48 条 · 义务](行为规范003.lean#L1042) · [第 50 条 · 义务](行为规范003.lean#L1046) · [第 54 条 · 罚款区间](条文补录001.lean#L1022) · [第 55 条 · 罚款区间](数值规则.lean#L303) |
| [内蒙古自治区劳动保障监察条例](原文/内蒙古自治区劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa) | 30 | [第 14 条 · 工作日数余量](条文补录001.lean#L1035) · [第 15 条 · 分项义务](条文补录301.lean#L412) · [第 16 条 · 工作日数余量](条文补录001.lean#L1053) · [第 17 条 · 列举情形之一](条文补录301.lean#L431) · [第 18 条 · 工作日数余量](条文补录001.lean#L1066) · [第 20 条 · 期限余量](数值规则.lean#L316) |
| [内蒙古自治区反家庭暴力条例](原文/内蒙古自治区反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e) | 40 | [第 6 条 · 义务](行为规范003.lean#L1053) · [第 7 条 · 分项义务](条文补录301.lean#L451) · [第 8 条 · 义务](行为规范003.lean#L1057) · [第 12 条 · 义务](行为规范003.lean#L1061) · [第 13 条 · 义务](行为规范003.lean#L1065) · [第 17 条 · 义务](行为规范003.lean#L1069) · [第 24 条 · 义务](行为规范003.lean#L1073) · [第 27 条 · 义务](行为规范003.lean#L1077) · [第 35 条 · 罚款区间](数值规则.lean#L329) |
| [内蒙古自治区司法鉴定管理条例](原文/内蒙古自治区司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf) | 61 | [第 11 条 · 义务](行为规范003.lean#L1084) · [第 13 条 · 分项义务](条文补录301.lean#L472) · [第 14 条 · 任一情形](条文补录001.lean#L1079) · [第 16 条 · 工作日数余量](条文补录001.lean#L1098) · [第 17 条 · 期限余量](数值规则.lean#L342) · [第 19 条 · 义务](行为规范003.lean#L1088) · [第 21 条 · 列举情形之一](条文补录301.lean#L493) · [第 22 条 · 列举情形之一](条文补录301.lean#L515) · [第 26 条 · 任一情形](条文补录001.lean#L1113) · [第 27 条 · 工作日数余量](条文补录001.lean#L1135) · [第 29 条 · 列举情形之一](条文补录301.lean#L541) · [第 33 条 · 工作日数余量](条文补录001.lean#L1150) · [第 35 条 · 列举情形之一](条文补录301.lean#L563) · [第 36 条 · 列举情形之一](条文补录301.lean#L583) · [第 38 条 · 数量下限](条文补录101.lean#L673) · [第 40 条 · 列举情形之一](条文补录301.lean#L605) · [第 47 条 · 义务](行为规范003.lean#L1092) · [第 48 条 · 义务](行为规范003.lean#L1096) · [第 52 条 · 倍数罚款](条文补录101.lean#L690) · [第 53 条 · 罚款区间](条文补录001.lean#L1164) · [第 54 条 · 罚款区间](条文补录001.lean#L1186) · [第 61 条 · 施行日](条文补录001.lean#L1207) |
| [内蒙古自治区各级人民代表大会常务委员会执法检查的规定](原文/内蒙古自治区各级人民代表大会常务委员会执法检查的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e) | 28 | [第 5 条 · 义务](行为规范003.lean#L1103) · [第 10 条 · 义务](行为规范003.lean#L1107) · [第 16 条 · 期限余量](数值规则.lean#L357) · [第 18 条 · 义务](行为规范003.lean#L1111) · [第 19 条 · 数量上限](条文补录101.lean#L704) |
| [内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例](原文/内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae) | 55 | [第 7 条 · 义务](行为规范004.lean#L12) · [第 8 条 · 义务](行为规范004.lean#L16) · [第 13 条 · 义务](行为规范004.lean#L20) · [第 14 条 · 日数余量](条文补录001.lean#L1220) · [第 15 条 · 日数余量](条文补录001.lean#L1236) · [第 16 条 · 义务](行为规范004.lean#L24) · [第 18 条 · 义务](行为规范004.lean#L28) · [第 20 条 · 日数余量](条文补录001.lean#L1251) · [第 21 条 · 任一情形](条文补录001.lean#L1266) · [第 23 条 · 义务](行为规范004.lean#L32) · [第 25 条 · 期限余量](数值规则.lean#L373) · [第 26 条 · 日数余量](条文补录001.lean#L1285) · [第 27 条 · 工作日数余量](条文补录001.lean#L1299) · [第 28 条 · 日数余量](条文补录001.lean#L1314) · [第 36 条 · 日数余量](条文补录001.lean#L1333) · [第 38 条 · 日数余量](条文补录001.lean#L1347) · [第 42 条 · 义务](行为规范004.lean#L36) · [第 43 条 · 义务](行为规范004.lean#L40) · [第 45 条 · 义务](行为规范004.lean#L44) · [第 46 条 · 义务](行为规范004.lean#L48) · [第 47 条 · 义务](行为规范004.lean#L52) · [第 48 条 · 日数余量](条文补录001.lean#L1361) · [第 50 条 · 义务](行为规范004.lean#L56) · [第 52 条 · 义务](行为规范004.lean#L60) · [第 53 条 · 义务](行为规范004.lean#L64) · [第 55 条 · 施行日](条文补录001.lean#L1377) |
| [内蒙古自治区各级人民代表大会选举实施细则](原文/内蒙古自治区各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef) | 59 | [第 11 条 · 分项义务](条文补录301.lean#L624) · [第 16 条 · 日数余量](条文补录001.lean#L1390) · [第 30 条 · 期限余量](数值规则.lean#L387) · [第 33 条 · 数量下限](条文补录101.lean#L715) · [第 38 条 · 义务](行为规范004.lean#L71) · [第 44 条 · 数量上限](条文补录101.lean#L727) · [第 50 条 · 禁止](行为规范004.lean#L75) |
| [内蒙古自治区呼伦湖国家级自然保护区条例](原文/内蒙古自治区呼伦湖国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae) | 38 | [第 6 条 · 义务](行为规范001.lean#L600) · [第 11 条 · 义务](行为规范001.lean#L604) · [第 12 条 · 义务](行为规范001.lean#L608) · [第 19 条 · 义务](行为规范001.lean#L612) · [第 20 条 · 义务](行为规范001.lean#L616) · [第 22 条 · 义务](行为规范001.lean#L620) · [第 23 条 · 义务](行为规范001.lean#L624) · [第 33 条 · 义务](行为规范001.lean#L628) |
| [内蒙古自治区噪声污染防治条例](原文/内蒙古自治区噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65) | 45 | [第 5 条 · 义务](行为规范004.lean#L82) · [第 7 条 · 义务](行为规范004.lean#L86) · [第 9 条 · 义务](行为规范004.lean#L90) · [第 15 条 · 义务](行为规范004.lean#L94) · [第 17 条 · 期限余量](数值规则.lean#L400) · [第 18 条 · 提前量](条文补录101.lean#L738) · [第 34 条 · 义务](行为规范004.lean#L98) · [第 39 条 · 义务](行为规范004.lean#L102) · [第 41 条 · 罚款区间](条文补录001.lean#L1404) · [第 42 条 · 罚款区间](条文补录001.lean#L1419) · [第 43 条 · 罚款区间](条文补录001.lean#L1435) |
| [内蒙古自治区固体废物污染防治条例](原文/内蒙古自治区固体废物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246) | 53 | [第 4 条 · 义务](行为规范004.lean#L109) · [第 6 条 · 义务](行为规范004.lean#L113) · [第 10 条 · 义务](行为规范004.lean#L117) · [第 11 条 · 义务](行为规范004.lean#L121) · [第 12 条 · 义务](行为规范004.lean#L125) · [第 13 条 · 义务](行为规范004.lean#L129) · [第 19 条 · 义务](行为规范004.lean#L133) · [第 21 条 · 义务](行为规范004.lean#L137) · [第 23 条 · 义务](行为规范004.lean#L141) · [第 28 条 · 义务](行为规范004.lean#L145) · [第 30 条 · 义务](行为规范004.lean#L149) · [第 34 条 · 义务](行为规范004.lean#L153) · [第 35 条 · 期限余量](数值规则.lean#L415) · [第 39 条 · 义务](行为规范004.lean#L157) |
| [内蒙古自治区国有土地上房屋征收与补偿条例](原文/内蒙古自治区国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d) | 47 | [第 6 条 · 义务](行为规范004.lean#L164) · [第 11 条 · 数量上限](条文补录101.lean#L750) · [第 13 条 · 数量下限](条文补录101.lean#L762) · [第 18 条 · 日数余量](条文补录001.lean#L1450) · [第 22 条 · 期限余量](数值规则.lean#L432) · [第 24 条 · 日数余量](条文补录001.lean#L1464) · [第 32 条 · 比例上限](条文补录101.lean#L779) · [第 37 条 · 数量下限](条文补录101.lean#L793) · [第 41 条 · 义务](行为规范004.lean#L168) · [第 46 条 · 罚款区间](条文补录001.lean#L1479) |
| [内蒙古自治区国防动员条例](原文/内蒙古自治区国防动员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e) | 46 | [第 3 条 · 义务](行为规范004.lean#L175) · [第 4 条 · 义务](行为规范004.lean#L179) · [第 5 条 · 义务](行为规范004.lean#L183) · [第 6 条 · 义务](行为规范004.lean#L187) · [第 8 条 · 义务](行为规范004.lean#L191) · [第 10 条 · 分项义务](条文补录301.lean#L648) · [第 11 条 · 义务](行为规范004.lean#L195) · [第 13 条 · 义务](行为规范004.lean#L199) · [第 14 条 · 义务](行为规范004.lean#L203) · [第 15 条 · 义务](行为规范004.lean#L207) · [第 19 条 · 义务](行为规范004.lean#L211) · [第 20 条 · 义务](行为规范004.lean#L215) · [第 21 条 · 义务](行为规范004.lean#L219) · [第 24 条 · 义务](行为规范004.lean#L223) · [第 31 条 · 义务](行为规范004.lean#L227) · [第 39 条 · 义务](行为规范004.lean#L231) · [第 43 条 · 罚款区间](数值规则.lean#L447) · [第 44 条 · 罚款区间](条文补录001.lean#L1492) |
| [内蒙古自治区国防教育条例](原文/内蒙古自治区国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13) | 16 | [第 10 条 · 义务](行为规范001.lean#L635) · [第 12 条 · 义务](行为规范001.lean#L639) · [第 14 条 · 义务](行为规范001.lean#L643) |
| [内蒙古自治区土壤污染防治条例](原文/内蒙古自治区土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418) | 42 | [第 5 条 · 义务](行为规范001.lean#L650) · [第 7 条 · 义务](行为规范001.lean#L654) · [第 8 条 · 义务](行为规范001.lean#L658) · [第 10 条 · 义务](行为规范001.lean#L662) · [第 11 条 · 分项义务](条文补录301.lean#L671) · [第 14 条 · 义务](行为规范001.lean#L666) · [第 24 条 · 义务](行为规范001.lean#L670) · [第 30 条 · 义务](行为规范001.lean#L674) · [第 31 条 · 分项义务](条文补录301.lean#L691) · [第 35 条 · 义务](行为规范001.lean#L678) · [第 36 条 · 列举情形之一](条文补录301.lean#L711) · [第 39 条 · 义务](行为规范001.lean#L682) |
| [内蒙古自治区地下水保护和管理条例](原文/内蒙古自治区地下水保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa) | 38 | [第 5 条 · 义务](行为规范004.lean#L238) · [第 10 条 · 工作日数余量](条文补录001.lean#L1511) · [第 14 条 · 分项义务](条文补录301.lean#L732) · [第 16 条 · 任一情形](条文补录001.lean#L1530) · [第 21 条 · 义务](行为规范004.lean#L242) · [第 25 条 · 义务](行为规范004.lean#L246) · [第 26 条 · 义务](行为规范004.lean#L250) · [第 28 条 · 义务](行为规范004.lean#L254) · [第 29 条 · 禁止行为](条文补录001.lean#L1548) · [第 33 条 · 禁止](行为规范004.lean#L258) · [第 36 条 · 罚款区间](数值规则.lean#L460) |
| [内蒙古自治区地方病防治条例](原文/内蒙古自治区地方病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b) | 25 | [第 7 条 · 义务](行为规范001.lean#L689) · [第 10 条 · 义务](行为规范001.lean#L693) · [第 11 条 · 义务](行为规范001.lean#L697) · [第 19 条 · 义务](行为规范001.lean#L701) |
| [内蒙古自治区地方金融监督管理条例](原文/内蒙古自治区地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f) | 53 | [第 4 条 · 义务](行为规范004.lean#L265) · [第 7 条 · 义务](行为规范004.lean#L269) · [第 11 条 · 期限余量](数值规则.lean#L473) · [第 13 条 · 分项义务](条文补录301.lean#L753) · [第 15 条 · 义务](行为规范004.lean#L273) · [第 17 条 · 义务](行为规范004.lean#L277) · [第 18 条 · 义务](行为规范004.lean#L281) · [第 19 条 · 数量下限](条文补录101.lean#L805) · [第 22 条 · 义务](行为规范004.lean#L285) · [第 24 条 · 义务](行为规范004.lean#L289) · [第 25 条 · 义务](行为规范004.lean#L293) · [第 27 条 · 义务](行为规范004.lean#L297) · [第 33 条 · 义务](行为规范004.lean#L301) · [第 34 条 · 义务](行为规范004.lean#L305) · [第 35 条 · 义务](行为规范004.lean#L309) · [第 38 条 · 义务](行为规范004.lean#L313) · [第 40 条 · 义务](行为规范004.lean#L317) · [第 43 条 · 罚款区间](条文补录001.lean#L1565) · [第 44 条 · 罚款区间](条文补录001.lean#L1580) · [第 45 条 · 罚款区间](条文补录001.lean#L1593) · [第 46 条 · 罚款区间](条文补录001.lean#L1606) · [第 47 条 · 罚款区间](条文补录001.lean#L1619) · [第 48 条 · 罚款区间](条文补录001.lean#L1632) · [第 49 条 · 罚款区间](条文补录001.lean#L1645) |
| [内蒙古自治区城乡生活垃圾管理条例](原文/内蒙古自治区城乡生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e) | 52 | [第 4 条 · 义务](行为规范004.lean#L324) · [第 11 条 · 义务](行为规范004.lean#L328) · [第 12 条 · 义务](行为规范004.lean#L332) · [第 16 条 · 义务](行为规范004.lean#L336) · [第 17 条 · 义务](行为规范004.lean#L340) · [第 25 条 · 分项义务](条文补录301.lean#L774) · [第 28 条 · 分项义务](条文补录301.lean#L795) · [第 30 条 · 分项义务](条文补录301.lean#L816) · [第 34 条 · 义务](行为规范004.lean#L344) · [第 40 条 · 工作日数余量](条文补录001.lean#L1658) · [第 41 条 · 义务](行为规范004.lean#L348) · [第 42 条 · 义务](行为规范004.lean#L352) · [第 44 条 · 义务](行为规范004.lean#L356) · [第 47 条 · 罚款区间](条文补录001.lean#L1671) · [第 48 条 · 罚款区间](条文补录001.lean#L1684) · [第 49 条 · 罚款区间](条文补录001.lean#L1697) · [第 50 条 · 罚款区间](数值规则.lean#L492) · [第 51 条 · 罚款区间](条文补录001.lean#L1710) |
| [内蒙古自治区城乡规划条例](原文/内蒙古自治区城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6) | 65 | [第 9 条 · 义务](行为规范004.lean#L363) · [第 11 条 · 义务](行为规范004.lean#L367) · [第 12 条 · 义务](行为规范004.lean#L371) · [第 15 条 · 分项义务](条文补录301.lean#L837) · [第 20 条 · 分项义务](条文补录301.lean#L861) · [第 22 条 · 义务](行为规范004.lean#L375) · [第 23 条 · 义务](行为规范004.lean#L379) · [第 24 条 · 数量下限](条文补录101.lean#L822) · [第 28 条 · 义务](行为规范004.lean#L383) · [第 32 条 · 分项义务](条文补录301.lean#L881) · [第 33 条 · 数量上限](条文补录101.lean#L834) · [第 39 条 · 数量上限](条文补录101.lean#L846) · [第 43 条 · 数量上限](条文补录101.lean#L857) · [第 44 条 · 期限余量](数值规则.lean#L505) · [第 47 条 · 数量上限](条文补录101.lean#L868) · [第 51 条 · 列举情形之一](条文补录301.lean#L901) · [第 52 条 · 任一情形](条文补录001.lean#L1723) · [第 54 条 · 义务](行为规范004.lean#L387) · [第 55 条 · 义务](行为规范004.lean#L391) · [第 56 条 · 义务](行为规范004.lean#L395) · [第 62 条 · 倍数罚款](条文补录101.lean#L879) · [第 63 条 · 倍数罚款](条文补录101.lean#L893) |
| [内蒙古自治区城市房地产开发经营管理条例](原文/内蒙古自治区城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231) | 40 | [第 6 条 · 义务](行为规范004.lean#L402) · [第 9 条 · 义务](行为规范004.lean#L406) · [第 13 条 · 日数余量](条文补录001.lean#L1740) · [第 14 条 · 比例下限](条文补录101.lean#L907) · [第 16 条 · 日数余量](条文补录001.lean#L1753) · [第 17 条 · 日数余量](条文补录001.lean#L1767) · [第 18 条 · 义务](行为规范004.lean#L410) · [第 21 条 · 期限余量](数值规则.lean#L519) · [第 24 条 · 日数余量](条文补录001.lean#L1783) · [第 26 条 · 日数余量](条文补录001.lean#L1796) · [第 32 条 · 义务](行为规范004.lean#L414) · [第 34 条 · 日数余量](条文补录001.lean#L1809) · [第 36 条 · 任一情形](条文补录001.lean#L1823) · [第 37 条 · 罚款区间](条文补录001.lean#L1838) |
| [内蒙古自治区城镇供热条例](原文/内蒙古自治区城镇供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d) | 59 | [第 5 条 · 义务](行为规范004.lean#L421) · [第 8 条 · 义务](行为规范004.lean#L425) · [第 16 条 · 全部条件](条文补录001.lean#L1851) · [第 17 条 · 期限余量](数值规则.lean#L532) · [第 18 条 · 日数余量](条文补录001.lean#L1872) · [第 19 条 · 义务](行为规范004.lean#L429) · [第 21 条 · 提前量](条文补录101.lean#L920) · [第 24 条 · 义务](行为规范004.lean#L433) · [第 28 条 · 义务](行为规范004.lean#L437) · [第 34 条 · 日数余量](条文补录001.lean#L1885) · [第 36 条 · 任一情形](条文补录001.lean#L1901) · [第 37 条 · 义务](行为规范004.lean#L441) · [第 39 条 · 分项禁止](条文补录301.lean#L924) · [第 42 条 · 义务](行为规范004.lean#L445) · [第 43 条 · 义务](行为规范004.lean#L449) · [第 44 条 · 义务](行为规范004.lean#L453) · [第 47 条 · 义务](行为规范004.lean#L457) · [第 48 条 · 义务](行为规范004.lean#L461) · [第 51 条 · 罚款区间](条文补录001.lean#L1917) · [第 52 条 · 罚款区间](条文补录001.lean#L1930) · [第 53 条 · 罚款区间](条文补录001.lean#L1946) · [第 54 条 · 罚款上限](条文补录101.lean#L932) · [第 55 条 · 罚款区间](条文补录001.lean#L1959) · [第 56 条 · 罚款区间](条文补录001.lean#L1972) · [第 57 条 · 罚款区间](条文补录001.lean#L1985) |
| [内蒙古自治区城镇基本医疗保险条例](原文/内蒙古自治区城镇基本医疗保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8) | 58 | [第 14 条 · 期限余量](数值规则.lean#L546) · [第 22 条 · 义务](行为规范004.lean#L468) · [第 41 条 · 分项义务](条文补录301.lean#L943) · [第 42 条 · 分项义务](条文补录301.lean#L964) · [第 43 条 · 分项义务](条文补录301.lean#L984) · [第 44 条 · 义务](行为规范004.lean#L472) · [第 45 条 · 义务](行为规范004.lean#L476) · [第 50 条 · 任一情形](条文补录001.lean#L1998) · [第 51 条 · 义务](行为规范004.lean#L480) · [第 54 条 · 倍数罚款](条文补录101.lean#L947) · [第 55 条 · 罚款区间](条文补录001.lean#L2014) · [第 56 条 · 倍数罚款](条文补录101.lean#L961) · [第 57 条 · 倍数罚款](条文补录101.lean#L975) |
| [内蒙古自治区城镇绿化条例](原文/内蒙古自治区城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3) | 59 | [第 4 条 · 义务](行为规范004.lean#L487) · [第 6 条 · 义务](行为规范004.lean#L491) · [第 8 条 · 义务](行为规范004.lean#L495) · [第 14 条 · 禁止](行为规范004.lean#L499) · [第 31 条 · 义务](行为规范004.lean#L503) · [第 34 条 · 禁止](行为规范004.lean#L507) · [第 35 条 · 禁止](行为规范004.lean#L511) · [第 40 条 · 工作日数余量](条文补录001.lean#L2027) · [第 43 条 · 义务](行为规范004.lean#L515) · [第 44 条 · 禁止](行为规范004.lean#L519) · [第 45 条 · 禁止行为](条文补录001.lean#L2041) · [第 46 条 · 义务](行为规范004.lean#L523) · [第 47 条 · 义务](行为规范004.lean#L527) · [第 48 条 · 义务](行为规范004.lean#L531) · [第 50 条 · 罚款区间](数值规则.lean#L559) · [第 52 条 · 罚款区间](条文补录001.lean#L2063) · [第 53 条 · 倍数罚款](条文补录101.lean#L993) · [第 54 条 · 倍数罚款](条文补录101.lean#L1007) · [第 55 条 · 罚款区间](条文补录001.lean#L2076) · [第 59 条 · 施行日](条文补录001.lean#L2097) |
| [内蒙古自治区基层综合行政执法条例](原文/内蒙古自治区基层综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3) | 21 | [第 4 条 · 义务](行为规范001.lean#L708) · [第 8 条 · 数量下限](条文补录101.lean#L1021) · [第 9 条 · 义务](行为规范001.lean#L712) · [第 10 条 · 义务](行为规范001.lean#L716) · [第 11 条 · 义务](行为规范001.lean#L720) · [第 12 条 · 义务](行为规范001.lean#L724) · [第 13 条 · 义务](行为规范001.lean#L728) · [第 17 条 · 义务](行为规范001.lean#L732) |
| [内蒙古自治区大气污染防治条例](原文/内蒙古自治区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae) | 67 | [第 4 条 · 义务](行为规范001.lean#L739) · [第 6 条 · 义务](行为规范001.lean#L743) · [第 10 条 · 义务](行为规范001.lean#L747) · [第 16 条 · 数量下限](条文补录101.lean#L1033) · [第 20 条 · 义务](行为规范001.lean#L751) · [第 22 条 · 义务](行为规范001.lean#L755) · [第 27 条 · 义务](行为规范001.lean#L759) · [第 29 条 · 义务](行为规范001.lean#L763) · [第 31 条 · 义务](行为规范001.lean#L767) · [第 35 条 · 义务](行为规范001.lean#L771) · [第 41 条 · 义务](行为规范001.lean#L775) · [第 45 条 · 义务](行为规范001.lean#L779) · [第 46 条 · 义务](行为规范001.lean#L783) · [第 47 条 · 义务](行为规范001.lean#L787) · [第 48 条 · 义务](行为规范001.lean#L791) · [第 49 条 · 义务](行为规范001.lean#L795) · [第 51 条 · 义务](行为规范001.lean#L799) · [第 52 条 · 义务](行为规范001.lean#L803) · [第 53 条 · 义务](行为规范001.lean#L807) · [第 55 条 · 义务](行为规范001.lean#L811) · [第 57 条 · 义务](行为规范001.lean#L815) · [第 61 条 · 义务](行为规范001.lean#L819) |
| [内蒙古自治区大青山国家级自然保护区条例](原文/内蒙古自治区大青山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207) | 33 | [第 5 条 · 义务](行为规范001.lean#L826) · [第 16 条 · 义务](行为规范001.lean#L830) · [第 18 条 · 义务](行为规范001.lean#L834) · [第 28 条 · 义务](行为规范001.lean#L838) · [第 30 条 · 义务](行为规范001.lean#L842) |
| [内蒙古自治区奶业高质量发展促进条例](原文/内蒙古自治区奶业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223) | 49 | [第 8 条 · 义务](行为规范004.lean#L538) · [第 10 条 · 义务](行为规范004.lean#L542) · [第 11 条 · 义务](行为规范004.lean#L546) · [第 14 条 · 义务](行为规范004.lean#L550) · [第 16 条 · 义务](行为规范004.lean#L554) · [第 17 条 · 义务](行为规范004.lean#L558) · [第 18 条 · 义务](行为规范004.lean#L562) · [第 19 条 · 义务](行为规范004.lean#L566) · [第 20 条 · 义务](行为规范004.lean#L570) · [第 22 条 · 义务](行为规范004.lean#L574) · [第 24 条 · 义务](行为规范004.lean#L578) · [第 25 条 · 义务](行为规范004.lean#L582) · [第 28 条 · 义务](行为规范004.lean#L586) · [第 32 条 · 义务](行为规范004.lean#L590) · [第 36 条 · 义务](行为规范004.lean#L594) · [第 37 条 · 义务](行为规范004.lean#L598) · [第 38 条 · 义务](行为规范004.lean#L602) · [第 40 条 · 义务](行为规范004.lean#L606) · [第 41 条 · 义务](行为规范004.lean#L610) · [第 42 条 · 义务](行为规范004.lean#L614) · [第 43 条 · 义务](行为规范004.lean#L618) · [第 46 条 · 义务](行为规范004.lean#L622) · [第 49 条 · 施行日](条文补录001.lean#L2110) |
| [内蒙古自治区安全生产条例](原文/内蒙古自治区安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1) | 68 | [第 5 条 · 义务](行为规范004.lean#L629) · [第 8 条 · 义务](行为规范004.lean#L633) · [第 13 条 · 禁止行为](条文补录001.lean#L2123) · [第 15 条 · 义务](行为规范004.lean#L637) · [第 20 条 · 义务](行为规范004.lean#L641) · [第 22 条 · 义务](行为规范004.lean#L645) · [第 24 条 · 义务](行为规范004.lean#L649) · [第 25 条 · 义务](行为规范004.lean#L653) · [第 26 条 · 义务](行为规范004.lean#L657) · [第 28 条 · 义务](行为规范004.lean#L661) · [第 29 条 · 义务](行为规范004.lean#L665) · [第 30 条 · 任一情形](条文补录001.lean#L2140) · [第 33 条 · 分项义务](条文补录301.lean#L1003) · [第 36 条 · 义务](行为规范004.lean#L669) · [第 37 条 · 分项义务](条文补录301.lean#L1023) · [第 39 条 · 义务](行为规范004.lean#L673) · [第 40 条 · 义务](行为规范004.lean#L677) · [第 41 条 · 义务](行为规范004.lean#L681) · [第 45 条 · 义务](行为规范004.lean#L685) · [第 46 条 · 义务](行为规范004.lean#L689) · [第 47 条 · 义务](行为规范004.lean#L693) · [第 48 条 · 义务](行为规范004.lean#L697) · [第 49 条 · 义务](行为规范004.lean#L701) · [第 50 条 · 义务](行为规范004.lean#L705) · [第 51 条 · 工作日数余量](条文补录001.lean#L2159) · [第 52 条 · 义务](行为规范004.lean#L709) · [第 53 条 · 义务](行为规范004.lean#L713) · [第 54 条 · 义务](行为规范004.lean#L717) · [第 55 条 · 义务](行为规范004.lean#L721) · [第 57 条 · 义务](行为规范004.lean#L725) · [第 60 条 · 义务](行为规范004.lean#L729) · [第 63 条 · 罚款区间](条文补录001.lean#L2174) · [第 64 条 · 罚款区间](条文补录001.lean#L2189) · [第 65 条 · 罚款区间](数值规则.lean#L572) · [第 66 条 · 罚款上限](条文补录101.lean#L1044) |
| [内蒙古自治区宗教事务条例](原文/内蒙古自治区宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b) | 68 | [第 8 条 · 义务](行为规范004.lean#L736) · [第 9 条 · 日数余量](条文补录001.lean#L2207) · [第 13 条 · 期限余量](数值规则.lean#L585) · [第 15 条 · 分项义务](条文补录301.lean#L1044) · [第 17 条 · 日数余量](条文补录001.lean#L2222) · [第 18 条 · 日数余量](条文补录001.lean#L2235) · [第 20 条 · 义务](行为规范004.lean#L740) · [第 22 条 · 日数余量](条文补录001.lean#L2250) · [第 23 条 · 数量上限](条文补录101.lean#L1055) · [第 25 条 · 日数余量](条文补录001.lean#L2266) · [第 28 条 · 日数余量](条文补录001.lean#L2286) · [第 29 条 · 数量上限](条文补录101.lean#L1068) · [第 37 条 · 任一情形](条文补录001.lean#L2303) · [第 38 条 · 义务](行为规范004.lean#L744) · [第 42 条 · 日数余量](条文补录001.lean#L2319) · [第 43 条 · 义务](行为规范004.lean#L748) · [第 57 条 · 义务](行为规范004.lean#L752) · [第 58 条 · 分项义务](条文补录301.lean#L1063) · [第 59 条 · 分项义务](条文补录301.lean#L1084) · [第 60 条 · 倍数罚款](条文补录101.lean#L1081) |
| [内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法](原文/内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5) | 62 | [第 6 条 · 义务](行为规范004.lean#L759) · [第 7 条 · 义务](行为规范004.lean#L763) · [第 10 条 · 义务](行为规范004.lean#L767) · [第 13 条 · 义务](行为规范004.lean#L771) · [第 14 条 · 义务](行为规范004.lean#L775) · [第 15 条 · 义务](行为规范004.lean#L779) · [第 17 条 · 义务](行为规范004.lean#L783) · [第 18 条 · 义务](行为规范004.lean#L787) · [第 19 条 · 义务](行为规范004.lean#L791) · [第 20 条 · 义务](行为规范004.lean#L795) · [第 21 条 · 义务](行为规范004.lean#L799) · [第 22 条 · 义务](行为规范004.lean#L803) · [第 24 条 · 义务](行为规范004.lean#L807) · [第 25 条 · 义务](行为规范004.lean#L811) · [第 27 条 · 义务](行为规范004.lean#L815) · [第 28 条 · 义务](行为规范004.lean#L819) · [第 29 条 · 义务](行为规范004.lean#L823) · [第 30 条 · 义务](行为规范004.lean#L827) · [第 31 条 · 义务](行为规范004.lean#L831) · [第 32 条 · 义务](行为规范004.lean#L835) · [第 33 条 · 义务](行为规范004.lean#L839) · [第 37 条 · 义务](行为规范004.lean#L843) · [第 38 条 · 义务](行为规范004.lean#L847) · [第 39 条 · 义务](行为规范004.lean#L851) · [第 41 条 · 义务](行为规范004.lean#L855) · [第 42 条 · 义务](行为规范004.lean#L859) · [第 43 条 · 义务](行为规范004.lean#L863) · [第 44 条 · 义务](行为规范004.lean#L867) · [第 45 条 · 义务](行为规范004.lean#L871) · [第 47 条 · 义务](行为规范004.lean#L875) · [第 48 条 · 义务](行为规范004.lean#L879) · [第 49 条 · 义务](行为规范004.lean#L883) · [第 50 条 · 义务](行为规范004.lean#L887) · [第 51 条 · 义务](行为规范004.lean#L891) · [第 52 条 · 义务](行为规范004.lean#L895) · [第 53 条 · 义务](行为规范004.lean#L899) · [第 55 条 · 义务](行为规范004.lean#L903) · [第 57 条 · 义务](行为规范004.lean#L907) · [第 58 条 · 义务](行为规范004.lean#L911) · [第 62 条 · 施行日](条文补录001.lean#L2337) |
| [内蒙古自治区实施《中华人民共和国人民防空法》办法](原文/内蒙古自治区实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92) | 42 | [第 5 条 · 义务](行为规范001.lean#L849) · [第 9 条 · 义务](行为规范001.lean#L853) · [第 22 条 · 禁止](行为规范001.lean#L857) · [第 33 条 · 义务](行为规范001.lean#L861) · [第 38 条 · 罚款上限](条文补录101.lean#L1096) · [第 39 条 · 罚款上限](条文补录101.lean#L1107) |
| [内蒙古自治区实施《中华人民共和国体育法》办法](原文/内蒙古自治区实施《中华人民共和国体育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8) | 54 | [第 4 条 · 义务](行为规范004.lean#L918) · [第 7 条 · 义务](行为规范004.lean#L922) · [第 11 条 · 义务](行为规范004.lean#L926) · [第 13 条 · 义务](行为规范004.lean#L930) · [第 15 条 · 义务](行为规范004.lean#L934) · [第 16 条 · 义务](行为规范004.lean#L938) · [第 20 条 · 义务](行为规范004.lean#L942) · [第 23 条 · 义务](行为规范004.lean#L946) · [第 24 条 · 义务](行为规范004.lean#L950) · [第 25 条 · 义务](行为规范004.lean#L954) · [第 28 条 · 义务](行为规范004.lean#L958) · [第 30 条 · 义务](行为规范004.lean#L962) · [第 33 条 · 义务](行为规范004.lean#L966) · [第 40 条 · 义务](行为规范004.lean#L970) · [第 41 条 · 义务](行为规范004.lean#L974) · [第 42 条 · 义务](行为规范004.lean#L978) · [第 43 条 · 义务](行为规范004.lean#L982) · [第 44 条 · 义务](行为规范004.lean#L986) · [第 48 条 · 义务](行为规范004.lean#L990) · [第 54 条 · 施行日](条文补录001.lean#L2350) |
| [内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082) | 68 | [第 5 条 · 义务](行为规范001.lean#L868) · [第 6 条 · 义务](行为规范001.lean#L872) · [第 7 条 · 义务](行为规范001.lean#L876) · [第 9 条 · 分项义务](条文补录301.lean#L1102) · [第 14 条 · 义务](行为规范001.lean#L880) · [第 26 条 · 数量下限](条文补录101.lean#L1118) · [第 44 条 · 数量下限](条文补录101.lean#L1130) · [第 47 条 · 义务](行为规范001.lean#L884) · [第 48 条 · 义务](行为规范001.lean#L888) · [第 50 条 · 义务](行为规范001.lean#L892) · [第 58 条 · 义务](行为规范001.lean#L896) · [第 61 条 · 义务](行为规范001.lean#L900) · [第 62 条 · 义务](行为规范001.lean#L904) · [第 65 条 · 列举情形之一](条文补录301.lean#L1125) · [第 66 条 · 列举情形之一](条文补录301.lean#L1143) |
| [内蒙古自治区实施《中华人民共和国农村土地承包法》办法](原文/内蒙古自治区实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d) | 46 | [第 4 条 · 义务](行为规范004.lean#L997) · [第 15 条 · 数量下限](条文补录101.lean#L1141) · [第 19 条 · 列举情形之一](条文补录301.lean#L1166) · [第 20 条 · 数量上限](条文补录101.lean#L1154) · [第 22 条 · 期限余量](数值规则.lean#L599) · [第 24 条 · 日数余量](条文补录001.lean#L2363) · [第 27 条 · 义务](行为规范004.lean#L1001) · [第 32 条 · 任一情形](条文补录001.lean#L2379) · [第 33 条 · 列举情形之一](条文补录301.lean#L1186) · [第 40 条 · 日数余量](条文补录001.lean#L2396) |
| [内蒙古自治区实施《中华人民共和国反恐怖主义法》办法](原文/内蒙古自治区实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275) | 34 | [第 4 条 · 义务](行为规范004.lean#L1008) · [第 5 条 · 义务](行为规范004.lean#L1012) · [第 9 条 · 分项义务](条文补录301.lean#L1207) · [第 10 条 · 分项义务](条文补录301.lean#L1229) · [第 11 条 · 分项义务](条文补录301.lean#L1252) · [第 14 条 · 义务](行为规范004.lean#L1016) · [第 15 条 · 义务](行为规范004.lean#L1020) · [第 17 条 · 数量下限](条文补录101.lean#L1170) · [第 24 条 · 义务](行为规范004.lean#L1024) · [第 27 条 · 义务](行为规范004.lean#L1028) · [第 31 条 · 罚款区间](条文补录001.lean#L2409) · [第 32 条 · 罚款区间](数值规则.lean#L612) · [第 34 条 · 施行日](条文补录001.lean#L2422) |
| [内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法](原文/内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4) | 28 | [第 6 条 · 义务](行为规范001.lean#L911) · [第 22 条 · 义务](行为规范001.lean#L915) · [第 23 条 · 义务](行为规范001.lean#L919) |
| [内蒙古自治区实施《中华人民共和国土地管理法》办法](原文/内蒙古自治区实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09) | 75 | [第 4 条 · 义务](行为规范004.lean#L1035) · [第 6 条 · 义务](行为规范004.lean#L1039) · [第 7 条 · 义务](行为规范004.lean#L1043) · [第 28 条 · 数量下限](条文补录101.lean#L1186) · [第 29 条 · 义务](行为规范004.lean#L1047) · [第 30 条 · 义务](行为规范004.lean#L1051) · [第 31 条 · 数量下限](条文补录101.lean#L1198) · [第 32 条 · 日数余量](条文补录001.lean#L2435) · [第 35 条 · 义务](行为规范004.lean#L1055) · [第 36 条 · 期限余量](数值规则.lean#L625) · [第 37 条 · 义务](行为规范004.lean#L1059) · [第 46 条 · 义务](行为规范004.lean#L1063) · [第 48 条 · 义务](行为规范004.lean#L1067) · [第 50 条 · 数量上限](条文补录101.lean#L1210) · [第 55 条 · 数量下限](条文补录101.lean#L1223) · [第 56 条 · 任一情形](条文补录001.lean#L2449) · [第 65 条 · 义务](行为规范004.lean#L1071) · [第 66 条 · 义务](行为规范004.lean#L1075) · [第 73 条 · 日数余量](条文补录001.lean#L2469) · [第 74 条 · 任一情形](条文补录001.lean#L2482) |
| [内蒙古自治区实施《中华人民共和国妇女权益保障法》办法](原文/内蒙古自治区实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98) | 70 | [第 20 条 · 禁止行为](条文补录001.lean#L2503) · [第 21 条 · 禁止行为](条文补录001.lean#L2519) · [第 22 条 · 分项禁止](条文补录301.lean#L1273) · [第 25 条 · 义务](行为规范004.lean#L1082) · [第 30 条 · 义务](行为规范004.lean#L1086) · [第 35 条 · 义务](行为规范004.lean#L1090) · [第 39 条 · 义务](行为规范004.lean#L1094) · [第 41 条 · 义务](行为规范004.lean#L1098) · [第 43 条 · 义务](行为规范004.lean#L1102) · [第 45 条 · 义务](行为规范004.lean#L1106) · [第 47 条 · 义务](行为规范004.lean#L1110) · [第 55 条 · 义务](行为规范004.lean#L1114) · [第 62 条 · 期限余量](数值规则.lean#L640) · [第 70 条 · 施行日](条文补录001.lean#L2536) |
| [内蒙古自治区实施《中华人民共和国工会法》办法](原文/内蒙古自治区实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733) | 50 | [第 13 条 · 禁止](行为规范005.lean#L12) · [第 16 条 · 数量上限](条文补录101.lean#L1235) · [第 50 条 · 施行日](条文补录001.lean#L2549) |
| [内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法](原文/内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254) | 23 | [第 6 条 · 义务](行为规范001.lean#L926) · [第 11 条 · 义务](行为规范001.lean#L930) |
| [内蒙古自治区实施《中华人民共和国教师法》办法](原文/内蒙古自治区实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d) | 26 | [第 7 条 · 义务](行为规范001.lean#L937) · [第 10 条 · 义务](行为规范001.lean#L941) · [第 15 条 · 义务](行为规范001.lean#L945) · [第 18 条 · 义务](行为规范001.lean#L949) · [第 19 条 · 义务](行为规范001.lean#L953) |
| [内蒙古自治区实施《中华人民共和国村民委员会组织法》办法](原文/内蒙古自治区实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7) | 65 | [第 14 条 · 分项义务](条文补录301.lean#L1295) · [第 17 条 · 年满周岁](条文补录101.lean#L1248) · [第 20 条 · 期限余量](数值规则.lean#L654) · [第 22 条 · 全部条件](条文补录001.lean#L2562) · [第 23 条 · 过半数](条文补录101.lean#L1260) · [第 29 条 · 数量上限](条文补录101.lean#L1274) · [第 35 条 · 过半数](条文补录101.lean#L1288) · [第 36 条 · 日数余量](条文补录002.lean#L14) · [第 37 条 · 日数余量](条文补录002.lean#L27) · [第 42 条 · 日数余量](条文补录002.lean#L40) · [第 45 条 · 过半数](条文补录101.lean#L1301) · [第 48 条 · 提前量](条文补录101.lean#L1316) · [第 52 条 · 过半数](条文补录101.lean#L1331) · [第 53 条 · 过半数](条文补录101.lean#L1345) · [第 54 条 · 义务](行为规范005.lean#L19) · [第 59 条 · 义务](行为规范005.lean#L23) · [第 63 条 · 义务](行为规范005.lean#L27) |
| [内蒙古自治区实施《中华人民共和国森林法》办法](原文/内蒙古自治区实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2) | 56 | [第 4 条 · 义务](行为规范005.lean#L34) · [第 9 条 · 义务](行为规范005.lean#L38) · [第 10 条 · 义务](行为规范005.lean#L42) · [第 12 条 · 义务](行为规范005.lean#L46) · [第 18 条 · 数量上限](条文补录101.lean#L1360) · [第 22 条 · 义务](行为规范005.lean#L50) · [第 23 条 · 义务](行为规范005.lean#L54) · [第 24 条 · 义务](行为规范005.lean#L58) · [第 29 条 · 义务](行为规范005.lean#L62) · [第 30 条 · 义务](行为规范005.lean#L66) · [第 32 条 · 义务](行为规范005.lean#L70) · [第 33 条 · 义务](行为规范005.lean#L74) · [第 34 条 · 义务](行为规范005.lean#L78) · [第 36 条 · 义务](行为规范005.lean#L82) · [第 38 条 · 义务](行为规范005.lean#L86) · [第 44 条 · 期限余量](数值规则.lean#L668) · [第 47 条 · 义务](行为规范005.lean#L90) · [第 51 条 · 义务](行为规范005.lean#L94) · [第 56 条 · 施行日](条文补录002.lean#L54) |
| [内蒙古自治区实施《中华人民共和国残疾人保障法》办法](原文/内蒙古自治区实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c) | 56 | [第 4 条 · 义务](行为规范005.lean#L101) · [第 5 条 · 义务](行为规范005.lean#L105) · [第 10 条 · 义务](行为规范005.lean#L109) · [第 12 条 · 义务](行为规范005.lean#L113) · [第 13 条 · 义务](行为规范005.lean#L117) · [第 14 条 · 义务](行为规范005.lean#L121) · [第 16 条 · 义务](行为规范005.lean#L125) · [第 18 条 · 义务](行为规范005.lean#L129) · [第 19 条 · 义务](行为规范005.lean#L133) · [第 20 条 · 义务](行为规范005.lean#L137) · [第 21 条 · 义务](行为规范005.lean#L141) · [第 22 条 · 义务](行为规范005.lean#L145) · [第 24 条 · 义务](行为规范005.lean#L149) · [第 26 条 · 义务](行为规范005.lean#L153) · [第 30 条 · 义务](行为规范005.lean#L157) · [第 31 条 · 义务](行为规范005.lean#L161) · [第 34 条 · 义务](行为规范005.lean#L165) · [第 35 条 · 义务](行为规范005.lean#L169) · [第 38 条 · 义务](行为规范005.lean#L173) · [第 41 条 · 义务](行为规范005.lean#L177) · [第 44 条 · 义务](行为规范005.lean#L181) · [第 46 条 · 义务](行为规范005.lean#L185) · [第 56 条 · 施行日](条文补录002.lean#L67) |
| [内蒙古自治区实施《中华人民共和国母婴保健法》办法](原文/内蒙古自治区实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8) | 32 | [第 5 条 · 义务](行为规范005.lean#L192) · [第 6 条 · 义务](行为规范005.lean#L196) · [第 13 条 · 任一情形](条文补录002.lean#L80) · [第 18 条 · 义务](行为规范005.lean#L200) · [第 25 条 · 日数余量](条文补录002.lean#L100) · [第 26 条 · 期限余量](数值规则.lean#L681) · [第 28 条 · 义务](行为规范005.lean#L204) |
| [内蒙古自治区实施《中华人民共和国水法》办法](原文/内蒙古自治区实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90) | 40 | [第 8 条 · 义务](行为规范001.lean#L960) · [第 10 条 · 义务](行为规范001.lean#L964) · [第 20 条 · 义务](行为规范001.lean#L968) · [第 22 条 · 义务](行为规范001.lean#L972) · [第 23 条 · 义务](行为规范001.lean#L976) · [第 25 条 · 义务](行为规范001.lean#L980) · [第 27 条 · 义务](行为规范001.lean#L984) · [第 31 条 · 义务](行为规范001.lean#L988) · [第 34 条 · 义务](行为规范001.lean#L992) · [第 35 条 · 义务](行为规范001.lean#L996) |
| [内蒙古自治区实施《中华人民共和国消费者权益保护法》办法](原文/内蒙古自治区实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050) | 66 | [第 3 条 · 义务](行为规范005.lean#L211) · [第 15 条 · 日数余量](条文补录002.lean#L114) · [第 23 条 · 分项禁止](条文补录301.lean#L1322) · [第 28 条 · 日数余量](条文补录002.lean#L130) · [第 30 条 · 任一情形](条文补录002.lean#L147) · [第 31 条 · 数量下限](条文补录101.lean#L1372) · [第 37 条 · 义务](行为规范005.lean#L215) · [第 40 条 · 日数余量](条文补录002.lean#L169) · [第 42 条 · 任一情形](条文补录002.lean#L185) · [第 45 条 · 期限余量](数值规则.lean#L695) · [第 52 条 · 工作日数余量](条文补录002.lean#L205) · [第 53 条 · 工作日数余量](条文补录002.lean#L220) · [第 55 条 · 工作日数余量](条文补录002.lean#L233) · [第 58 条 · 义务](行为规范005.lean#L219) · [第 60 条 · 任一情形](条文补录002.lean#L247) |
| [内蒙古自治区实施《中华人民共和国献血法》办法](原文/内蒙古自治区实施《中华人民共和国献血法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a) | 21 | [第 8 条 · 义务](行为规范005.lean#L226) · [第 10 条 · 义务](行为规范005.lean#L230) · [第 19 条 · 罚款区间](数值规则.lean#L712) |
| [内蒙古自治区实施《中华人民共和国节约能源法》办法](原文/内蒙古自治区实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869) | 57 | [第 7 条 · 义务](行为规范001.lean#L1003) · [第 9 条 · 义务](行为规范001.lean#L1007) · [第 11 条 · 义务](行为规范001.lean#L1011) · [第 12 条 · 义务](行为规范001.lean#L1015) · [第 13 条 · 义务](行为规范001.lean#L1019) · [第 17 条 · 禁止](行为规范001.lean#L1023) · [第 20 条 · 义务](行为规范001.lean#L1027) · [第 24 条 · 义务](行为规范001.lean#L1031) · [第 26 条 · 义务](行为规范001.lean#L1035) · [第 27 条 · 义务](行为规范001.lean#L1039) · [第 29 条 · 义务](行为规范001.lean#L1043) · [第 30 条 · 义务](行为规范001.lean#L1047) · [第 31 条 · 义务](行为规范001.lean#L1051) · [第 35 条 · 义务](行为规范001.lean#L1055) · [第 40 条 · 义务](行为规范001.lean#L1059) · [第 41 条 · 义务](行为规范001.lean#L1063) · [第 42 条 · 义务](行为规范001.lean#L1067) · [第 44 条 · 义务](行为规范001.lean#L1071) · [第 47 条 · 义务](行为规范001.lean#L1075) · [第 48 条 · 义务](行为规范001.lean#L1079) · [第 51 条 · 义务](行为规范001.lean#L1083) |
| [内蒙古自治区实施《中华人民共和国药品管理法》办法](原文/内蒙古自治区实施《中华人民共和国药品管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0) | 44 | [第 5 条 · 义务](行为规范005.lean#L237) · [第 14 条 · 数量下限](条文补录101.lean#L1385) · [第 16 条 · 义务](行为规范005.lean#L241) · [第 20 条 · 禁止](行为规范005.lean#L245) · [第 23 条 · 义务](行为规范005.lean#L249) · [第 24 条 · 期限余量](数值规则.lean#L725) · [第 25 条 · 禁止](行为规范005.lean#L253) · [第 26 条 · 禁止](行为规范005.lean#L257) · [第 30 条 · 罚款上限](条文补录101.lean#L1396) · [第 32 条 · 罚款区间](条文补录002.lean#L264) · [第 33 条 · 罚款区间](条文补录002.lean#L277) |
| [内蒙古自治区实施《中华人民共和国行政复议法》办法](原文/内蒙古自治区实施《中华人民共和国行政复议法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4) | 31 | [第 4 条 · 义务](行为规范005.lean#L264) · [第 6 条 · 义务](行为规范005.lean#L268) · [第 9 条 · 义务](行为规范005.lean#L272) · [第 13 条 · 分项义务](条文补录301.lean#L1344) · [第 14 条 · 分项义务](条文补录301.lean#L1364) · [第 15 条 · 日数余量](条文补录002.lean#L290) · [第 16 条 · 义务](行为规范005.lean#L276) · [第 17 条 · 分项义务](条文补录301.lean#L1384) · [第 19 条 · 期限余量](数值规则.lean#L739) · [第 20 条 · 数量下限](条文补录101.lean#L1407) · [第 26 条 · 分项义务](条文补录301.lean#L1404) · [第 27 条 · 义务](行为规范005.lean#L280) · [第 29 条 · 任一情形](条文补录002.lean#L307) · [第 31 条 · 施行日](条文补录002.lean#L322) |
| [内蒙古自治区实施《中华人民共和国道路交通安全法》办法](原文/内蒙古自治区实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e) | 74 | [第 3 条 · 义务](行为规范005.lean#L287) · [第 6 条 · 义务](行为规范005.lean#L291) · [第 7 条 · 义务](行为规范005.lean#L295) · [第 8 条 · 分项义务](条文补录301.lean#L1425) · [第 10 条 · 期限余量](数值规则.lean#L752) · [第 11 条 · 日数余量](条文补录002.lean#L335) · [第 12 条 · 义务](行为规范005.lean#L299) · [第 14 条 · 数量上限](条文补录101.lean#L1418) · [第 16 条 · 义务](行为规范005.lean#L303) · [第 22 条 · 日数余量](条文补录002.lean#L348) · [第 26 条 · 日数余量](条文补录002.lean#L362) · [第 32 条 · 禁止](行为规范005.lean#L307) · [第 35 条 · 分项义务](条文补录301.lean#L1445) · [第 36 条 · 分项义务](条文补录301.lean#L1463) · [第 37 条 · 分项义务](条文补录301.lean#L1481) · [第 39 条 · 分项义务](条文补录301.lean#L1498) · [第 57 条 · 任一情形](条文补录002.lean#L375) · [第 58 条 · 列举情形之一](条文补录301.lean#L1515) · [第 59 条 · 列举情形之一](条文补录301.lean#L1543) · [第 60 条 · 任一情形](条文补录002.lean#L392) · [第 61 条 · 列举情形之一](条文补录301.lean#L1572) · [第 62 条 · 任一情形](条文补录002.lean#L416) · [第 63 条 · 任一情形](条文补录002.lean#L437) · [第 69 条 · 列举情形之一](条文补录301.lean#L1604) · [第 70 条 · 列举情形之一](条文补录301.lean#L1626) |
| [内蒙古自治区实施《中华人民共和国防洪法》办法](原文/内蒙古自治区实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b) | 45 | [第 4 条 · 义务](行为规范001.lean#L1090) · [第 13 条 · 义务](行为规范001.lean#L1094) · [第 22 条 · 义务](行为规范001.lean#L1098) · [第 33 条 · 义务](行为规范001.lean#L1102) |
| [内蒙古自治区实施《中华人民共和国集会游行示威法》办法](原文/内蒙古自治区实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee) | 26 | [第 13 条 · 任一情形](条文补录002.lean#L458) · [第 14 条 · 期限余量](数值规则.lean#L767) · [第 16 条 · 禁止](行为规范005.lean#L314) |
| [内蒙古自治区家庭教育促进条例](原文/内蒙古自治区家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86) | 53 | [第 6 条 · 义务](行为规范005.lean#L321) · [第 7 条 · 义务](行为规范005.lean#L325) · [第 26 条 · 义务](行为规范005.lean#L329) · [第 27 条 · 义务](行为规范005.lean#L333) · [第 28 条 · 义务](行为规范005.lean#L337) · [第 29 条 · 义务](行为规范005.lean#L341) · [第 30 条 · 义务](行为规范005.lean#L345) · [第 31 条 · 义务](行为规范005.lean#L349) · [第 35 条 · 义务](行为规范005.lean#L353) · [第 40 条 · 义务](行为规范005.lean#L357) · [第 53 条 · 施行日](条文补录002.lean#L475) |
| [内蒙古自治区就业促进条例](原文/内蒙古自治区就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58) | 44 | [第 4 条 · 义务](行为规范002.lean#L12) · [第 10 条 · 义务](行为规范002.lean#L16) · [第 12 条 · 义务](行为规范002.lean#L20) · [第 15 条 · 义务](行为规范002.lean#L24) · [第 16 条 · 年满周岁](条文补录101.lean#L1429) · [第 20 条 · 义务](行为规范002.lean#L28) · [第 21 条 · 义务](行为规范002.lean#L32) · [第 27 条 · 义务](行为规范002.lean#L36) · [第 28 条 · 义务](行为规范002.lean#L40) · [第 31 条 · 义务](行为规范002.lean#L44) · [第 37 条 · 义务](行为规范002.lean#L48) |
| [内蒙古自治区工会劳动法律监督条例](原文/内蒙古自治区工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a) | 39 | [第 5 条 · 义务](行为规范005.lean#L364) · [第 7 条 · 义务](行为规范005.lean#L368) · [第 11 条 · 分项义务](条文补录301.lean#L1646) · [第 12 条 · 分项义务](条文补录301.lean#L1669) · [第 13 条 · 分项义务](条文补录301.lean#L1689) · [第 14 条 · 分项义务](条文补录301.lean#L1712) · [第 19 条 · 工作日数余量](条文补录002.lean#L488) · [第 20 条 · 工作日数余量](条文补录002.lean#L501) · [第 21 条 · 工作日数余量](条文补录002.lean#L516) · [第 22 条 · 工作日数余量](条文补录002.lean#L530) · [第 23 条 · 任一情形](条文补录002.lean#L543) · [第 24 条 · 期限余量](数值规则.lean#L780) · [第 26 条 · 工作日数余量](条文补录002.lean#L559) · [第 30 条 · 义务](行为规范005.lean#L372) · [第 34 条 · 罚款区间](条文补录002.lean#L572) |
| [内蒙古自治区建设国家向北开放重要桥头堡促进条例](原文/内蒙古自治区建设国家向北开放重要桥头堡促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860) | 86 | [第 9 条 · 义务](行为规范005.lean#L379) · [第 11 条 · 义务](行为规范005.lean#L383) · [第 15 条 · 义务](行为规范005.lean#L387) · [第 22 条 · 义务](行为规范005.lean#L391) · [第 23 条 · 义务](行为规范005.lean#L395) · [第 32 条 · 义务](行为规范005.lean#L399) · [第 40 条 · 义务](行为规范005.lean#L403) · [第 42 条 · 义务](行为规范005.lean#L407) · [第 44 条 · 义务](行为规范005.lean#L411) · [第 45 条 · 义务](行为规范005.lean#L415) · [第 48 条 · 义务](行为规范005.lean#L419) · [第 52 条 · 义务](行为规范005.lean#L423) · [第 53 条 · 义务](行为规范005.lean#L427) · [第 55 条 · 义务](行为规范005.lean#L431) · [第 56 条 · 义务](行为规范005.lean#L435) · [第 68 条 · 义务](行为规范005.lean#L439) · [第 74 条 · 义务](行为规范005.lean#L443) · [第 75 条 · 义务](行为规范005.lean#L447) · [第 76 条 · 义务](行为规范005.lean#L451) · [第 83 条 · 义务](行为规范005.lean#L455) · [第 86 条 · 施行日](条文补录002.lean#L588) |
| [内蒙古自治区建设国家重要农畜产品生产基地促进条例](原文/内蒙古自治区建设国家重要农畜产品生产基地促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478) | 79 | [第 12 条 · 义务](行为规范005.lean#L462) · [第 13 条 · 义务](行为规范005.lean#L466) · [第 14 条 · 义务](行为规范005.lean#L470) · [第 15 条 · 义务](行为规范005.lean#L474) · [第 17 条 · 义务](行为规范005.lean#L478) · [第 18 条 · 义务](行为规范005.lean#L482) · [第 19 条 · 义务](行为规范005.lean#L486) · [第 20 条 · 义务](行为规范005.lean#L490) · [第 21 条 · 义务](行为规范005.lean#L494) · [第 22 条 · 义务](行为规范005.lean#L498) · [第 23 条 · 义务](行为规范005.lean#L502) · [第 26 条 · 义务](行为规范005.lean#L506) · [第 28 条 · 义务](行为规范005.lean#L510) · [第 29 条 · 义务](行为规范005.lean#L514) · [第 30 条 · 义务](行为规范005.lean#L518) · [第 31 条 · 义务](行为规范005.lean#L522) · [第 32 条 · 义务](行为规范005.lean#L526) · [第 33 条 · 义务](行为规范005.lean#L530) · [第 34 条 · 义务](行为规范005.lean#L534) · [第 35 条 · 义务](行为规范005.lean#L538) · [第 36 条 · 义务](行为规范005.lean#L542) · [第 37 条 · 义务](行为规范005.lean#L546) · [第 39 条 · 义务](行为规范005.lean#L550) · [第 40 条 · 义务](行为规范005.lean#L554) · [第 41 条 · 义务](行为规范005.lean#L558) · [第 43 条 · 义务](行为规范005.lean#L562) · [第 44 条 · 义务](行为规范005.lean#L566) · [第 45 条 · 义务](行为规范005.lean#L570) · [第 47 条 · 义务](行为规范005.lean#L574) · [第 49 条 · 义务](行为规范005.lean#L578) · [第 50 条 · 义务](行为规范005.lean#L582) · [第 52 条 · 义务](行为规范005.lean#L586) · [第 53 条 · 义务](行为规范005.lean#L590) · [第 55 条 · 义务](行为规范005.lean#L594) · [第 58 条 · 义务](行为规范005.lean#L598) · [第 63 条 · 义务](行为规范005.lean#L602) · [第 65 条 · 义务](行为规范005.lean#L606) · [第 66 条 · 义务](行为规范005.lean#L610) · [第 67 条 · 义务](行为规范005.lean#L614) · [第 69 条 · 义务](行为规范005.lean#L618) · [第 71 条 · 义务](行为规范005.lean#L622) · [第 72 条 · 义务](行为规范005.lean#L626) · [第 74 条 · 义务](行为规范005.lean#L630) · [第 76 条 · 义务](行为规范005.lean#L634) · [第 79 条 · 施行日](条文补录002.lean#L601) |
| [内蒙古自治区建设国家重要能源和战略资源基地促进条例](原文/内蒙古自治区建设国家重要能源和战略资源基地促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825) | 79 | [第 6 条 · 义务](行为规范005.lean#L641) · [第 7 条 · 义务](行为规范005.lean#L645) · [第 31 条 · 义务](行为规范005.lean#L649) · [第 43 条 · 义务](行为规范005.lean#L653) · [第 65 条 · 义务](行为规范005.lean#L657) · [第 66 条 · 义务](行为规范005.lean#L661) · [第 68 条 · 义务](行为规范005.lean#L665) · [第 75 条 · 义务](行为规范005.lean#L669) · [第 79 条 · 施行日](条文补录002.lean#L614) |
| [内蒙古自治区建设我国北方重要生态安全屏障促进条例](原文/内蒙古自治区建设我国北方重要生态安全屏障促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a) | 99 | [第 9 条 · 义务](行为规范005.lean#L676) · [第 16 条 · 义务](行为规范005.lean#L680) · [第 21 条 · 义务](行为规范005.lean#L684) · [第 22 条 · 义务](行为规范005.lean#L688) · [第 23 条 · 义务](行为规范005.lean#L692) · [第 24 条 · 义务](行为规范005.lean#L696) · [第 25 条 · 义务](行为规范005.lean#L700) · [第 27 条 · 义务](行为规范005.lean#L704) · [第 28 条 · 义务](行为规范005.lean#L708) · [第 32 条 · 义务](行为规范005.lean#L712) · [第 39 条 · 义务](行为规范005.lean#L716) · [第 40 条 · 义务](行为规范005.lean#L720) · [第 42 条 · 义务](行为规范005.lean#L724) · [第 43 条 · 义务](行为规范005.lean#L728) · [第 44 条 · 义务](行为规范005.lean#L732) · [第 45 条 · 义务](行为规范005.lean#L736) · [第 47 条 · 义务](行为规范005.lean#L740) · [第 48 条 · 义务](行为规范005.lean#L744) · [第 49 条 · 义务](行为规范005.lean#L748) · [第 51 条 · 义务](行为规范005.lean#L752) · [第 52 条 · 义务](行为规范005.lean#L756) · [第 54 条 · 义务](行为规范005.lean#L760) · [第 55 条 · 义务](行为规范005.lean#L764) · [第 58 条 · 义务](行为规范005.lean#L768) · [第 60 条 · 义务](行为规范005.lean#L772) · [第 64 条 · 义务](行为规范005.lean#L776) · [第 65 条 · 义务](行为规范005.lean#L780) · [第 67 条 · 义务](行为规范005.lean#L784) · [第 68 条 · 义务](行为规范005.lean#L788) · [第 69 条 · 义务](行为规范005.lean#L792) · [第 70 条 · 义务](行为规范005.lean#L796) · [第 71 条 · 义务](行为规范005.lean#L800) · [第 72 条 · 义务](行为规范005.lean#L804) · [第 73 条 · 义务](行为规范005.lean#L808) · [第 74 条 · 义务](行为规范005.lean#L812) · [第 75 条 · 义务](行为规范005.lean#L816) · [第 79 条 · 义务](行为规范005.lean#L820) · [第 80 条 · 义务](行为规范005.lean#L824) · [第 81 条 · 义务](行为规范005.lean#L828) · [第 83 条 · 义务](行为规范005.lean#L832) · [第 84 条 · 义务](行为规范005.lean#L836) · [第 85 条 · 义务](行为规范005.lean#L840) · [第 86 条 · 义务](行为规范005.lean#L844) · [第 87 条 · 义务](行为规范005.lean#L848) · [第 88 条 · 义务](行为规范005.lean#L852) · [第 91 条 · 义务](行为规范005.lean#L856) · [第 92 条 · 义务](行为规范005.lean#L860) · [第 93 条 · 义务](行为规范005.lean#L864) · [第 94 条 · 义务](行为规范005.lean#L868) · [第 99 条 · 施行日](条文补录002.lean#L627) |
| [内蒙古自治区引绰济辽工程管理和保护条例](原文/内蒙古自治区引绰济辽工程管理和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb) | 28 | [第 5 条 · 义务](行为规范005.lean#L875) · [第 9 条 · 义务](行为规范005.lean#L879) · [第 13 条 · 禁止行为](条文补录002.lean#L640) · [第 17 条 · 义务](行为规范005.lean#L883) · [第 22 条 · 义务](行为规范005.lean#L887) · [第 23 条 · 义务](行为规范005.lean#L891) · [第 25 条 · 罚款区间](数值规则.lean#L794) · [第 26 条 · 罚款区间](条文补录002.lean#L657) · [第 28 条 · 施行日](条文补录002.lean#L672) |
| [内蒙古自治区征兵工作条例](原文/内蒙古自治区征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1) | 41 | [第 9 条 · 义务](行为规范005.lean#L898) · [第 10 条 · 义务](行为规范005.lean#L902) · [第 12 条 · 义务](行为规范005.lean#L906) · [第 22 条 · 数量下限](条文补录101.lean#L1447) · [第 28 条 · 义务](行为规范005.lean#L910) · [第 29 条 · 义务](行为规范005.lean#L914) · [第 31 条 · 义务](行为规范005.lean#L918) · [第 35 条 · 罚款区间](数值规则.lean#L807) · [第 36 条 · 罚款区间](条文补录002.lean#L685) · [第 37 条 · 罚款区间](条文补录002.lean#L699) · [第 38 条 · 罚款上限](条文补录101.lean#L1459) · [第 41 条 · 施行日](条文补录002.lean#L713) |
| [内蒙古自治区志愿服务条例](原文/内蒙古自治区志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a) | 57 | [第 4 条 · 义务](行为规范002.lean#L55) · [第 14 条 · 分项义务](条文补录301.lean#L1730) · [第 19 条 · 分项义务](条文补录301.lean#L1750) · [第 22 条 · 义务](行为规范002.lean#L59) · [第 29 条 · 义务](行为规范002.lean#L63) · [第 30 条 · 列举情形之一](条文补录301.lean#L1774) · [第 32 条 · 义务](行为规范002.lean#L67) · [第 43 条 · 义务](行为规范002.lean#L71) · [第 44 条 · 义务](行为规范002.lean#L75) · [第 45 条 · 义务](行为规范002.lean#L79) · [第 51 条 · 义务](行为规范002.lean#L83) |
| [内蒙古自治区教育条例](原文/内蒙古自治区教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9) | 111 | [第 7 条 · 义务](行为规范006.lean#L12) · [第 8 条 · 义务](行为规范006.lean#L16) · [第 12 条 · 义务](行为规范006.lean#L20) · [第 14 条 · 义务](行为规范006.lean#L24) · [第 15 条 · 义务](行为规范006.lean#L28) · [第 16 条 · 义务](行为规范006.lean#L32) · [第 18 条 · 义务](行为规范006.lean#L36) · [第 19 条 · 义务](行为规范006.lean#L40) · [第 25 条 · 义务](行为规范006.lean#L44) · [第 27 条 · 义务](行为规范006.lean#L48) · [第 28 条 · 义务](行为规范006.lean#L52) · [第 29 条 · 义务](行为规范006.lean#L56) · [第 30 条 · 义务](行为规范006.lean#L60) · [第 31 条 · 义务](行为规范006.lean#L64) · [第 32 条 · 义务](行为规范006.lean#L68) · [第 33 条 · 数量下限](条文补录101.lean#L1470) · [第 37 条 · 义务](行为规范006.lean#L72) · [第 39 条 · 义务](行为规范006.lean#L76) · [第 40 条 · 义务](行为规范006.lean#L80) · [第 41 条 · 义务](行为规范006.lean#L84) · [第 43 条 · 义务](行为规范006.lean#L88) · [第 44 条 · 义务](行为规范006.lean#L92) · [第 47 条 · 义务](行为规范006.lean#L96) · [第 48 条 · 义务](行为规范006.lean#L100) · [第 49 条 · 义务](行为规范006.lean#L104) · [第 50 条 · 义务](行为规范006.lean#L108) · [第 51 条 · 义务](行为规范006.lean#L112) · [第 54 条 · 义务](行为规范006.lean#L116) · [第 56 条 · 义务](行为规范006.lean#L120) · [第 59 条 · 义务](行为规范006.lean#L124) · [第 60 条 · 义务](行为规范006.lean#L128) · [第 61 条 · 义务](行为规范006.lean#L132) · [第 62 条 · 义务](行为规范006.lean#L136) · [第 64 条 · 义务](行为规范006.lean#L140) · [第 66 条 · 义务](行为规范006.lean#L144) · [第 67 条 · 义务](行为规范006.lean#L148) · [第 68 条 · 义务](行为规范006.lean#L152) · [第 75 条 · 义务](行为规范006.lean#L156) · [第 82 条 · 义务](行为规范006.lean#L160) · [第 86 条 · 义务](行为规范006.lean#L164) · [第 87 条 · 义务](行为规范006.lean#L168) · [第 88 条 · 义务](行为规范006.lean#L172) · [第 89 条 · 义务](行为规范006.lean#L176) · [第 92 条 · 义务](行为规范006.lean#L180) · [第 93 条 · 义务](行为规范006.lean#L184) · [第 94 条 · 义务](行为规范006.lean#L188) · [第 96 条 · 义务](行为规范006.lean#L192) · [第 97 条 · 义务](行为规范006.lean#L196) · [第 98 条 · 义务](行为规范006.lean#L200) · [第 99 条 · 义务](行为规范006.lean#L204) · [第 100 条 · 义务](行为规范006.lean#L208) · [第 101 条 · 禁止行为](条文补录002.lean#L726) · [第 102 条 · 义务](行为规范006.lean#L212) · [第 103 条 · 义务](行为规范006.lean#L216) · [第 104 条 · 义务](行为规范006.lean#L220) |
| [内蒙古自治区数字经济促进条例](原文/内蒙古自治区数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d) | 77 | [第 7 条 · 义务](行为规范006.lean#L227) · [第 8 条 · 义务](行为规范006.lean#L231) · [第 13 条 · 义务](行为规范006.lean#L235) · [第 14 条 · 义务](行为规范006.lean#L239) · [第 15 条 · 义务](行为规范006.lean#L243) · [第 16 条 · 义务](行为规范006.lean#L247) · [第 19 条 · 义务](行为规范006.lean#L251) · [第 20 条 · 义务](行为规范006.lean#L255) · [第 26 条 · 义务](行为规范006.lean#L259) · [第 27 条 · 义务](行为规范006.lean#L263) · [第 28 条 · 义务](行为规范006.lean#L267) · [第 30 条 · 义务](行为规范006.lean#L271) · [第 35 条 · 义务](行为规范006.lean#L275) · [第 36 条 · 义务](行为规范006.lean#L279) · [第 38 条 · 义务](行为规范006.lean#L283) · [第 44 条 · 义务](行为规范006.lean#L287) · [第 46 条 · 义务](行为规范006.lean#L291) · [第 47 条 · 义务](行为规范006.lean#L295) · [第 49 条 · 义务](行为规范006.lean#L299) · [第 50 条 · 义务](行为规范006.lean#L303) · [第 51 条 · 义务](行为规范006.lean#L307) · [第 53 条 · 义务](行为规范006.lean#L311) · [第 54 条 · 义务](行为规范006.lean#L315) · [第 55 条 · 义务](行为规范006.lean#L319) · [第 57 条 · 义务](行为规范006.lean#L323) · [第 62 条 · 义务](行为规范006.lean#L327) · [第 63 条 · 义务](行为规范006.lean#L331) · [第 65 条 · 义务](行为规范006.lean#L335) · [第 68 条 · 义务](行为规范006.lean#L339) · [第 69 条 · 义务](行为规范006.lean#L343) · [第 70 条 · 义务](行为规范006.lean#L347) · [第 71 条 · 义务](行为规范006.lean#L351) · [第 73 条 · 义务](行为规范006.lean#L355) · [第 77 条 · 施行日](条文补录002.lean#L743) |
| [内蒙古自治区文明行为促进条例](原文/内蒙古自治区文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5) | 59 | [第 6 条 · 义务](行为规范006.lean#L362) · [第 11 条 · 义务](行为规范006.lean#L366) · [第 12 条 · 义务](行为规范006.lean#L370) · [第 13 条 · 义务](行为规范006.lean#L374) · [第 30 条 · 义务](行为规范006.lean#L378) · [第 32 条 · 义务](行为规范006.lean#L382) · [第 33 条 · 义务](行为规范006.lean#L386) · [第 38 条 · 义务](行为规范006.lean#L390) · [第 47 条 · 罚款区间](条文补录002.lean#L756) · [第 48 条 · 罚款上限](条文补录101.lean#L1482) · [第 49 条 · 罚款区间](数值规则.lean#L820) · [第 50 条 · 罚款区间](条文补录002.lean#L769) · [第 51 条 · 罚款区间](条文补录002.lean#L785) · [第 52 条 · 罚款区间](条文补录002.lean#L798) · [第 53 条 · 罚款区间](条文补录002.lean#L814) · [第 54 条 · 任一情形](条文补录002.lean#L830) |
| [内蒙古自治区文物保护条例](原文/内蒙古自治区文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6) | 53 | [第 8 条 · 义务](行为规范006.lean#L397) · [第 9 条 · 义务](行为规范006.lean#L401) · [第 10 条 · 义务](行为规范006.lean#L405) · [第 15 条 · 义务](行为规范006.lean#L409) · [第 22 条 · 义务](行为规范006.lean#L413) · [第 36 条 · 义务](行为规范006.lean#L417) · [第 37 条 · 义务](行为规范006.lean#L421) · [第 38 条 · 义务](行为规范006.lean#L425) · [第 44 条 · 义务](行为规范006.lean#L429) · [第 45 条 · 义务](行为规范006.lean#L433) · [第 48 条 · 义务](行为规范006.lean#L437) · [第 49 条 · 义务](行为规范006.lean#L441) · [第 53 条 · 施行日](条文补录002.lean#L846) |
| [内蒙古自治区旅游条例](原文/内蒙古自治区旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6) | 71 | [第 4 条 · 义务](行为规范006.lean#L448) · [第 6 条 · 义务](行为规范006.lean#L452) · [第 7 条 · 义务](行为规范006.lean#L456) · [第 8 条 · 义务](行为规范006.lean#L460) · [第 12 条 · 义务](行为规范006.lean#L464) · [第 14 条 · 义务](行为规范006.lean#L468) · [第 15 条 · 义务](行为规范006.lean#L472) · [第 16 条 · 义务](行为规范006.lean#L476) · [第 17 条 · 义务](行为规范006.lean#L480) · [第 18 条 · 义务](行为规范006.lean#L484) · [第 19 条 · 义务](行为规范006.lean#L488) · [第 20 条 · 义务](行为规范006.lean#L492) · [第 21 条 · 义务](行为规范006.lean#L496) · [第 22 条 · 义务](行为规范006.lean#L500) · [第 23 条 · 义务](行为规范006.lean#L504) · [第 24 条 · 义务](行为规范006.lean#L508) · [第 28 条 · 义务](行为规范006.lean#L512) · [第 30 条 · 义务](行为规范006.lean#L516) · [第 32 条 · 禁止行为](条文补录002.lean#L859) · [第 40 条 · 分项禁止](条文补录301.lean#L1796) · [第 52 条 · 义务](行为规范006.lean#L520) · [第 53 条 · 全部条件](条文补录002.lean#L876) · [第 60 条 · 义务](行为规范006.lean#L524) · [第 61 条 · 义务](行为规范006.lean#L528) · [第 62 条 · 义务](行为规范006.lean#L532) · [第 63 条 · 期限余量](数值规则.lean#L833) · [第 64 条 · 义务](行为规范006.lean#L536) · [第 66 条 · 罚款区间](条文补录002.lean#L896) · [第 67 条 · 罚款区间](条文补录002.lean#L909) · [第 68 条 · 罚款区间](条文补录002.lean#L922) |
| [内蒙古自治区旗县级人民代表大会常务委员会议事规则](原文/内蒙古自治区旗县级人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849) | 36 | [第 2 条 · 义务](行为规范002.lean#L90) · [第 4 条 · 义务](行为规范002.lean#L94) · [第 6 条 · 过半数](条文补录101.lean#L1493) · [第 32 条 · 过半数](条文补录101.lean#L1507) |
| [内蒙古自治区旗县级人民代表大会议事规则](原文/内蒙古自治区旗县级人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86) | 55 | [第 2 条 · 数量下限](条文补录101.lean#L1521) · [第 11 条 · 比例下限](条文补录101.lean#L1535) · [第 13 条 · 过半数](条文补录101.lean#L1549) · [第 22 条 · 过半数](条文补录101.lean#L1563) · [第 27 条 · 数量上限](条文补录101.lean#L1578) · [第 35 条 · 数量下限](条文补录101.lean#L1589) · [第 50 条 · 义务](行为规范002.lean#L101) · [第 52 条 · 过半数](条文补录101.lean#L1601) |
| [内蒙古自治区无线电管理条例](原文/内蒙古自治区无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5) | 39 | [第 4 条 · 义务](行为规范006.lean#L543) · [第 10 条 · 全部条件](条文补录002.lean#L935) · [第 35 条 · 罚款区间](数值规则.lean#L847) · [第 36 条 · 罚款区间](条文补录002.lean#L955) · [第 37 条 · 罚款区间](条文补录002.lean#L970) |
| [内蒙古自治区无障碍环境建设条例](原文/内蒙古自治区无障碍环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f) | 45 | [第 6 条 · 义务](行为规范006.lean#L550) · [第 7 条 · 义务](行为规范006.lean#L554) · [第 11 条 · 义务](行为规范006.lean#L558) · [第 13 条 · 义务](行为规范006.lean#L562) · [第 14 条 · 义务](行为规范006.lean#L566) · [第 23 条 · 义务](行为规范006.lean#L570) · [第 24 条 · 义务](行为规范006.lean#L574) · [第 28 条 · 义务](行为规范006.lean#L578) · [第 29 条 · 义务](行为规范006.lean#L582) · [第 31 条 · 义务](行为规范006.lean#L586) · [第 45 条 · 施行日](条文补录002.lean#L983) |
| [内蒙古自治区未成年人保护条例](原文/内蒙古自治区未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c) | 76 | [第 2 条 · 未满周岁](条文补录101.lean#L1614) · [第 5 条 · 义务](行为规范006.lean#L593) · [第 6 条 · 义务](行为规范006.lean#L597) · [第 8 条 · 义务](行为规范006.lean#L601) · [第 16 条 · 未满周岁](条文补录101.lean#L1626) · [第 17 条 · 义务](行为规范006.lean#L605) · [第 27 条 · 义务](行为规范006.lean#L609) · [第 28 条 · 义务](行为规范006.lean#L613) · [第 29 条 · 义务](行为规范006.lean#L617) · [第 37 条 · 未满周岁](条文补录101.lean#L1638) · [第 43 条 · 义务](行为规范006.lean#L621) · [第 46 条 · 未满周岁](条文补录101.lean#L1650) · [第 48 条 · 义务](行为规范006.lean#L625) · [第 49 条 · 义务](行为规范006.lean#L629) · [第 50 条 · 义务](行为规范006.lean#L633) · [第 51 条 · 义务](行为规范006.lean#L637) · [第 53 条 · 义务](行为规范006.lean#L641) · [第 55 条 · 义务](行为规范006.lean#L645) · [第 65 条 · 义务](行为规范006.lean#L649) · [第 66 条 · 义务](行为规范006.lean#L653) · [第 67 条 · 义务](行为规范006.lean#L657) · [第 68 条 · 义务](行为规范006.lean#L661) · [第 69 条 · 义务](行为规范006.lean#L665) · [第 76 条 · 施行日](条文补录002.lean#L996) |
| [内蒙古自治区机关运行保障条例](原文/内蒙古自治区机关运行保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8) | 45 | [第 5 条 · 义务](行为规范006.lean#L672) · [第 6 条 · 义务](行为规范006.lean#L676) · [第 7 条 · 义务](行为规范006.lean#L680) · [第 15 条 · 义务](行为规范006.lean#L684) · [第 16 条 · 义务](行为规范006.lean#L688) · [第 19 条 · 义务](行为规范006.lean#L692) · [第 21 条 · 义务](行为规范006.lean#L696) · [第 22 条 · 义务](行为规范006.lean#L700) · [第 23 条 · 义务](行为规范006.lean#L704) · [第 26 条 · 义务](行为规范006.lean#L708) · [第 27 条 · 义务](行为规范006.lean#L712) · [第 28 条 · 义务](行为规范006.lean#L716) · [第 29 条 · 义务](行为规范006.lean#L720) · [第 30 条 · 义务](行为规范006.lean#L724) · [第 31 条 · 义务](行为规范006.lean#L728) · [第 33 条 · 义务](行为规范006.lean#L732) · [第 34 条 · 义务](行为规范006.lean#L736) · [第 36 条 · 义务](行为规范006.lean#L740) · [第 37 条 · 义务](行为规范006.lean#L744) · [第 38 条 · 义务](行为规范006.lean#L748) · [第 39 条 · 义务](行为规范006.lean#L752) · [第 42 条 · 任一情形](条文补录002.lean#L1009) · [第 45 条 · 施行日](条文补录002.lean#L1026) |
| [内蒙古自治区林木种子条例](原文/内蒙古自治区林木种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258) | 34 | [第 4 条 · 义务](行为规范006.lean#L759) · [第 9 条 · 义务](行为规范006.lean#L763) · [第 16 条 · 义务](行为规范006.lean#L767) · [第 24 条 · 罚款区间](条文补录002.lean#L1039) · [第 25 条 · 罚款区间](数值规则.lean#L860) |
| [内蒙古自治区查处生产和销售假冒伪劣商品行为的规定](原文/内蒙古自治区查处生产和销售假冒伪劣商品行为的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034) | 23 | [第 4 条 · 义务](行为规范006.lean#L774) · [第 11 条 · 期限余量](数值规则.lean#L873) · [第 17 条 · 罚款区间](条文补录002.lean#L1052) · [第 18 条 · 罚款区间](条文补录002.lean#L1065) · [第 20 条 · 日数余量](条文补录002.lean#L1078) |
| [内蒙古自治区标准化条例](原文/内蒙古自治区标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28) | 37 | [第 3 条 · 义务](行为规范006.lean#L781) · [第 4 条 · 义务](行为规范006.lean#L785) · [第 7 条 · 义务](行为规范006.lean#L789) · [第 16 条 · 义务](行为规范006.lean#L793) · [第 17 条 · 日数余量](条文补录002.lean#L1092) · [第 18 条 · 期限余量](数值规则.lean#L886) · [第 25 条 · 义务](行为规范006.lean#L797) · [第 29 条 · 义务](行为规范006.lean#L801) |
| [内蒙古自治区档案条例](原文/内蒙古自治区档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de) | 58 | [第 10 条 · 义务](行为规范006.lean#L808) · [第 21 条 · 日数余量](条文补录002.lean#L1107) · [第 22 条 · 义务](行为规范006.lean#L812) · [第 29 条 · 分项义务](条文补录301.lean#L1821) · [第 31 条 · 义务](行为规范006.lean#L816) · [第 33 条 · 义务](行为规范006.lean#L820) · [第 34 条 · 期限余量](数值规则.lean#L900) · [第 40 条 · 义务](行为规范006.lean#L824) · [第 41 条 · 义务](行为规范006.lean#L828) |
| [内蒙古自治区森林草原防火条例](原文/内蒙古自治区森林草原防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7) | 61 | [第 5 条 · 义务](行为规范006.lean#L835) · [第 6 条 · 义务](行为规范006.lean#L839) · [第 9 条 · 义务](行为规范006.lean#L843) · [第 13 条 · 义务](行为规范006.lean#L847) · [第 14 条 · 分项义务](条文补录301.lean#L1841) · [第 16 条 · 义务](行为规范006.lean#L851) · [第 18 条 · 义务](行为规范006.lean#L855) · [第 19 条 · 义务](行为规范006.lean#L859) · [第 20 条 · 义务](行为规范006.lean#L863) · [第 22 条 · 义务](行为规范006.lean#L867) · [第 23 条 · 义务](行为规范006.lean#L871) · [第 25 条 · 义务](行为规范006.lean#L875) · [第 36 条 · 义务](行为规范006.lean#L879) · [第 37 条 · 禁止](行为规范006.lean#L883) · [第 57 条 · 罚款区间](数值规则.lean#L915) · [第 58 条 · 罚款区间](条文补录002.lean#L1122) |
| [内蒙古自治区民用建筑节能和绿色建筑发展条例](原文/内蒙古自治区民用建筑节能和绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c) | 63 | [第 4 条 · 义务](行为规范006.lean#L890) · [第 15 条 · 义务](行为规范006.lean#L894) · [第 17 条 · 期限余量](数值规则.lean#L928) · [第 23 条 · 义务](行为规范006.lean#L898) · [第 31 条 · 义务](行为规范006.lean#L902) · [第 32 条 · 义务](行为规范006.lean#L906) · [第 33 条 · 义务](行为规范006.lean#L910) · [第 35 条 · 义务](行为规范006.lean#L914) · [第 42 条 · 义务](行为规范006.lean#L918) · [第 44 条 · 义务](行为规范006.lean#L922) · [第 45 条 · 义务](行为规范006.lean#L926) · [第 54 条 · 罚款区间](条文补录002.lean#L1135) · [第 55 条 · 罚款区间](条文补录002.lean#L1152) · [第 56 条 · 罚款区间](条文补录002.lean#L1165) · [第 58 条 · 罚款区间](条文补录002.lean#L1178) · [第 59 条 · 罚款区间](条文补录002.lean#L1191) · [第 60 条 · 罚款区间](条文补录002.lean#L1204) |
| [内蒙古自治区民营经济发展促进条例](原文/内蒙古自治区民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b) | 59 | [第 4 条 · 义务](行为规范006.lean#L933) · [第 7 条 · 义务](行为规范006.lean#L937) · [第 8 条 · 义务](行为规范006.lean#L941) · [第 13 条 · 义务](行为规范006.lean#L945) · [第 14 条 · 义务](行为规范006.lean#L949) · [第 21 条 · 义务](行为规范006.lean#L953) · [第 22 条 · 义务](行为规范006.lean#L957) · [第 27 条 · 义务](行为规范006.lean#L961) · [第 31 条 · 义务](行为规范006.lean#L965) · [第 33 条 · 义务](行为规范006.lean#L969) · [第 36 条 · 义务](行为规范006.lean#L973) · [第 39 条 · 义务](行为规范006.lean#L977) · [第 48 条 · 义务](行为规范006.lean#L981) · [第 49 条 · 义务](行为规范006.lean#L985) · [第 59 条 · 施行日](条文补录002.lean#L1217) |
| [内蒙古自治区气象条例](原文/内蒙古自治区气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7) | 34 | [第 5 条 · 义务](行为规范006.lean#L992) · [第 6 条 · 义务](行为规范006.lean#L996) · [第 10 条 · 义务](行为规范006.lean#L1000) · [第 22 条 · 义务](行为规范006.lean#L1004) · [第 23 条 · 义务](行为规范006.lean#L1008) · [第 25 条 · 义务](行为规范006.lean#L1012) · [第 32 条 · 罚款区间](数值规则.lean#L942) |
| [内蒙古自治区气象灾害防御条例](原文/内蒙古自治区气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285) | 41 | [第 5 条 · 义务](行为规范002.lean#L108) · [第 8 条 · 义务](行为规范002.lean#L112) · [第 9 条 · 义务](行为规范002.lean#L116) · [第 11 条 · 义务](行为规范002.lean#L120) · [第 12 条 · 义务](行为规范002.lean#L124) · [第 13 条 · 义务](行为规范002.lean#L128) · [第 15 条 · 义务](行为规范002.lean#L132) · [第 16 条 · 义务](行为规范002.lean#L136) · [第 21 条 · 义务](行为规范002.lean#L140) · [第 22 条 · 义务](行为规范002.lean#L144) · [第 25 条 · 义务](行为规范002.lean#L148) · [第 31 条 · 义务](行为规范002.lean#L152) · [第 33 条 · 义务](行为规范002.lean#L156) · [第 38 条 · 义务](行为规范002.lean#L160) |
| [内蒙古自治区水土保持条例](原文/内蒙古自治区水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5) | 43 | [第 4 条 · 义务](行为规范006.lean#L1019) · [第 6 条 · 义务](行为规范006.lean#L1023) · [第 7 条 · 义务](行为规范006.lean#L1027) · [第 9 条 · 义务](行为规范006.lean#L1031) · [第 10 条 · 义务](行为规范006.lean#L1035) · [第 11 条 · 义务](行为规范006.lean#L1039) · [第 12 条 · 数量下限](条文补录101.lean#L1670) · [第 14 条 · 义务](行为规范006.lean#L1043) · [第 19 条 · 义务](行为规范006.lean#L1047) · [第 25 条 · 义务](行为规范006.lean#L1051) · [第 26 条 · 义务](行为规范006.lean#L1055) · [第 28 条 · 义务](行为规范006.lean#L1059) · [第 29 条 · 义务](行为规范006.lean#L1063) · [第 33 条 · 义务](行为规范006.lean#L1067) · [第 37 条 · 义务](行为规范006.lean#L1071) · [第 39 条 · 义务](行为规范006.lean#L1075) · [第 41 条 · 倍数罚款](条文补录101.lean#L1681) · [第 43 条 · 施行日](条文补录002.lean#L1230) |
| [内蒙古自治区水工程管理保护办法](原文/内蒙古自治区水工程管理保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58) | 20 | [第 4 条 · 义务](行为规范006.lean#L1082) · [第 10 条 · 义务](行为规范006.lean#L1086) · [第 11 条 · 禁止行为](条文补录002.lean#L1243) · [第 12 条 · 禁止行为](条文补录002.lean#L1262) |
| [内蒙古自治区水污染防治条例](原文/内蒙古自治区水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e) | 56 | [第 4 条 · 义务](行为规范007.lean#L12) · [第 7 条 · 义务](行为规范007.lean#L16) · [第 9 条 · 义务](行为规范007.lean#L20) · [第 11 条 · 义务](行为规范007.lean#L24) · [第 15 条 · 义务](行为规范007.lean#L28) · [第 16 条 · 义务](行为规范007.lean#L32) · [第 17 条 · 义务](行为规范007.lean#L36) · [第 18 条 · 义务](行为规范007.lean#L40) · [第 19 条 · 义务](行为规范007.lean#L44) · [第 28 条 · 分项义务](条文补录301.lean#L1865) · [第 30 条 · 义务](行为规范007.lean#L48) · [第 31 条 · 义务](行为规范007.lean#L52) · [第 33 条 · 任一情形](条文补录002.lean#L1279) · [第 34 条 · 义务](行为规范007.lean#L56) · [第 35 条 · 义务](行为规范007.lean#L60) · [第 38 条 · 义务](行为规范007.lean#L64) · [第 39 条 · 义务](行为规范007.lean#L68) · [第 42 条 · 义务](行为规范007.lean#L72) · [第 44 条 · 义务](行为规范007.lean#L76) · [第 45 条 · 义务](行为规范007.lean#L80) · [第 46 条 · 义务](行为规范007.lean#L84) · [第 48 条 · 义务](行为规范007.lean#L88) · [第 49 条 · 义务](行为规范007.lean#L92) · [第 50 条 · 义务](行为规范007.lean#L96) · [第 52 条 · 义务](行为规范007.lean#L100) |
| [内蒙古自治区河湖保护和管理条例](原文/内蒙古自治区河湖保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89) | 37 | [第 4 条 · 义务](行为规范007.lean#L107) · [第 6 条 · 义务](行为规范007.lean#L111) · [第 10 条 · 义务](行为规范007.lean#L115) · [第 11 条 · 禁止行为](条文补录002.lean#L1297) · [第 18 条 · 义务](行为规范007.lean#L119) · [第 19 条 · 义务](行为规范007.lean#L123) · [第 22 条 · 义务](行为规范007.lean#L127) · [第 23 条 · 义务](行为规范007.lean#L131) · [第 24 条 · 义务](行为规范007.lean#L135) · [第 27 条 · 义务](行为规范007.lean#L139) · [第 31 条 · 义务](行为规范007.lean#L143) · [第 33 条 · 罚款区间](数值规则.lean#L955) · [第 34 条 · 罚款区间](条文补录002.lean#L1321) · [第 35 条 · 罚款区间](条文补录002.lean#L1334) |
| [内蒙古自治区法治宣传教育条例](原文/内蒙古自治区法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb) | 27 | [第 7 条 · 义务](行为规范002.lean#L167) · [第 8 条 · 义务](行为规范002.lean#L171) · [第 11 条 · 义务](行为规范002.lean#L175) · [第 12 条 · 义务](行为规范002.lean#L179) · [第 13 条 · 义务](行为规范002.lean#L183) · [第 15 条 · 义务](行为规范002.lean#L187) · [第 23 条 · 义务](行为规范002.lean#L191) · [第 25 条 · 义务](行为规范002.lean#L195) |
| [内蒙古自治区测绘管理条例](原文/内蒙古自治区测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65) | 52 | [第 11 条 · 数量上限](条文补录101.lean#L1696) · [第 13 条 · 义务](行为规范007.lean#L150) · [第 23 条 · 义务](行为规范007.lean#L154) · [第 35 条 · 义务](行为规范007.lean#L158) · [第 36 条 · 义务](行为规范007.lean#L162) · [第 44 条 · 义务](行为规范007.lean#L166) · [第 46 条 · 倍数罚款](条文补录101.lean#L1707) · [第 47 条 · 罚款区间](条文补录002.lean#L1347) · [第 49 条 · 罚款区间](数值规则.lean#L968) · [第 50 条 · 倍数罚款](条文补录101.lean#L1724) |
| [内蒙古自治区消防条例](原文/内蒙古自治区消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79) | 69 | [第 5 条 · 义务](行为规范007.lean#L173) · [第 7 条 · 义务](行为规范007.lean#L177) · [第 10 条 · 分项义务](条文补录301.lean#L1883) · [第 13 条 · 分项义务](条文补录301.lean#L1905) · [第 14 条 · 义务](行为规范007.lean#L181) · [第 17 条 · 分项义务](条文补录301.lean#L1926) · [第 45 条 · 义务](行为规范007.lean#L185) · [第 48 条 · 义务](行为规范007.lean#L189) · [第 49 条 · 义务](行为规范007.lean#L193) · [第 51 条 · 义务](行为规范007.lean#L197) · [第 54 条 · 义务](行为规范007.lean#L201) · [第 63 条 · 罚款区间](数值规则.lean#L981) · [第 64 条 · 罚款区间](条文补录002.lean#L1360) · [第 65 条 · 罚款区间](条文补录002.lean#L1378) · [第 66 条 · 罚款区间](条文补录002.lean#L1391) |
| [内蒙古自治区湿地保护条例](原文/内蒙古自治区湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110) | 49 | [第 7 条 · 义务](行为规范007.lean#L208) · [第 12 条 · 义务](行为规范007.lean#L212) · [第 16 条 · 义务](行为规范007.lean#L216) · [第 20 条 · 数量上限](条文补录101.lean#L1738) · [第 23 条 · 义务](行为规范007.lean#L220) · [第 30 条 · 义务](行为规范007.lean#L224) · [第 31 条 · 义务](行为规范007.lean#L228) · [第 32 条 · 义务](行为规范007.lean#L232) · [第 35 条 · 义务](行为规范007.lean#L236) · [第 36 条 · 义务](行为规范007.lean#L240) · [第 42 条 · 义务](行为规范007.lean#L244) · [第 43 条 · 义务](行为规范007.lean#L248) · [第 47 条 · 罚款区间](数值规则.lean#L994) |
| [内蒙古自治区煤炭管理条例](原文/内蒙古自治区煤炭管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71) | 50 | [第 5 条 · 义务](行为规范007.lean#L255) · [第 16 条 · 义务](行为规范007.lean#L259) · [第 18 条 · 义务](行为规范007.lean#L263) · [第 19 条 · 义务](行为规范007.lean#L267) · [第 20 条 · 义务](行为规范007.lean#L271) · [第 21 条 · 义务](行为规范007.lean#L275) · [第 22 条 · 义务](行为规范007.lean#L279) · [第 28 条 · 义务](行为规范007.lean#L283) · [第 31 条 · 义务](行为规范007.lean#L287) · [第 37 条 · 义务](行为规范007.lean#L291) · [第 38 条 · 义务](行为规范007.lean#L295) · [第 42 条 · 义务](行为规范007.lean#L299) · [第 43 条 · 义务](行为规范007.lean#L303) · [第 47 条 · 倍数罚款](条文补录101.lean#L1752) · [第 48 条 · 罚款区间](数值规则.lean#L1007) |
| [内蒙古自治区燃气管理条例](原文/内蒙古自治区燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6) | 54 | [第 4 条 · 义务](行为规范007.lean#L310) · [第 6 条 · 义务](行为规范007.lean#L314) · [第 7 条 · 义务](行为规范007.lean#L318) · [第 10 条 · 义务](行为规范007.lean#L322) · [第 11 条 · 义务](行为规范007.lean#L326) · [第 15 条 · 日数余量](条文补录002.lean#L1404) · [第 18 条 · 义务](行为规范007.lean#L330) · [第 22 条 · 义务](行为规范007.lean#L334) · [第 23 条 · 义务](行为规范007.lean#L338) · [第 25 条 · 提前量](条文补录101.lean#L1766) · [第 33 条 · 期限余量](数值规则.lean#L1020) · [第 34 条 · 日数余量](条文补录002.lean#L1418) · [第 36 条 · 义务](行为规范007.lean#L342) · [第 38 条 · 义务](行为规范007.lean#L346) · [第 39 条 · 义务](行为规范007.lean#L350) · [第 40 条 · 日数余量](条文补录002.lean#L1435) · [第 48 条 · 罚款区间](条文补录002.lean#L1455) · [第 49 条 · 罚款区间](条文补录002.lean#L1474) · [第 50 条 · 罚款上限](条文补录101.lean#L1779) · [第 51 条 · 罚款上限](条文补录101.lean#L1793) · [第 52 条 · 罚款区间](条文补录002.lean#L1493) |
| [内蒙古自治区爱国卫生条例](原文/内蒙古自治区爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33) | 38 | [第 4 条 · 义务](行为规范007.lean#L357) · [第 10 条 · 义务](行为规范007.lean#L361) · [第 12 条 · 义务](行为规范007.lean#L365) · [第 13 条 · 义务](行为规范007.lean#L369) · [第 15 条 · 义务](行为规范007.lean#L373) · [第 19 条 · 义务](行为规范007.lean#L377) · [第 24 条 · 义务](行为规范007.lean#L381) · [第 25 条 · 义务](行为规范007.lean#L385) · [第 26 条 · 义务](行为规范007.lean#L389) · [第 27 条 · 义务](行为规范007.lean#L393) · [第 29 条 · 义务](行为规范007.lean#L397) · [第 31 条 · 义务](行为规范007.lean#L401) · [第 32 条 · 义务](行为规范007.lean#L405) · [第 33 条 · 义务](行为规范007.lean#L409) · [第 38 条 · 施行日](条文补录002.lean#L1506) |
| [内蒙古自治区物业管理条例](原文/内蒙古自治区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be) | 81 | [第 4 条 · 义务](行为规范007.lean#L416) · [第 5 条 · 义务](行为规范007.lean#L420) · [第 7 条 · 义务](行为规范007.lean#L424) · [第 9 条 · 义务](行为规范007.lean#L428) · [第 15 条 · 义务](行为规范007.lean#L432) · [第 20 条 · 期限余量](数值规则.lean#L1033) · [第 22 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 23 条 · 列举情形之一](条文补录301.lean#L1946) · [第 24 条 · 分项义务](条文补录301.lean#L1968) · [第 26 条 · 禁止行为](条文补录002.lean#L1519) · [第 27 条 · 日数余量](条文补录002.lean#L1540) · [第 28 条 · 日数余量](条文补录002.lean#L1554) · [第 32 条 · 列举情形之一](条文补录301.lean#L1994) · [第 37 条 · 日数余量](条文补录002.lean#L1568) · [第 38 条 · 日数余量](条文补录002.lean#L1582) · [第 39 条 · 日数余量](条文补录002.lean#L1596) · [第 46 条 · 数量上限](条文补录101.lean#L1812) · [第 48 条 · 义务](行为规范007.lean#L436) · [第 49 条 · 义务](行为规范007.lean#L440) · [第 50 条 · 日数余量](条文补录002.lean#L1611) · [第 51 条 · 日数余量](条文补录002.lean#L1625) · [第 53 条 · 分项义务](条文补录301.lean#L2017) · [第 56 条 · 提前量](条文补录101.lean#L1823) · [第 74 条 · 罚款区间](条文补录002.lean#L1641) · [第 75 条 · 罚款区间](条文补录002.lean#L1656) · [第 76 条 · 罚款区间](条文补录002.lean#L1673) |
| [内蒙古自治区特种设备安全监察条例](原文/内蒙古自治区特种设备安全监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7) | 51 | [第 5 条 · 义务](行为规范007.lean#L447) · [第 9 条 · 义务](行为规范007.lean#L451) · [第 11 条 · 义务](行为规范007.lean#L455) · [第 22 条 · 禁止](行为规范007.lean#L459) · [第 24 条 · 义务](行为规范007.lean#L463) · [第 25 条 · 义务](行为规范007.lean#L467) · [第 31 条 · 日数余量](条文补录002.lean#L1686) · [第 33 条 · 义务](行为规范007.lean#L471) · [第 34 条 · 义务](行为规范007.lean#L475) · [第 37 条 · 日数余量](条文补录002.lean#L1701) · [第 39 条 · 期限余量](数值规则.lean#L1047) · [第 44 条 · 义务](行为规范007.lean#L479) · [第 50 条 · 罚款区间](条文补录002.lean#L1715) |
| [内蒙古自治区生态环境保护条例](原文/内蒙古自治区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8) | 70 | [第 6 条 · 义务](行为规范002.lean#L202) · [第 7 条 · 义务](行为规范002.lean#L206) · [第 8 条 · 义务](行为规范002.lean#L210) · [第 12 条 · 义务](行为规范002.lean#L214) · [第 13 条 · 义务](行为规范002.lean#L218) · [第 14 条 · 义务](行为规范002.lean#L222) · [第 16 条 · 义务](行为规范002.lean#L226) · [第 17 条 · 义务](行为规范002.lean#L230) · [第 18 条 · 义务](行为规范002.lean#L234) · [第 19 条 · 义务](行为规范002.lean#L238) · [第 20 条 · 义务](行为规范002.lean#L242) · [第 21 条 · 义务](行为规范002.lean#L246) · [第 22 条 · 义务](行为规范002.lean#L250) · [第 23 条 · 义务](行为规范002.lean#L254) · [第 24 条 · 义务](行为规范002.lean#L258) · [第 25 条 · 义务](行为规范002.lean#L262) · [第 26 条 · 义务](行为规范002.lean#L266) · [第 30 条 · 义务](行为规范002.lean#L270) · [第 34 条 · 义务](行为规范002.lean#L274) · [第 35 条 · 义务](行为规范002.lean#L278) · [第 40 条 · 义务](行为规范002.lean#L282) · [第 41 条 · 义务](行为规范002.lean#L286) · [第 43 条 · 义务](行为规范002.lean#L290) · [第 46 条 · 义务](行为规范002.lean#L294) · [第 47 条 · 义务](行为规范002.lean#L298) · [第 49 条 · 义务](行为规范002.lean#L302) · [第 50 条 · 义务](行为规范002.lean#L306) · [第 53 条 · 义务](行为规范002.lean#L310) · [第 56 条 · 义务](行为规范002.lean#L314) · [第 57 条 · 义务](行为规范002.lean#L318) · [第 61 条 · 义务](行为规范002.lean#L322) |
| [内蒙古自治区电信设施建设和保护条例](原文/内蒙古自治区电信设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c) | 44 | [第 4 条 · 义务](行为规范007.lean#L486) · [第 7 条 · 义务](行为规范007.lean#L490) · [第 9 条 · 义务](行为规范007.lean#L494) · [第 14 条 · 义务](行为规范007.lean#L498) · [第 23 条 · 义务](行为规范007.lean#L502) · [第 25 条 · 义务](行为规范007.lean#L506) · [第 27 条 · 禁止行为](条文补录002.lean#L1728) · [第 28 条 · 禁止行为](条文补录002.lean#L1746) · [第 34 条 · 义务](行为规范007.lean#L510) · [第 35 条 · 义务](行为规范007.lean#L514) · [第 38 条 · 罚款区间](数值规则.lean#L1061) · [第 39 条 · 罚款区间](条文补录002.lean#L1766) · [第 40 条 · 罚款区间](条文补录002.lean#L1779) · [第 41 条 · 罚款区间](条文补录002.lean#L1792) |
| [内蒙古自治区电力设施保护条例](原文/内蒙古自治区电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230) | 35 | [第 15 条 · 分项禁止](条文补录301.lean#L2042) · [第 17 条 · 分项义务](条文补录301.lean#L2065) · [第 18 条 · 分项义务](条文补录301.lean#L2084) · [第 19 条 · 分项义务](条文补录301.lean#L2103) · [第 21 条 · 分项禁止](条文补录301.lean#L2120) · [第 28 条 · 期限余量](数值规则.lean#L1074) |
| [内蒙古自治区电动自行车管理条例](原文/内蒙古自治区电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2) | 47 | [第 4 条 · 义务](行为规范007.lean#L521) · [第 14 条 · 义务](行为规范007.lean#L525) · [第 15 条 · 期限余量](数值规则.lean#L1092) · [第 21 条 · 义务](行为规范007.lean#L529) · [第 23 条 · 年满周岁](条文补录101.lean#L1842) · [第 24 条 · 禁止行为](条文补录002.lean#L1805) · [第 27 条 · 义务](行为规范007.lean#L533) · [第 31 条 · 义务](行为规范007.lean#L537) · [第 36 条 · 分项义务](条文补录302.lean#L14) · [第 37 条 · 分项义务](条文补录302.lean#L38) · [第 40 条 · 罚款区间](条文补录002.lean#L1826) · [第 41 条 · 罚款区间](条文补录002.lean#L1840) · [第 44 条 · 罚款区间](条文补录002.lean#L1853) · [第 47 条 · 施行日](条文补录002.lean#L1869) |
| [内蒙古自治区畜禽屠宰管理条例](原文/内蒙古自治区畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4) | 49 | [第 5 条 · 义务](行为规范007.lean#L544) · [第 8 条 · 义务](行为规范007.lean#L548) · [第 10 条 · 分项义务](条文补录302.lean#L58) · [第 11 条 · 分项义务](条文补录302.lean#L82) · [第 12 条 · 日数余量](条文补录002.lean#L1882) · [第 20 条 · 数量下限](条文补录101.lean#L1860) · [第 30 条 · 义务](行为规范007.lean#L552) · [第 31 条 · 义务](行为规范007.lean#L556) · [第 32 条 · 义务](行为规范007.lean#L560) · [第 35 条 · 义务](行为规范007.lean#L564) · [第 36 条 · 义务](行为规范007.lean#L568) · [第 38 条 · 倍数罚款](条文补录101.lean#L1871) · [第 39 条 · 罚款区间](条文补录002.lean#L1897) · [第 40 条 · 罚款区间](条文补录002.lean#L1910) · [第 41 条 · 罚款区间](条文补录002.lean#L1923) · [第 42 条 · 倍数罚款](条文补录101.lean#L1887) · [第 43 条 · 倍数罚款](条文补录101.lean#L1902) · [第 44 条 · 倍数罚款](条文补录101.lean#L1917) · [第 45 条 · 罚款区间](数值规则.lean#L1105) · [第 49 条 · 施行日](条文补录002.lean#L1936) |
| [内蒙古自治区矛盾纠纷多元化解条例](原文/内蒙古自治区矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e) | 60 | [第 4 条 · 分项义务](条文补录302.lean#L104) · [第 7 条 · 义务](行为规范007.lean#L575) · [第 8 条 · 义务](行为规范007.lean#L579) · [第 13 条 · 义务](行为规范007.lean#L583) · [第 18 条 · 义务](行为规范007.lean#L587) · [第 21 条 · 义务](行为规范007.lean#L591) · [第 23 条 · 义务](行为规范007.lean#L595) · [第 33 条 · 义务](行为规范007.lean#L599) · [第 37 条 · 义务](行为规范007.lean#L603) · [第 39 条 · 义务](行为规范007.lean#L607) · [第 45 条 · 义务](行为规范007.lean#L611) · [第 47 条 · 义务](行为规范007.lean#L615) · [第 49 条 · 义务](行为规范007.lean#L619) · [第 54 条 · 义务](行为规范007.lean#L623) · [第 55 条 · 义务](行为规范007.lean#L627) · [第 60 条 · 施行日](条文补录002.lean#L1949) |
| [内蒙古自治区矿产资源管理条例](原文/内蒙古自治区矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338) | 55 | [第 4 条 · 义务](行为规范007.lean#L634) · [第 10 条 · 列举情形之一](条文补录302.lean#L124) · [第 12 条 · 义务](行为规范007.lean#L638) · [第 13 条 · 数量下限](条文补录101.lean#L1931) · [第 20 条 · 义务](行为规范007.lean#L642) · [第 22 条 · 义务](行为规范007.lean#L646) · [第 23 条 · 期限余量](数值规则.lean#L1118) · [第 26 条 · 义务](行为规范007.lean#L650) · [第 28 条 · 数量上限](条文补录101.lean#L1943) · [第 31 条 · 义务](行为规范007.lean#L654) · [第 33 条 · 义务](行为规范007.lean#L658) · [第 37 条 · 义务](行为规范007.lean#L662) · [第 38 条 · 义务](行为规范007.lean#L666) · [第 42 条 · 义务](行为规范007.lean#L670) · [第 46 条 · 义务](行为规范007.lean#L674) · [第 47 条 · 义务](行为规范007.lean#L678) · [第 49 条 · 义务](行为规范007.lean#L682) · [第 50 条 · 义务](行为规范007.lean#L686) · [第 55 条 · 施行日](条文补录002.lean#L1962) |
| [内蒙古自治区社会保障卡居民服务一卡通条例](原文/内蒙古自治区社会保障卡居民服务一卡通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e) | 26 | [第 6 条 · 义务](行为规范007.lean#L693) · [第 8 条 · 义务](行为规范007.lean#L697) · [第 9 条 · 义务](行为规范007.lean#L701) · [第 10 条 · 义务](行为规范007.lean#L705) · [第 14 条 · 义务](行为规范007.lean#L709) · [第 16 条 · 义务](行为规范007.lean#L713) · [第 20 条 · 义务](行为规范007.lean#L717) · [第 21 条 · 义务](行为规范007.lean#L721) · [第 26 条 · 施行日](条文补录002.lean#L1975) |
| [内蒙古自治区社会信用条例](原文/内蒙古自治区社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4) | 51 | [第 5 条 · 义务](行为规范007.lean#L728) · [第 7 条 · 义务](行为规范007.lean#L732) · [第 11 条 · 义务](行为规范007.lean#L736) · [第 16 条 · 义务](行为规范007.lean#L740) · [第 18 条 · 义务](行为规范007.lean#L744) · [第 19 条 · 义务](行为规范007.lean#L748) · [第 20 条 · 义务](行为规范007.lean#L752) · [第 21 条 · 义务](行为规范007.lean#L756) · [第 26 条 · 义务](行为规范007.lean#L760) · [第 28 条 · 义务](行为规范007.lean#L764) · [第 43 条 · 义务](行为规范007.lean#L768) · [第 44 条 · 义务](行为规范007.lean#L772) · [第 45 条 · 分项禁止](条文补录302.lean#L146) · [第 46 条 · 义务](行为规范007.lean#L776) · [第 48 条 · 罚款区间](数值规则.lean#L1134) · [第 51 条 · 施行日](条文补录002.lean#L1988) |
| [内蒙古自治区社会科学普及条例](原文/内蒙古自治区社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781) | 30 | [第 5 条 · 义务](行为规范002.lean#L329) · [第 6 条 · 义务](行为规范002.lean#L333) · [第 13 条 · 义务](行为规范002.lean#L337) · [第 16 条 · 义务](行为规范002.lean#L341) · [第 20 条 · 禁止](行为规范002.lean#L345) · [第 21 条 · 义务](行为规范002.lean#L349) · [第 22 条 · 义务](行为规范002.lean#L353) · [第 24 条 · 义务](行为规范002.lean#L357) · [第 25 条 · 义务](行为规范002.lean#L361) |
| [内蒙古自治区禁毒条例](原文/内蒙古自治区禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898) | 62 | [第 4 条 · 义务](行为规范007.lean#L783) · [第 6 条 · 义务](行为规范007.lean#L787) · [第 10 条 · 义务](行为规范007.lean#L791) · [第 11 条 · 义务](行为规范007.lean#L795) · [第 20 条 · 义务](行为规范007.lean#L799) · [第 21 条 · 义务](行为规范007.lean#L803) · [第 22 条 · 数量下限](条文补录101.lean#L1955) · [第 32 条 · 义务](行为规范007.lean#L807) · [第 33 条 · 义务](行为规范007.lean#L811) · [第 34 条 · 义务](行为规范007.lean#L815) · [第 35 条 · 义务](行为规范007.lean#L819) · [第 39 条 · 义务](行为规范007.lean#L823) · [第 44 条 · 期限余量](数值规则.lean#L1150) · [第 46 条 · 义务](行为规范007.lean#L827) · [第 48 条 · 义务](行为规范007.lean#L831) · [第 49 条 · 义务](行为规范007.lean#L835) · [第 54 条 · 罚款区间](条文补录002.lean#L2001) · [第 55 条 · 罚款区间](条文补录002.lean#L2017) · [第 57 条 · 倍数罚款](条文补录101.lean#L1968) · [第 58 条 · 罚款区间](条文补录002.lean#L2030) · [第 59 条 · 罚款区间](条文补录002.lean#L2043) |
| [内蒙古自治区科学技术协会条例](原文/内蒙古自治区科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e) | 24 | [第 18 条 · 义务](行为规范002.lean#L368) · [第 21 条 · 义务](行为规范002.lean#L372) |
| [内蒙古自治区科学技术普及条例](原文/内蒙古自治区科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb) | 29 | [第 6 条 · 义务](行为规范002.lean#L379) · [第 10 条 · 义务](行为规范002.lean#L383) · [第 15 条 · 义务](行为规范002.lean#L387) · [第 17 条 · 义务](行为规范002.lean#L391) · [第 19 条 · 义务](行为规范002.lean#L395) |
| [内蒙古自治区科学技术进步条例](原文/内蒙古自治区科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e) | 78 | [第 5 条 · 义务](行为规范007.lean#L842) · [第 7 条 · 义务](行为规范007.lean#L846) · [第 12 条 · 义务](行为规范007.lean#L850) · [第 16 条 · 义务](行为规范007.lean#L854) · [第 17 条 · 义务](行为规范007.lean#L858) · [第 18 条 · 义务](行为规范007.lean#L862) · [第 20 条 · 义务](行为规范007.lean#L866) · [第 22 条 · 义务](行为规范007.lean#L870) · [第 23 条 · 义务](行为规范007.lean#L874) · [第 25 条 · 义务](行为规范007.lean#L878) · [第 30 条 · 义务](行为规范007.lean#L882) · [第 31 条 · 义务](行为规范007.lean#L886) · [第 32 条 · 义务](行为规范007.lean#L890) · [第 33 条 · 义务](行为规范007.lean#L894) · [第 34 条 · 义务](行为规范007.lean#L898) · [第 35 条 · 义务](行为规范007.lean#L902) · [第 40 条 · 义务](行为规范007.lean#L906) · [第 41 条 · 义务](行为规范007.lean#L910) · [第 44 条 · 义务](行为规范007.lean#L914) · [第 45 条 · 义务](行为规范007.lean#L918) · [第 47 条 · 义务](行为规范007.lean#L922) · [第 50 条 · 义务](行为规范007.lean#L926) · [第 51 条 · 义务](行为规范007.lean#L930) · [第 54 条 · 义务](行为规范007.lean#L934) · [第 55 条 · 义务](行为规范007.lean#L938) · [第 57 条 · 义务](行为规范007.lean#L942) · [第 61 条 · 义务](行为规范007.lean#L946) · [第 68 条 · 义务](行为规范007.lean#L950) · [第 71 条 · 义务](行为规范007.lean#L954) · [第 78 条 · 施行日](条文补录002.lean#L2056) |
| [内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例](原文/内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f) | 89 | [第 22 条 · 义务](行为规范007.lean#L961) · [第 23 条 · 义务](行为规范007.lean#L965) · [第 26 条 · 义务](行为规范007.lean#L969) · [第 27 条 · 义务](行为规范007.lean#L973) · [第 28 条 · 义务](行为规范007.lean#L977) · [第 29 条 · 禁止](行为规范007.lean#L981) · [第 31 条 · 义务](行为规范007.lean#L985) · [第 32 条 · 义务](行为规范007.lean#L989) · [第 33 条 · 义务](行为规范007.lean#L993) · [第 35 条 · 义务](行为规范007.lean#L997) · [第 60 条 · 义务](行为规范007.lean#L1001) · [第 61 条 · 义务](行为规范007.lean#L1005) · [第 62 条 · 义务](行为规范007.lean#L1009) · [第 63 条 · 义务](行为规范007.lean#L1013) · [第 64 条 · 义务](行为规范007.lean#L1017) · [第 66 条 · 义务](行为规范007.lean#L1021) · [第 67 条 · 义务](行为规范007.lean#L1025) · [第 72 条 · 义务](行为规范007.lean#L1029) · [第 73 条 · 义务](行为规范007.lean#L1033) · [第 74 条 · 义务](行为规范007.lean#L1037) · [第 79 条 · 义务](行为规范007.lean#L1041) · [第 80 条 · 义务](行为规范007.lean#L1045) · [第 81 条 · 义务](行为规范007.lean#L1049) · [第 82 条 · 义务](行为规范007.lean#L1053) · [第 86 条 · 义务](行为规范007.lean#L1057) · [第 89 条 · 施行日](条文补录002.lean#L2069) |
| [内蒙古自治区粮食安全保障条例](原文/内蒙古自治区粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24) | 65 | [第 5 条 · 义务](行为规范008.lean#L12) · [第 6 条 · 义务](行为规范008.lean#L16) · [第 7 条 · 义务](行为规范008.lean#L20) · [第 10 条 · 义务](行为规范008.lean#L24) · [第 11 条 · 义务](行为规范008.lean#L28) · [第 12 条 · 义务](行为规范008.lean#L32) · [第 13 条 · 义务](行为规范008.lean#L36) · [第 14 条 · 义务](行为规范008.lean#L40) · [第 15 条 · 义务](行为规范008.lean#L44) · [第 16 条 · 义务](行为规范008.lean#L48) · [第 18 条 · 义务](行为规范008.lean#L52) · [第 19 条 · 义务](行为规范008.lean#L56) · [第 20 条 · 义务](行为规范008.lean#L60) · [第 21 条 · 义务](行为规范008.lean#L64) · [第 23 条 · 义务](行为规范008.lean#L68) · [第 24 条 · 义务](行为规范008.lean#L72) · [第 25 条 · 义务](行为规范008.lean#L76) · [第 26 条 · 义务](行为规范008.lean#L80) · [第 28 条 · 义务](行为规范008.lean#L84) · [第 31 条 · 义务](行为规范008.lean#L88) · [第 32 条 · 义务](行为规范008.lean#L92) · [第 34 条 · 义务](行为规范008.lean#L96) · [第 36 条 · 义务](行为规范008.lean#L100) · [第 39 条 · 义务](行为规范008.lean#L104) · [第 41 条 · 禁止行为](条文补录002.lean#L2082) · [第 44 条 · 义务](行为规范008.lean#L108) · [第 45 条 · 义务](行为规范008.lean#L112) · [第 46 条 · 义务](行为规范008.lean#L116) · [第 47 条 · 义务](行为规范008.lean#L120) · [第 48 条 · 义务](行为规范008.lean#L124) · [第 51 条 · 义务](行为规范008.lean#L128) · [第 55 条 · 义务](行为规范008.lean#L132) · [第 56 条 · 义务](行为规范008.lean#L136) · [第 60 条 · 义务](行为规范008.lean#L140) · [第 65 条 · 施行日](条文补录002.lean#L2104) |
| [内蒙古自治区精神卫生条例](原文/内蒙古自治区精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a) | 53 | [第 3 条 · 义务](行为规范008.lean#L147) · [第 9 条 · 义务](行为规范008.lean#L151) · [第 10 条 · 义务](行为规范008.lean#L155) · [第 12 条 · 义务](行为规范008.lean#L159) · [第 19 条 · 义务](行为规范008.lean#L163) · [第 21 条 · 义务](行为规范008.lean#L167) · [第 22 条 · 义务](行为规范008.lean#L171) · [第 23 条 · 义务](行为规范008.lean#L175) · [第 25 条 · 义务](行为规范008.lean#L179) · [第 29 条 · 义务](行为规范008.lean#L183) · [第 31 条 · 义务](行为规范008.lean#L187) · [第 33 条 · 义务](行为规范008.lean#L191) · [第 35 条 · 分项义务](条文补录302.lean#L165) · [第 36 条 · 义务](行为规范008.lean#L195) · [第 37 条 · 义务](行为规范008.lean#L199) · [第 39 条 · 义务](行为规范008.lean#L203) · [第 40 条 · 义务](行为规范008.lean#L207) · [第 42 条 · 义务](行为规范008.lean#L211) · [第 43 条 · 义务](行为规范008.lean#L215) · [第 44 条 · 义务](行为规范008.lean#L219) · [第 48 条 · 任一情形](条文补录002.lean#L2117) |
| [内蒙古自治区红十字会条例](原文/内蒙古自治区红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c) | 47 | [第 5 条 · 义务](行为规范008.lean#L226) · [第 12 条 · 分项义务](条文补录302.lean#L186) · [第 19 条 · 义务](行为规范008.lean#L230) · [第 21 条 · 义务](行为规范008.lean#L234) · [第 22 条 · 义务](行为规范008.lean#L238) · [第 23 条 · 义务](行为规范008.lean#L242) · [第 24 条 · 义务](行为规范008.lean#L246) · [第 31 条 · 禁止行为](条文补录002.lean#L2132) · [第 37 条 · 期限余量](数值规则.lean#L1165) |
| [内蒙古自治区统计管理条例](原文/内蒙古自治区统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6) | 37 | [第 13 条 · 日数余量](条文补录002.lean#L2149) · [第 22 条 · 期限余量](数值规则.lean#L1179) · [第 35 条 · 日数余量](条文补录002.lean#L2164) |
| [内蒙古自治区老年人权益保障条例](原文/内蒙古自治区老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef) | 40 | [第 5 条 · 义务](行为规范002.lean#L402) · [第 6 条 · 义务](行为规范002.lean#L406) · [第 8 条 · 义务](行为规范002.lean#L410) · [第 15 条 · 义务](行为规范002.lean#L414) · [第 17 条 · 义务](行为规范002.lean#L418) · [第 18 条 · 义务](行为规范002.lean#L422) · [第 19 条 · 义务](行为规范002.lean#L426) · [第 22 条 · 义务](行为规范002.lean#L430) · [第 23 条 · 义务](行为规范002.lean#L434) · [第 28 条 · 义务](行为规范002.lean#L438) · [第 29 条 · 义务](行为规范002.lean#L442) · [第 30 条 · 义务](行为规范002.lean#L446) · [第 31 条 · 义务](行为规范002.lean#L450) · [第 32 条 · 义务](行为规范002.lean#L454) · [第 34 条 · 义务](行为规范002.lean#L458) · [第 35 条 · 义务](行为规范002.lean#L462) · [第 36 条 · 义务](行为规范002.lean#L466) |
| [内蒙古自治区肉业高质量发展促进条例](原文/内蒙古自治区肉业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c) | 45 | [第 6 条 · 义务](行为规范008.lean#L253) · [第 7 条 · 义务](行为规范008.lean#L257) · [第 8 条 · 义务](行为规范008.lean#L261) · [第 9 条 · 义务](行为规范008.lean#L265) · [第 10 条 · 义务](行为规范008.lean#L269) · [第 11 条 · 义务](行为规范008.lean#L273) · [第 12 条 · 义务](行为规范008.lean#L277) · [第 13 条 · 义务](行为规范008.lean#L281) · [第 15 条 · 义务](行为规范008.lean#L285) · [第 16 条 · 义务](行为规范008.lean#L289) · [第 18 条 · 义务](行为规范008.lean#L293) · [第 19 条 · 义务](行为规范008.lean#L297) · [第 20 条 · 义务](行为规范008.lean#L301) · [第 21 条 · 义务](行为规范008.lean#L305) · [第 24 条 · 数量下限](条文补录101.lean#L1982) · [第 29 条 · 义务](行为规范008.lean#L309) · [第 30 条 · 义务](行为规范008.lean#L313) · [第 31 条 · 义务](行为规范008.lean#L317) · [第 42 条 · 义务](行为规范008.lean#L321) · [第 45 条 · 施行日](条文补录002.lean#L2177) |
| [内蒙古自治区节约用水条例](原文/内蒙古自治区节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29) | 47 | [第 5 条 · 义务](行为规范008.lean#L328) · [第 7 条 · 义务](行为规范008.lean#L332) · [第 20 条 · 义务](行为规范008.lean#L336) · [第 21 条 · 义务](行为规范008.lean#L340) · [第 22 条 · 义务](行为规范008.lean#L344) · [第 23 条 · 义务](行为规范008.lean#L348) · [第 24 条 · 义务](行为规范008.lean#L352) · [第 26 条 · 义务](行为规范008.lean#L356) · [第 27 条 · 义务](行为规范008.lean#L360) · [第 29 条 · 义务](行为规范008.lean#L364) · [第 31 条 · 义务](行为规范008.lean#L368) · [第 33 条 · 义务](行为规范008.lean#L372) · [第 34 条 · 义务](行为规范008.lean#L376) · [第 35 条 · 义务](行为规范008.lean#L380) · [第 36 条 · 义务](行为规范008.lean#L384) · [第 38 条 · 义务](行为规范008.lean#L388) · [第 39 条 · 义务](行为规范008.lean#L392) · [第 42 条 · 义务](行为规范008.lean#L396) · [第 44 条 · 任一情形](条文补录002.lean#L2190) · [第 45 条 · 罚款区间](数值规则.lean#L1194) · [第 47 条 · 施行日](条文补录002.lean#L2206) |
| [内蒙古自治区草原保护和管理条例](原文/内蒙古自治区草原保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86) | 66 | [第 4 条 · 义务](行为规范002.lean#L473) · [第 8 条 · 义务](行为规范002.lean#L477) · [第 19 条 · 义务](行为规范002.lean#L481) · [第 21 条 · 义务](行为规范002.lean#L485) · [第 23 条 · 义务](行为规范002.lean#L489) · [第 24 条 · 义务](行为规范002.lean#L493) · [第 35 条 · 义务](行为规范002.lean#L497) · [第 41 条 · 义务](行为规范002.lean#L501) · [第 42 条 · 义务](行为规范002.lean#L505) · [第 47 条 · 义务](行为规范002.lean#L509) · [第 53 条 · 义务](行为规范002.lean#L513) · [第 54 条 · 义务](行为规范002.lean#L517) · [第 59 条 · 义务](行为规范002.lean#L521) · [第 60 条 · 义务](行为规范002.lean#L525) · [第 62 条 · 倍数罚款](条文补录101.lean#L1995) |
| [内蒙古自治区草畜平衡和禁牧休牧条例](原文/内蒙古自治区草畜平衡和禁牧休牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4) | 40 | [第 9 条 · 数量下限](条文补录101.lean#L2009) · [第 13 条 · 义务](行为规范008.lean#L403) · [第 14 条 · 义务](行为规范008.lean#L407) · [第 16 条 · 分项义务](条文补录302.lean#L211) · [第 19 条 · 义务](行为规范008.lean#L411) · [第 22 条 · 义务](行为规范008.lean#L415) · [第 24 条 · 期限余量](数值规则.lean#L1207) · [第 25 条 · 义务](行为规范008.lean#L419) · [第 27 条 · 义务](行为规范008.lean#L423) · [第 32 条 · 分项义务](条文补录302.lean#L229) · [第 34 条 · 罚款区间](条文补录002.lean#L2219) · [第 35 条 · 倍数罚款](条文补录101.lean#L2021) |
| [内蒙古自治区行政执法监督条例](原文/内蒙古自治区行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93) | 41 | [第 8 条 · 义务](行为规范008.lean#L430) · [第 19 条 · 义务](行为规范008.lean#L434) · [第 21 条 · 义务](行为规范008.lean#L438) · [第 26 条 · 日数余量](条文补录002.lean#L2232) · [第 28 条 · 日数余量](条文补录002.lean#L2246) · [第 30 条 · 任一情形](条文补录002.lean#L2259) · [第 31 条 · 列举情形之一](条文补录302.lean#L249) · [第 32 条 · 列举情形之一](条文补录302.lean#L269) · [第 34 条 · 任一情形](条文补录002.lean#L2274) · [第 35 条 · 期限余量](数值规则.lean#L1220) |
| [内蒙古自治区见义勇为人员奖励和保护条例](原文/内蒙古自治区见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7) | 27 | [第 6 条 · 任一情形](条文补录002.lean#L2291) · [第 14 条 · 义务](行为规范008.lean#L445) · [第 20 条 · 义务](行为规范008.lean#L449) |
| [内蒙古自治区计量管理条例](原文/内蒙古自治区计量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a) | 33 | [第 11 条 · 禁止行为](条文补录002.lean#L2308) · [第 18 条 · 分项义务](条文补录302.lean#L291) · [第 19 条 · 期限余量](数值规则.lean#L1234) · [第 21 条 · 义务](行为规范008.lean#L456) · [第 28 条 · 义务](行为规范008.lean#L460) · [第 30 条 · 罚款上限](条文补录101.lean#L2035) |
| [内蒙古自治区边境管理条例](原文/内蒙古自治区边境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9) | 40 | [第 11 条 · 义务](行为规范008.lean#L467) · [第 12 条 · 义务](行为规范008.lean#L471) · [第 24 条 · 义务](行为规范008.lean#L475) · [第 28 条 · 义务](行为规范008.lean#L479) · [第 30 条 · 禁止](行为规范008.lean#L483) · [第 33 条 · 禁止](行为规范008.lean#L487) · [第 35 条 · 罚款区间](数值规则.lean#L1248) · [第 36 条 · 罚款区间](条文补录002.lean#L2326) · [第 40 条 · 施行日](条文补录002.lean#L2342) |
| [内蒙古自治区道路运输条例](原文/内蒙古自治区道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24) | 41 | [第 5 条 · 义务](行为规范008.lean#L494) · [第 6 条 · 义务](行为规范008.lean#L498) · [第 13 条 · 禁止](行为规范008.lean#L502) · [第 20 条 · 义务](行为规范008.lean#L506) · [第 21 条 · 义务](行为规范008.lean#L510) · [第 22 条 · 期限余量](数值规则.lean#L1264) · [第 23 条 · 义务](行为规范008.lean#L514) · [第 24 条 · 义务](行为规范008.lean#L518) · [第 25 条 · 义务](行为规范008.lean#L522) · [第 28 条 · 义务](行为规范008.lean#L526) · [第 30 条 · 义务](行为规范008.lean#L530) · [第 32 条 · 日数余量](条文补录002.lean#L2355) · [第 34 条 · 任一情形](条文补录002.lean#L2370) · [第 36 条 · 罚款区间](条文补录002.lean#L2385) · [第 37 条 · 罚款区间](条文补录002.lean#L2398) · [第 38 条 · 罚款区间](条文补录002.lean#L2411) |
| [内蒙古自治区邮政条例](原文/内蒙古自治区邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a) | 58 | [第 8 条 · 义务](行为规范008.lean#L537) · [第 9 条 · 义务](行为规范008.lean#L541) · [第 11 条 · 义务](行为规范008.lean#L545) · [第 17 条 · 义务](行为规范008.lean#L549) · [第 18 条 · 提前量](条文补录101.lean#L2050) · [第 19 条 · 日数余量](条文补录002.lean#L2424) · [第 20 条 · 义务](行为规范008.lean#L553) · [第 21 条 · 义务](行为规范008.lean#L557) · [第 22 条 · 义务](行为规范008.lean#L561) · [第 23 条 · 期限余量](数值规则.lean#L1278) · [第 25 条 · 义务](行为规范008.lean#L565) · [第 26 条 · 禁止行为](条文补录002.lean#L2439) · [第 27 条 · 义务](行为规范008.lean#L569) · [第 31 条 · 任一情形](条文补录002.lean#L2459) · [第 35 条 · 提前量](条文补录101.lean#L2061) · [第 39 条 · 义务](行为规范008.lean#L573) · [第 41 条 · 义务](行为规范008.lean#L577) · [第 44 条 · 禁止行为](条文补录002.lean#L2475) · [第 45 条 · 义务](行为规范008.lean#L581) · [第 46 条 · 义务](行为规范008.lean#L585) · [第 47 条 · 义务](行为规范008.lean#L589) · [第 48 条 · 数量下限](条文补录101.lean#L2072) · [第 49 条 · 义务](行为规范008.lean#L593) · [第 50 条 · 义务](行为规范008.lean#L597) · [第 51 条 · 罚款区间](条文补录002.lean#L2496) · [第 52 条 · 罚款区间](条文补录002.lean#L2509) · [第 53 条 · 任一情形](条文补录002.lean#L2522) · [第 55 条 · 罚款上限](条文补录101.lean#L2084) · [第 56 条 · 罚款区间](条文补录002.lean#L2538) |
| [内蒙古自治区重要经济目标防护管理条例](原文/内蒙古自治区重要经济目标防护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f) | 25 | [第 6 条 · 义务](行为规范008.lean#L604) · [第 8 条 · 分项义务](条文补录302.lean#L310) · [第 9 条 · 分项义务](条文补录302.lean#L331) · [第 10 条 · 分项义务](条文补录302.lean#L349) · [第 11 条 · 分项义务](条文补录302.lean#L367) · [第 17 条 · 义务](行为规范008.lean#L608) · [第 19 条 · 禁止](行为规范008.lean#L612) · [第 20 条 · 义务](行为规范008.lean#L616) · [第 21 条 · 义务](行为规范008.lean#L620) · [第 23 条 · 罚款区间](数值规则.lean#L1291) |
| [内蒙古自治区防沙治沙条例](原文/内蒙古自治区防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579) | 59 | [第 5 条 · 义务](行为规范002.lean#L532) · [第 8 条 · 义务](行为规范002.lean#L536) · [第 9 条 · 义务](行为规范002.lean#L540) · [第 11 条 · 义务](行为规范002.lean#L544) · [第 17 条 · 义务](行为规范002.lean#L548) · [第 18 条 · 义务](行为规范002.lean#L552) · [第 19 条 · 义务](行为规范002.lean#L556) · [第 20 条 · 义务](行为规范002.lean#L560) · [第 23 条 · 义务](行为规范002.lean#L564) · [第 24 条 · 义务](行为规范002.lean#L568) · [第 27 条 · 义务](行为规范002.lean#L572) · [第 30 条 · 义务](行为规范002.lean#L576) · [第 32 条 · 义务](行为规范002.lean#L580) · [第 33 条 · 义务](行为规范002.lean#L584) · [第 34 条 · 义务](行为规范002.lean#L588) · [第 35 条 · 义务](行为规范002.lean#L592) · [第 42 条 · 义务](行为规范002.lean#L596) · [第 43 条 · 义务](行为规范002.lean#L600) · [第 44 条 · 义务](行为规范002.lean#L604) · [第 45 条 · 义务](行为规范002.lean#L608) · [第 46 条 · 义务](行为规范002.lean#L612) · [第 49 条 · 义务](行为规范002.lean#L616) · [第 50 条 · 义务](行为规范002.lean#L620) · [第 51 条 · 义务](行为规范002.lean#L624) · [第 54 条 · 义务](行为规范002.lean#L628) · [第 55 条 · 义务](行为规范002.lean#L632) |
| [内蒙古自治区防震减灾条例](原文/内蒙古自治区防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6) | 61 | [第 4 条 · 义务](行为规范008.lean#L627) · [第 6 条 · 义务](行为规范008.lean#L631) · [第 8 条 · 义务](行为规范008.lean#L635) · [第 15 条 · 义务](行为规范008.lean#L639) · [第 19 条 · 义务](行为规范008.lean#L643) · [第 23 条 · 义务](行为规范008.lean#L647) · [第 24 条 · 义务](行为规范008.lean#L651) · [第 28 条 · 义务](行为规范008.lean#L655) · [第 32 条 · 义务](行为规范008.lean#L659) · [第 33 条 · 义务](行为规范008.lean#L663) · [第 34 条 · 义务](行为规范008.lean#L667) · [第 36 条 · 义务](行为规范008.lean#L671) · [第 37 条 · 义务](行为规范008.lean#L675) · [第 45 条 · 义务](行为规范008.lean#L679) · [第 48 条 · 义务](行为规范008.lean#L683) · [第 52 条 · 义务](行为规范008.lean#L687) · [第 53 条 · 义务](行为规范008.lean#L691) · [第 56 条 · 罚款区间](条文补录003.lean#L14) · [第 57 条 · 罚款区间](条文补录003.lean#L30) · [第 58 条 · 罚款区间](数值规则.lean#L1304) |
| [内蒙古自治区非物质文化遗产保护条例](原文/内蒙古自治区非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f) | 62 | [第 5 条 · 义务](行为规范008.lean#L698) · [第 11 条 · 全部条件](条文补录003.lean#L43) · [第 14 条 · 过半数](条文补录101.lean#L2095) · [第 15 条 · 义务](行为规范008.lean#L702) · [第 16 条 · 期限余量](数值规则.lean#L1317) · [第 17 条 · 义务](行为规范008.lean#L706) · [第 19 条 · 全部条件](条文补录003.lean#L61) · [第 21 条 · 分项义务](条文补录302.lean#L390) · [第 22 条 · 义务](行为规范008.lean#L710) · [第 25 条 · 全部条件](条文补录003.lean#L80) · [第 27 条 · 分项义务](条文补录302.lean#L410) · [第 30 条 · 义务](行为规范008.lean#L714) · [第 33 条 · 义务](行为规范008.lean#L718) · [第 34 条 · 日数余量](条文补录003.lean#L96) · [第 37 条 · 义务](行为规范008.lean#L722) · [第 40 条 · 义务](行为规范008.lean#L726) · [第 41 条 · 义务](行为规范008.lean#L730) · [第 44 条 · 义务](行为规范008.lean#L734) · [第 52 条 · 义务](行为规范008.lean#L738) · [第 56 条 · 义务](行为规范008.lean#L742) · [第 57 条 · 义务](行为规范008.lean#L746) |
| [内蒙古自治区革命文物保护利用条例](原文/内蒙古自治区革命文物保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65) | 50 | [第 9 条 · 义务](行为规范008.lean#L753) · [第 11 条 · 义务](行为规范008.lean#L757) · [第 12 条 · 义务](行为规范008.lean#L761) · [第 15 条 · 义务](行为规范008.lean#L765) · [第 16 条 · 义务](行为规范008.lean#L769) · [第 17 条 · 义务](行为规范008.lean#L773) · [第 19 条 · 义务](行为规范008.lean#L777) · [第 24 条 · 分项义务](条文补录302.lean#L429) · [第 29 条 · 禁止行为](条文补录003.lean#L110) · [第 35 条 · 义务](行为规范008.lean#L781) · [第 36 条 · 数量上限](条文补录101.lean#L2111) · [第 38 条 · 义务](行为规范008.lean#L785) · [第 39 条 · 义务](行为规范008.lean#L789) · [第 40 条 · 义务](行为规范008.lean#L793) |
| [内蒙古自治区预算审查监督条例](原文/内蒙古自治区预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8) | 46 | [第 5 条 · 义务](行为规范002.lean#L639) · [第 12 条 · 义务](行为规范002.lean#L643) · [第 13 条 · 义务](行为规范002.lean#L647) · [第 14 条 · 义务](行为规范002.lean#L651) · [第 17 条 · 义务](行为规范002.lean#L655) · [第 32 条 · 义务](行为规范002.lean#L659) · [第 34 条 · 义务](行为规范002.lean#L663) · [第 40 条 · 义务](行为规范002.lean#L667) · [第 42 条 · 义务](行为规范002.lean#L671) |
| [内蒙古自治区预算绩效管理条例](原文/内蒙古自治区预算绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764) | 44 | [第 10 条 · 义务](行为规范008.lean#L800) · [第 16 条 · 义务](行为规范008.lean#L804) · [第 22 条 · 义务](行为规范008.lean#L808) · [第 25 条 · 义务](行为规范008.lean#L812) · [第 27 条 · 义务](行为规范008.lean#L816) · [第 31 条 · 义务](行为规范008.lean#L820) · [第 35 条 · 义务](行为规范008.lean#L824) · [第 36 条 · 义务](行为规范008.lean#L828) · [第 41 条 · 义务](行为规范008.lean#L832) · [第 44 条 · 施行日](条文补录003.lean#L133) |
| [内蒙古自治区预防和查处窃电行为条例](原文/内蒙古自治区预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6) | 27 | [第 3 条 · 义务](行为规范008.lean#L839) · [第 7 条 · 数量下限](条文补录101.lean#L2125) · [第 10 条 · 数量下限](条文补录101.lean#L2138) · [第 13 条 · 分项义务](条文补录302.lean#L452) · [第 14 条 · 任一情形](条文补录003.lean#L146) · [第 16 条 · 列举情形之一](条文补录302.lean#L472) · [第 17 条 · 日数余量](条文补录003.lean#L162) · [第 18 条 · 数量上限](条文补录102.lean#L13) · [第 20 条 · 罚款区间](数值规则.lean#L1330) |
| [内蒙古自治区额济纳胡杨林保护条例](原文/内蒙古自治区额济纳胡杨林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061) | 44 | [第 7 条 · 义务](行为规范008.lean#L846) · [第 11 条 · 义务](行为规范008.lean#L850) · [第 12 条 · 义务](行为规范008.lean#L854) · [第 17 条 · 义务](行为规范008.lean#L858) · [第 18 条 · 义务](行为规范008.lean#L862) · [第 19 条 · 义务](行为规范008.lean#L866) · [第 20 条 · 义务](行为规范008.lean#L870) · [第 21 条 · 义务](行为规范008.lean#L874) · [第 22 条 · 义务](行为规范008.lean#L878) · [第 23 条 · 义务](行为规范008.lean#L882) · [第 24 条 · 义务](行为规范008.lean#L886) · [第 25 条 · 义务](行为规范008.lean#L890) · [第 26 条 · 义务](行为规范008.lean#L894) · [第 27 条 · 义务](行为规范008.lean#L898) · [第 28 条 · 禁止行为](条文补录003.lean#L178) · [第 29 条 · 义务](行为规范008.lean#L902) · [第 35 条 · 义务](行为规范008.lean#L906) · [第 36 条 · 义务](行为规范008.lean#L910) · [第 37 条 · 义务](行为规范008.lean#L914) · [第 41 条 · 罚款区间](条文补录003.lean#L201) · [第 42 条 · 罚款区间](数值规则.lean#L1348) |
| [内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例](原文/内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb) | 56 | [第 8 条 · 义务](行为规范008.lean#L921) · [第 15 条 · 工作日数余量](条文补录003.lean#L214) · [第 18 条 · 期限余量](数值规则.lean#L1361) · [第 19 条 · 任一情形](条文补录003.lean#L229) · [第 23 条 · 全部条件](条文补录003.lean#L248) · [第 24 条 · 分项义务](条文补录302.lean#L493) · [第 26 条 · 全部条件](条文补录003.lean#L265) · [第 27 条 · 分项义务](条文补录302.lean#L521) · [第 28 条 · 全部条件](条文补录003.lean#L282) · [第 29 条 · 数量下限](条文补录102.lean#L33) · [第 31 条 · 分项义务](条文补录302.lean#L547) · [第 34 条 · 分项义务](条文补录302.lean#L570) · [第 35 条 · 义务](行为规范008.lean#L925) · [第 36 条 · 义务](行为规范008.lean#L929) · [第 37 条 · 义务](行为规范008.lean#L933) · [第 40 条 · 义务](行为规范008.lean#L937) · [第 43 条 · 义务](行为规范008.lean#L941) · [第 44 条 · 罚款区间](条文补录003.lean#L298) · [第 45 条 · 罚款区间](条文补录003.lean#L312) · [第 46 条 · 罚款区间](条文补录003.lean#L325) · [第 47 条 · 罚款区间](条文补录003.lean#L338) · [第 50 条 · 罚款区间](条文补录003.lean#L351) · [第 51 条 · 罚款区间](条文补录003.lean#L365) · [第 52 条 · 罚款区间](条文补录003.lean#L379) · [第 56 条 · 施行日](条文补录003.lean#L392) |
| [内蒙古自治区饮用水水源保护条例](原文/内蒙古自治区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559) | 37 | [第 5 条 · 义务](行为规范008.lean#L948) · [第 14 条 · 义务](行为规范008.lean#L952) · [第 15 条 · 禁止行为](条文补录003.lean#L405) · [第 16 条 · 禁止行为](条文补录003.lean#L423) · [第 17 条 · 禁止行为](条文补录003.lean#L443) · [第 22 条 · 义务](行为规范008.lean#L956) · [第 25 条 · 义务](行为规范008.lean#L960) · [第 27 条 · 义务](行为规范008.lean#L964) · [第 28 条 · 义务](行为规范008.lean#L968) · [第 29 条 · 义务](行为规范008.lean#L972) · [第 31 条 · 义务](行为规范008.lean#L976) · [第 33 条 · 义务](行为规范008.lean#L980) |
| [内蒙古自治区高速公路条例](原文/内蒙古自治区高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275) | 61 | [第 8 条 · 义务](行为规范008.lean#L987) · [第 12 条 · 义务](行为规范008.lean#L991) · [第 19 条 · 义务](行为规范008.lean#L995) · [第 20 条 · 义务](行为规范008.lean#L999) · [第 21 条 · 提前量](条文补录102.lean#L51) · [第 38 条 · 义务](行为规范008.lean#L1003) · [第 39 条 · 义务](行为规范008.lean#L1007) · [第 44 条 · 义务](行为规范008.lean#L1011) · [第 46 条 · 禁止行为](条文补录003.lean#L458) · [第 47 条 · 禁止行为](条文补录003.lean#L479) · [第 48 条 · 义务](行为规范008.lean#L1015) · [第 55 条 · 罚款上限](条文补录102.lean#L63) · [第 56 条 · 罚款区间](条文补录003.lean#L498) · [第 57 条 · 任一情形](条文补录003.lean#L511) · [第 58 条 · 罚款区间](数值规则.lean#L1376) |
| [内蒙古自治区黑土地保护条例](原文/内蒙古自治区黑土地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a) | 55 | [第 4 条 · 义务](行为规范009.lean#L12) · [第 7 条 · 义务](行为规范009.lean#L16) · [第 9 条 · 义务](行为规范009.lean#L20) · [第 10 条 · 义务](行为规范009.lean#L24) · [第 11 条 · 义务](行为规范009.lean#L28) · [第 14 条 · 义务](行为规范009.lean#L32) · [第 16 条 · 义务](行为规范009.lean#L36) · [第 17 条 · 义务](行为规范009.lean#L40) · [第 18 条 · 义务](行为规范009.lean#L44) · [第 19 条 · 义务](行为规范009.lean#L48) · [第 20 条 · 义务](行为规范009.lean#L52) · [第 21 条 · 义务](行为规范009.lean#L56) · [第 23 条 · 义务](行为规范009.lean#L60) · [第 24 条 · 义务](行为规范009.lean#L64) · [第 25 条 · 义务](行为规范009.lean#L68) · [第 26 条 · 义务](行为规范009.lean#L72) · [第 30 条 · 义务](行为规范009.lean#L76) · [第 31 条 · 义务](行为规范009.lean#L80) · [第 32 条 · 义务](行为规范009.lean#L84) · [第 33 条 · 义务](行为规范009.lean#L88) · [第 34 条 · 义务](行为规范009.lean#L92) · [第 35 条 · 义务](行为规范009.lean#L96) · [第 36 条 · 义务](行为规范009.lean#L100) · [第 37 条 · 义务](行为规范009.lean#L104) · [第 39 条 · 义务](行为规范009.lean#L108) · [第 40 条 · 禁止行为](条文补录003.lean#L526) · [第 43 条 · 义务](行为规范009.lean#L112) · [第 45 条 · 义务](行为规范009.lean#L116) · [第 46 条 · 义务](行为规范009.lean#L120) · [第 49 条 · 倍数罚款](条文补录102.lean#L74) · [第 50 条 · 罚款区间](数值规则.lean#L1389) · [第 51 条 · 罚款区间](条文补录003.lean#L548) · [第 55 条 · 施行日](条文补录003.lean#L561) |
| [内蒙古自治区人民代表大会常务委员会关于加强检察公益诉讼工作的决定](原文/内蒙古自治区人民代表大会常务委员会关于加强检察公益诉讼工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee98ef1477a54) | 待核 | — |
| [内蒙古自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定](原文/内蒙古自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168e4f434bc0da9) | 待核 | — |
