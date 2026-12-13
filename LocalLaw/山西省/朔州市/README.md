# 朔州市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 21 件**　共归档 21 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 872 / 872 个可计条号，其中 851 条涉及具体规则，另有 21 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [朔州市人民代表大会代表建议、批评和意见的提出和处理办法](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db)

索引公布日 2019-06-05，施行日 2019-07-01。

> 第十六条　代表建议、批评和意见需要两个以上单位共同研究处理的，交办时应当确定主办单位和协办单位，由主办单位会同协办单位共同研究处理。

[第 16 条 · 共同研究处理的交办及处理要求 · 查看 Lean 形式化](朔州市人民代表大会代表建议、批评和意见的提出和处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同研究处理的交办及处理要求。只有确需两个以上单位共同处理的情形才触发本条的主协办安排。 -/
def jointHandlingCompliant (unitsNeeded : Nat) (leadAssigned coorganizerAssigned jointHandling : Bool) : Bool :=
  if unitsNeeded >= 2 then leadAssigned && coorganizerAssigned && jointHandling else true

theorem jointHandlingNeedsCoorganizer (n : Nat) (lead joint : Bool) (h : 2 ≤ n) :
    jointHandlingCompliant n lead false joint = false := by
  simp [jointHandlingCompliant, h]

example : jointHandlingCompliant 2 true true true = true := rfl
example : jointHandlingCompliant 3 true false true = false := rfl
```

</details>

> 第二十二条　承办单位应当区别不同情况，将处理代表建议、批评和意见的结果答复代表：
> （一）能够解决的问题，解决后及时明确答复代表；
> （二）一时难以解决的问题，应当先向代表如实说明情况，做出办理计划，明确办理时限，在解决后再行答复代表；
> （三）因法律、法规、政策的规定或者受客观条件限制确实不能解决的问题，应当如实向代表说明情况。

[第 22 条 · 三种办理结果的答复要求 · 查看 Lean 形式化](朔州市人民代表大会代表建议、批评和意见的提出和处理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三种办理结果的答复要求。按问题可解决、暂难解决和确实不能解决分支检查。暂难解决分支的末项表示解决后再行答复。 -/
inductive ResolutionCapacity where
  | solvable
  | delayed
  | impossible

def replyCompliant (capacity : ResolutionCapacity)
    (timelyClearAfterResolution truthfulExplanation plan deadline followupAfterResolution : Bool) : Bool :=
  match capacity with
  | .solvable => timelyClearAfterResolution
  | .delayed => truthfulExplanation && plan && deadline && followupAfterResolution
  | .impossible => truthfulExplanation

theorem delayedReplyNeedsDeadline (a b c d : Bool) :
    replyCompliant .delayed a b c false d = false := by
  simp [replyCompliant]

example : replyCompliant .delayed false true true true true = true := rfl
example : replyCompliant .delayed false true true false true = false := rfl
example : replyCompliant .impossible false true false false false = true := rfl
```

</details>

> 第三十条　市人大常委会每年听取并审议市人民政府、市中级人民法院、市人民检察院关于代表建议、批评和意见办理情况的报告，并将报告印发市人民代表大会会议。

[第 30 条 · 代表建议办理报告的年度审议 · 查看 Lean 形式化](朔州市人民代表大会代表建议、批评和意见的提出和处理办法.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议办理报告的年度审议。市人大常委会每年听取审议政府法院检察院的办理报告并印发本级人大会议 -/
def annualDeputyProposalReporting (municipalStandingCommittee yearlyReportsFromGovernmentCourtAndProcuratorate heardAndReviewed circulatedToCongress : Bool) : Bool :=
  municipalStandingCommittee && yearlyReportsFromGovernmentCourtAndProcuratorate && heardAndReviewed && circulatedToCongress

theorem annualDeputyProposalReportingBoundary :
    annualDeputyProposalReporting true true true true = true ∧ annualDeputyProposalReporting true true true false = false := by decide

example : annualDeputyProposalReporting true true true true = true := by decide
example : annualDeputyProposalReporting true true true false = false := by decide
```

</details>

### [朔州市人民代表大会代表议案的提出和处理办法](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4)

索引公布日 2019-06-05，施行日 2019-07-01。

> 第二条　本办法所称代表议案，是指市人民代表大会一个代表团或者代表十人以上联名，向市人民代表大会提出的属于市人民代表大会职权范围内的议事原案。

[第 2 条 · 代表议案的定义 · 查看 Lean 形式化](朔州市人民代表大会代表议案的提出和处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案的定义。形式化向市人民代表大会提出、属于其职权范围，且由一个代表团提出或十名以上代表联名的议事原案。 -/
def qualifiesAsMotion (assemblyRecipient withinRemit : Bool)
    (delegationCount signers : Nat) : Prop :=
  assemblyRecipient = true ∧ withinRemit = true ∧ (delegationCount = 1 ∨ 10 ≤ signers)

theorem below_ten_without_delegation (toAssembly inRemit : Bool) (signers : Nat)
    (hs : signers < 10) : ¬ qualifiesAsMotion toAssembly inRemit 0 signers := by
  intro h
  rcases h.2.2 with one | enough
  · contradiction
  · exact (Nat.not_le_of_gt hs) enough

example : qualifiesAsMotion true true 0 10 := by
  unfold qualifiesAsMotion
  decide
example : ¬ qualifiesAsMotion true true 0 9 := by
  unfold qualifiesAsMotion
  decide
```

</details>

> 第三条　代表提出议案是执行代表职务，参加行使国家权力的一项重要工作。
> 处理代表议案，是有关机关或者机构的法定职责。

[第 3 条 · 提出与处理的职责 · 查看 Lean 形式化](朔州市人民代表大会代表议案的提出和处理办法.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提出与处理的职责。代表提出议案属于履职并参与行使国家权力，有关机关或机构处理议案属于法定职责 -/
inductive ProposalAction where
  | memberSubmission | competentBodyHandling | unrelated
def proposalRole : ProposalAction → Option (Bool × Bool × Bool)
  | .memberSubmission => some (true, true, false)
  | .competentBodyHandling => some (false, false, true)
  | .unrelated => none
theorem proposalRoles :
    proposalRole .memberSubmission = some (true, true, false) ∧
    proposalRole .competentBodyHandling = some (false, false, true) := by decide
example : (proposalRole .memberSubmission).isSome = true := by decide
example : (proposalRole .unrelated).isSome = false := by decide
```

</details>

> 第十三条　大会秘书处议案办公室既是大会秘书处的工作机构，又是议案审查委员会的办公室，承办代表议案的具体事宜。

[第 13 条 · 议案办公室的机构属性和任务 · 查看 Lean 形式化](朔州市人民代表大会代表议案的提出和处理办法.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案办公室的机构属性和任务。议案办公室同时服务于秘书处和审查委员会并承办具体事宜 -/
inductive OfficeFunction where
  | secretariatWork | reviewCommitteeOffice | handleProposalDetails | finalConferenceDecision
def assignedOfficeFunction : OfficeFunction → Bool
  | .secretariatWork | .reviewCommitteeOffice | .handleProposalDetails => true
  | .finalConferenceDecision => false
theorem proposalOfficeMandates :
    assignedOfficeFunction .secretariatWork = true ∧
    assignedOfficeFunction .reviewCommitteeOffice = true ∧
    assignedOfficeFunction .handleProposalDetails = true := by decide
example : assignedOfficeFunction .handleProposalDetails = true := by decide
example : assignedOfficeFunction .finalConferenceDecision = false := by decide
```

</details>

> 第二十条　列入市人民代表大会议程的代表议案，在提请市人民代表大会全体会议表决前，提议案代表要求撤回的，经大会主席团同意，会议对该项议案的审议即行终止。代表要求撤回所提议案，应当采用书面形式。

[第 20 条 · 撤回与终止审议 · 查看 Lean 形式化](朔州市人民代表大会代表议案的提出和处理办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤回与终止审议。对已列入议程的议案，形式化提请全体会议表决前由提议案代表书面请求撤回并经主席团同意的终止审议条件。 -/
def terminatesDeliberation
    (onAgenda beforeSubmission proposerRequest written presidiumConsent : Bool) : Prop :=
  onAgenda = true ∧ beforeSubmission = true ∧ proposerRequest = true ∧
    written = true ∧ presidiumConsent = true

theorem withdrawal_without_approval (agenda before request written : Bool) :
    ¬ terminatesDeliberation agenda before request written false := by
  intro h
  have impossible := h.2.2.2.2
  contradiction

example : terminatesDeliberation true true true true true := by
  unfold terminatesDeliberation
  decide
example : ¬ terminatesDeliberation true true true false true := by
  unfold terminatesDeliberation
  decide
```

</details>

### [朔州市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04)

索引公布日 2026-08-04，施行日 2026-08-04。

> 第十九条　提请常务委员会会议审议的议案，应当在会议召开十日前将议案文本和说明提交常务委员会。
> 临时召集的常务委员会会议不适用前款规定。

[第 19 条 · 普通会议议案材料提交 · 查看 Lean 形式化](朔州市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通会议议案材料提交。常务委员会会议审议的议案文本和说明应至少提前十日提交，临时召集会议不适用。 -/
def billSubmissionMeetsArticle (temporary billText explanation : Bool) (daysBefore : Nat) : Bool :=
  temporary || (billText && explanation && decide (10 ≤ daysBefore))

theorem nineDaysInsufficientForOrdinaryMeeting :
    billSubmissionMeetsArticle false true true 9 = false := rfl

example : billSubmissionMeetsArticle false true true 10 = true := rfl
example : billSubmissionMeetsArticle false true false 11 = false := rfl
example : billSubmissionMeetsArticle true true true 1 = true := rfl
```

</details>

> 第二十三条　列入常务委员会会议议程需要作出决议、决定的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，全体会议或者联组会议同意，可以暂不交付表决，交专门委员会进一步审议或者常务委员会有关工作机构、办事机构进一步研究，提出报告，由主任会议决定是否再次提请常务委员会会议审议。

[第 23 条 · 议程内议案暂不交付表决 · 查看 Lean 形式化](朔州市人民代表大会常务委员会议事规则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议程内议案暂不交付表决。需要作出决议或决定的在议议案有重大问题需进一步研究时，由主任或主任会议提出，经全体会议或联组会议同意，可以暂不交付表决。 -/
def mayDeferBill (onAgenda decisionNeeded majorIssueNeedsStudy proposedByChair
    proposedByChairsMeeting plenaryAgrees jointGroupsAgree : Bool) : Bool :=
  onAgenda && decisionNeeded && majorIssueNeedsStudy &&
    (proposedByChair || proposedByChairsMeeting) && (plenaryAgrees || jointGroupsAgree)

theorem proposalInsufficientWithoutMeetingConsent :
    mayDeferBill true true true true false false false = false := rfl

example : mayDeferBill true true true false true false true = true := rfl
example : mayDeferBill true true false true false true false = false := rfl
```

</details>

> 第四十二条　交付表决的议案，有修正案的先表决修正案。

[第 42 条 · 表决顺序 · 查看 Lean 形式化](朔州市人民代表大会常务委员会议事规则.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决顺序。交付表决的议案有修正案时，先表决修正案。 -/
inductive VotingItem where
  | amendment | bill
  deriving DecidableEq
def billVotingOrder (hasAmendment : Bool) : List VotingItem :=
  if hasAmendment then [.amendment, .bill] else [.bill]
theorem amendmentVotesFirstIff (hasAmendment : Bool) :
    (billVotingOrder hasAmendment).head? = some .amendment ↔ hasAmendment = true := by
  cases hasAmendment <;> decide
example : (billVotingOrder true).head? = some .amendment := by decide
example : (billVotingOrder false).head? ≠ some .amendment := by decide
```

</details>

### [朔州市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042)

索引公布日 2017-05-22，施行日 2017-05-22。

> 第四条　市人民代表大会会议每年至少举行一次。一般在省人民代表大会会议之后召开。
> 市人民代表大会常务委员会（以下简称常务委员会）认为必要，或者有五分之一以上市人大代表提议，可以临时召开代表大会会议。

[第 4 条 · 临时会议 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时会议。常委会认为必要或者五分之一以上市人大代表提议，可以临时召开。 -/
def temporaryMeeting (necessary : Bool) (proposers total : Nat) : Prop :=
  necessary = true ∨ (0 < total ∧ total ≤ 5 * proposers)

theorem temporaryMeetingWithoutCommitteeDecision (proposers total : Nat) :
    temporaryMeeting false proposers total ↔ 0 < total ∧ total ≤ 5 * proposers := by
  simp [temporaryMeeting]

example : temporaryMeeting false 20 100 := by unfold temporaryMeeting; decide
example : ¬ temporaryMeeting false 19 100 := by unfold temporaryMeeting; decide
```

</details>

> 第六条　市人民代表大会会议有三分之二以上的市人大代表出席，方可举行。

[第 6 条 · 会议出席门槛 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议出席门槛。实际出席人数达到全体代表人数三分之二才达到门槛 -/
def meetsMeetingQuorum (present total : Nat) : Bool :=
  decide (2 * total ≤ 3 * present)
theorem meetingQuorumIff (present total : Nat) :
    meetsMeetingQuorum present total = true ↔ 2 * total ≤ 3 * present := by
  simp [meetsMeetingQuorum]
example : meetsMeetingQuorum 8 12 = true := by decide
example : meetsMeetingQuorum 7 12 = false := by decide
```

</details>

> 第十条　市人民代表大会会议举行前，市人大代表按照县（区）组成代表团，驻本市的部队代表编入所在县（区）代表团。
> 各代表团应当做好市人大代表和列席人员的报到工作。
> 各代表团全体会议推选代表团团长一人、副团长一至二人。代表团推选代表团团长、副团长会议，由主任会议确定的临时召集人主持。
> 各代表团可以分设若干代表小组，小组召集人由代表小组会议推选。

[第 10 条 · 代表团团长及副团长 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表团团长及副团长。代表团全体会议推选一名团长和一至两名副团长。 -/
def delegationLeadership (heads deputies : Nat) : Prop :=
  heads = 1 ∧ 1 ≤ deputies ∧ deputies ≤ 2

theorem deputyCountWithOneHead (deputies : Nat) :
    delegationLeadership 1 deputies ↔ deputies = 1 ∨ deputies = 2 := by
  unfold delegationLeadership
  omega

example : delegationLeadership 1 2 := by unfold delegationLeadership; decide
example : ¬ delegationLeadership 1 3 := by unfold delegationLeadership; decide
```

</details>

> 第十八条　主席团会议应当有三分之二以上的主席团成员出席，方可举行。
> 主席团的决定，采用电子表决器表决或者举手表决的方式进行，以主席团全体成员的过半数通过。

[第 18 条 · 主席团会议和决定 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团会议和决定。出席人数至少达到全体成员的三分之二，决定以电子表决或举手表决获得全体成员过半数同意。 -/
def presidiumDecision (electronic showOfHands : Bool) (present votes total : Nat) : Prop :=
  0 < total ∧ 2 * total ≤ 3 * present ∧
    (electronic = true ∨ showOfHands = true) ∧ total < 2 * votes

theorem exactHalfDoesNotPass (electronic showOfHands : Bool) (present votes : Nat) :
    ¬ presidiumDecision electronic showOfHands present votes (2 * votes) := by
  simp [presidiumDecision]

example : presidiumDecision false true 8 7 12 := by unfold presidiumDecision; decide
example : ¬ presidiumDecision true false 7 7 12 := by unfold presidiumDecision; decide
```

</details>

> 第二十条　主席团常务主席召集并主持主席团会议。

[第 20 条 · 主席团会议职责 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团会议职责。主席团常务主席召集并主持会议 -/
inductive PresidiumRole where
  | standingChair | otherMember
def article20Assignments : PresidiumRole → List String
  | .standingChair => ["convene", "preside"]
  | .otherMember => []
theorem standingChairDuties :
    "convene" ∈ article20Assignments .standingChair ∧
    "preside" ∈ article20Assignments .standingChair := by decide
example : "preside" ∈ article20Assignments .standingChair := by decide
example : "convene" ∉ article20Assignments .otherMember := by decide
```

</details>

> 第二十五条　在举行市人民代表大会会议时，主席团成员在主席台就座，市长、副市长、市中级人民法院院长、市人民检察院检察长也在主席台就座，经主席团同意的其他有关人士，也可在主席台就座。
> 担任每次代表大会全体会议的执行主席，在主席台前排就座。

[第 25 条 · 主席台就座和前排安排 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席台就座和前排安排。规定职务就座主席台，其他有关人士须经主席团同意，全体会议执行主席就座前排 -/
inductive PlatformRole where
  | presidiumMember | mayor | deputyMayor | courtPresident | chiefProcurator
  | plenaryExecutiveChair | otherRelevantPerson
inductive PlatformSeat where
  | platform | frontRow
  deriving DecidableEq
def platformSeat (approved : Bool) : PlatformRole → Option PlatformSeat
  | .presidiumMember | .mayor | .deputyMayor | .courtPresident | .chiefProcurator =>
      some .platform
  | .plenaryExecutiveChair => some .frontRow
  | .otherRelevantPerson => if approved then some .platform else none
theorem platformSeatingRules (approved : Bool) :
    platformSeat approved .plenaryExecutiveChair = some .frontRow ∧
    (platformSeat approved .otherRelevantPerson = some .platform ↔ approved = true) := by
  cases approved <;> decide
example : platformSeat false .courtPresident = some .platform := by decide
example : platformSeat false .otherRelevantPerson = none := by decide
```

</details>

> 第六十二条　代表团或市人大代表联名提出质询案的范围主要是：有关实施宪法、法律、行政法规和地方性法规方面的问题；有关贯彻国家方针、政策方面的问题；有关失职、渎职及决策方面的问题；有关执行上级和本级人民代表大会及其常务委员会的决议、决定方面的问题；其他需要质询的事项。

[第 62 条 · 质询主体与事项范围 · 查看 Lean 形式化](朔州市人民代表大会议事规则.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询主体与事项范围。代表团或联名代表可以提出列举事项和其他需要质询的事项 -/
inductive InquirySubmitter where
  | delegation | jointMembers | singleMember
inductive InquiryTopic where
  | legalImplementation | nationalPolicies | derelictionOrDecisionMaking
  | congressResolutions | other (requiresInquiry : Bool)
def withinInquiryScope (who : InquirySubmitter) (topic : InquiryTopic) : Bool :=
  match who, topic with
  | .singleMember, _ => false
  | _, .other needed => needed
  | _, _ => true
theorem jointInquiryOtherIssue (needed : Bool) :
    withinInquiryScope .jointMembers (.other needed) = true ↔ needed = true := by
  cases needed <;> decide
example : withinInquiryScope .delegation .congressResolutions = true := by decide
example : withinInquiryScope .singleMember .nationalPolicies = false := by decide
```

</details>

### [朔州市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa)

索引公布日 2023-08-01，施行日 2023-10-01。

> 第十七条　物业管理区域内，房屋出售并已交付使用的面积超过建筑物总面积百分之五十时，建设单位应当按照物业所在地的县（市、区）物业管理主管部门、街道办事处、乡（镇）人民政府的要求，及时报送筹备首次业主大会会议所需的文件资料：
> （一）物业管理区域证明；
> （二）房屋及建筑物面积清册；
> （三）业主名册；
> （四）建筑规划总平面图；
> （五）交付使用共用设施设备的证明；
> （六）物业服务用房配置证明；
> （七）其他有关的文件资料。

[第 17 条 · 首次业主大会筹备文件报送 · 查看 Lean 形式化](朔州市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首次业主大会筹备文件报送。出售并已交付使用的面积严格超过建筑物总面积百分之五十时，建设单位按主管部门和基层政府要求及时报送筹备文件。 -/
def submissionRequired (soldAndDelivered total : Nat) : Prop :=
  total < 2 * soldAndDelivered

theorem exactly_half_does_not_trigger_submission (soldAndDelivered total : Nat)
    (h : 2 * soldAndDelivered = total) : ¬ submissionRequired soldAndDelivered total := by
  simp [submissionRequired, h]

example : submissionRequired 51 100 := by
  unfold submissionRequired
  decide
example : ¬ submissionRequired 50 100 := by
  unfold submissionRequired
  decide
```

</details>

> 第四十二条　业主可以决定自行管理物业，也可以委托物业服务人管理。
> 一个物业管理区域由一个物业服务人实施物业管理，但是业主自行管理的除外。
> 暂不具备专业化物业管理的城镇老、旧小区，物业所在地的街道办事处、乡（镇）人民政府可以通过社区居委会托管、社会组织代管、业主委员会或者物业管理委员会自管等方式进行管理。

[第 42 条 · 同一物业管理区域的物业服务人数 · 查看 Lean 形式化](朔州市住宅小区物业管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一物业管理区域的物业服务人数。业主不自行管理时，一个物业管理区域由一个物业服务人实施管理。 -/
def meetsSingleProviderRule (selfManaged : Bool) (providers : Nat) : Bool :=
  selfManaged || (providers == 1)

theorem two_providers_fail_in_delegated_management :
    meetsSingleProviderRule false 2 = false := by decide

example : meetsSingleProviderRule false 1 = true := by decide
example : meetsSingleProviderRule true 0 = true := by decide
```

</details>

### [朔州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001)

索引公布日 2021-04-09，施行日 2021-05-01。

> 第八条　本市实行犬只免疫、登记、年审制度，犬只的免疫费用由养犬人自行负担。

[第 8 条 · 养犬管理制度与费用 · 查看 Lean 形式化](朔州市养犬管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬管理制度与费用。实行免疫、登记和年审制度，养犬人自负免疫费用 -/
inductive DogManagementItem where
  | immunization | registration | annualReview | salePermit
def municipalDogManagementApplies : DogManagementItem → Bool
  | .immunization | .registration | .annualReview => true
  | .salePermit => false
def ownerImmunizationCost (amount : Nat) (isOwner : Bool) : Nat :=
  if isOwner then amount else 0
theorem dogManagementAndCost (amount : Nat) :
    municipalDogManagementApplies .immunization = true ∧
    municipalDogManagementApplies .registration = true ∧
    municipalDogManagementApplies .annualReview = true ∧
    ownerImmunizationCost amount true = amount := by
  simp [municipalDogManagementApplies, ownerImmunizationCost]
example : ownerImmunizationCost 80 true = 80 := by decide
example : ownerImmunizationCost 80 false = 0 := by decide
```

</details>

> 第九条　养犬人应当在犬只出生满三个月或者免疫间隔期满时，将犬只送至依法设立的动物诊疗机构接受狂犬病等免疫接种，取得犬只免疫证明。
> 免疫有效期满前三十日内，养犬人应当送犬只再次进行免疫。

[第 9 条 · 机构资格与证明 · 查看 Lean 形式化](朔州市养犬管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构资格与证明。养犬人应前往依法设立的动物诊疗机构并取得免疫证明 -/
def meetsCertificateRequirements (lawfullyEstablished hasCertificate : Bool) : Bool :=
  lawfullyEstablished && hasCertificate
theorem dogCertificateRequirements (lawfullyEstablished hasCertificate : Bool) :
    meetsCertificateRequirements lawfullyEstablished hasCertificate = true ↔
      lawfullyEstablished = true ∧ hasCertificate = true := by
  simp [meetsCertificateRequirements]
example : meetsCertificateRequirements true true = true := by decide
example : meetsCertificateRequirements false true = false := by decide
```

</details>

> 第二十一条　在重点管理区域内养犬，每户限养一只，导盲犬和肢体重残人扶助犬除外。
> 重点管理区域内犬只生育幼犬的，养犬人应当在幼犬出生后三个月内，将超过限养数量的犬只转让他人饲养或者送交犬只救助站。

[第 21 条 · 重点管理区域每户限养规则 · 查看 Lean 形式化](朔州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区域每户限养规则。每户限养一只，导盲犬及肢体重残人扶助犬不计入限制 -/
inductive DogKind where
  | guide | severePhysicalDisabilityAssistance | counted

def countedDogs (dogs : List DogKind) : Nat :=
  match dogs with
  | [] => 0
  | .guide :: rest | .severePhysicalDisabilityAssistance :: rest => countedDogs rest
  | .counted :: rest => countedDogs rest + 1

def meetsHouseholdLimit (dogs : List DogKind) : Bool :=
  decide (countedDogs dogs ≤ 1)

theorem secondCountedDogExceedsLimit (dogs : List DogKind) (h : countedDogs dogs = 1) :
    meetsHouseholdLimit (.counted :: dogs) = false := by
  simp [meetsHouseholdLimit, countedDogs, h]

example : meetsHouseholdLimit [.guide, .counted, .severePhysicalDisabilityAssistance] = true := by decide
example : meetsHouseholdLimit [.guide, .counted, .counted] = false := by decide
```

</details>

> 第二十二条　携带犬只出户应当遵守下列规定：
> （一）由完全民事行为能力人携带;
> （二）为犬只束牵引带，牵引带长度不得超过1.2米;
> （三）主动避让行人，尤其是老年人、残疾人、孕妇和儿童;
> （四）即时清除犬只排泄的粪便;
> （五）制止犬只吠叫和攻击行为;
> （六）携带犬只乘坐电梯的，应当避开乘坐电梯的高峰期;
> （七）法律法规规定的其他情形。

[第 22 条 · 犬只出户的携带人及牵引带条件 · 查看 Lean 形式化](朔州市养犬管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只出户的携带人及牵引带条件。须由完全民事行为能力人携带并为犬只束牵引带，长度至多1.2米 -/
def meetsCarrierAndLeashConditions (carrierHasFullCapacity leashAttached : Bool)
    (leashLengthCm : Rat) : Bool :=
  carrierHasFullCapacity && leashAttached && decide (leashLengthCm ≤ 120)

theorem overlongLeashFails (leashLengthCm : Rat) (h : 120 < leashLengthCm) :
    meetsCarrierAndLeashConditions true true leashLengthCm = false := by
  simp [meetsCarrierAndLeashConditions, Rat.not_le.mpr h]

example : meetsCarrierAndLeashConditions true true 120 = true := by decide
example : meetsCarrierAndLeashConditions true true 121 = false := by decide
```

</details>

> 第三十四条　犬只救助站统一饲养救助犬只，按照“一犬一档”的原则，对犬只拍照并且登记犬只的毛色、种类、有无疾病等信息。

[第 34 条 · 救助犬只档案 · 查看 Lean 形式化](朔州市养犬管理条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救助犬只档案。救助站统一饲养并对每只犬逐一建档，归档照片及列举的信息 -/
def completeRescueFile (individual photo coat breed illnessRecorded : Bool) : Bool :=
  individual && photo && coat && breed && illnessRecorded
theorem individualDogFile (individual photo coat breed illnessRecorded : Bool)
    (complete : completeRescueFile individual photo coat breed illnessRecorded = true) :
    individual = true ∧ photo = true ∧ coat = true ∧ breed = true ∧ illnessRecorded = true := by
  simpa [completeRescueFile, Bool.and_eq_true, and_assoc] using complete
example : completeRescueFile true true true true true = true := by decide
example : completeRescueFile true false true true true = false := by decide
```

</details>

> 第三十五条　犬只救助站应当对救助的犬只集中隔离15天，并且进行隔离检疫。犬只健康的，根据体型大小、公母等分类饲养、消毒、免疫、接种；犬只患病的，送到隔离区单独饲养，并且由专业兽医指导进行隔离治疗。

[第 35 条 · 救助站饲养分类职责 · 查看 Lean 形式化](朔州市养犬管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救助站饲养分类职责。在饲养安排上，健康犬只按体型大小、公母等分类 -/
inductive HousingCriterion where
  | bodySize | sex
  deriving DecidableEq
def listedHousingCriteria (healthy : Bool) : List HousingCriterion :=
  if healthy then [.bodySize, .sex] else []
theorem healthyDogHousingClasses :
    HousingCriterion.bodySize ∈ listedHousingCriteria true ∧
    HousingCriterion.sex ∈ listedHousingCriteria true := by decide
example : HousingCriterion.sex ∈ listedHousingCriteria true := by decide
example : HousingCriterion.sex ∉ listedHousingCriteria false := by decide
```

</details>

> 第三十七条　犬只救助站的专业兽医人员负责日常防疫管理工作，发现犬只有异常死亡的，应当立即报告当地农业农村部门，依法防止犬只传染病和人畜共患病的发生。

[第 37 条 · 异常死亡的报告责任 · 查看 Lean 形式化](朔州市养犬管理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 异常死亡的报告责任。救助站专业兽医人员发现犬只异常死亡时，应立即向当地农业农村部门报告 -/
def immediateAgricultureReport (stationVeterinarian abnormalDeath : Bool) : Bool :=
  stationVeterinarian && abnormalDeath
theorem abnormalDeathReporting (stationVeterinarian abnormalDeath : Bool) :
    immediateAgricultureReport stationVeterinarian abnormalDeath = true ↔
      stationVeterinarian = true ∧ abnormalDeath = true := by
  simp [immediateAgricultureReport]
example : immediateAgricultureReport true true = true := by decide
example : immediateAgricultureReport true false = false := by decide
```

</details>

> 第三十八条　救助犬只在饲养过程中因患病等原因出现死亡的，由救助站出具犬只死亡证明，并且负责将犬只尸体送至无害化处理场所进行处理。

[第 38 条 · 救助站证明与移送责任 · 查看 Lean 形式化](朔州市养犬管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救助站证明与移送责任。对饲养期间死亡的救助犬只，救助站出具死亡证明并负责送至无害化处理场所 -/
def rescueDeathDuties (rescueDog diesDuringCare : Bool) : List String :=
  if rescueDog && diesDuringCare then ["issue death certificate", "transfer to designated treatment site"]
  else []
theorem rescueDeathResponsibilities :
    "issue death certificate" ∈ rescueDeathDuties true true ∧
    "transfer to designated treatment site" ∈ rescueDeathDuties true true := by decide
example : "issue death certificate" ∈ rescueDeathDuties true true := by decide
example : "transfer to designated treatment site" ∉ rescueDeathDuties true false := by decide
```

</details>

> 第五十二条　违反本条例规定，进入市场交易的犬只未取得动物检疫合格证明的，由农业农村部门依据有关法律、法规的规定予以处罚。

[第 52 条 · 市场交易的证照执法 · 查看 Lean 形式化](朔州市养犬管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场交易的证照执法。犬只进入市场交易而无动物检疫合格证明时，由农业农村部门依有关规定处罚 -/
def article52AgricultureEnforcement (marketTrade hasCertificate : Bool) : Bool :=
  marketTrade && !hasCertificate
theorem uncertifiedDogSaleEnforcement (marketTrade hasCertificate : Bool) :
    article52AgricultureEnforcement marketTrade hasCertificate = true ↔
      marketTrade = true ∧ hasCertificate = false := by
  cases marketTrade <;> cases hasCertificate <;> decide
example : article52AgricultureEnforcement true false = true := by decide
example : article52AgricultureEnforcement true true = false := by decide
```

</details>

### [朔州市农村自建房管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e)

索引公布日 2022-02-08，施行日 2022-05-01。

> 第十五条　村民在原有合法来源的宅基地上，申请对房屋进行改建、扩建和翻建的，实行申报承诺制，并应当向农村集体经济组织提供下列申请材料:
> （一）农村宅基地建房规划许可申请表；
> （二）宅基地证明文件；
> （三）申请人身份证和家庭户口簿复印件；
> （四）农村自建房符合规划管理要求的承诺书；
> （五）选用符合本条例规定的设计图纸。

[第 15 条 · 在原有合法来源宅基地上改建、扩建和翻建所需的申报材料 · 查看 Lean 形式化](朔州市农村自建房管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在原有合法来源宅基地上改建、扩建和翻建所需的申报材料。在已经适用申报承诺制的情形下，核验五类材料，并分别核验身份证和家庭户口簿复印件。 -/
def declarationMaterialsComplete
    (form homesteadProof identityCopy householdRegisterCopy planningCommitment compliantDesign : Bool) : Bool :=
  form && homesteadProof && identityCopy && householdRegisterCopy && planningCommitment && compliantDesign

theorem householdRegisterCopyRequired
    (form homesteadProof identityCopy planningCommitment compliantDesign : Bool) :
    declarationMaterialsComplete form homesteadProof identityCopy false planningCommitment compliantDesign = false := by
  simp [declarationMaterialsComplete]

example : declarationMaterialsComplete true true true true true true = true := by decide
example : declarationMaterialsComplete true true true false true true = false := by decide
```

</details>

> 第十八条　建房人应当从下列图纸中选用设计图：
> （一）政府相关部门免费提供的通用图册内的设计图；
> （二）由符合要求的从业人员修改后的通用设计图或者绘制的设计图；
> （三）由有资质的单位编制的设计图。

[第 18 条 · 农村自建房设计图的选用来源 · 查看 Lean 形式化](朔州市农村自建房管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村自建房设计图的选用来源。以政府相关部门免费提供的通用图册、由符合要求的从业人员修改通用图或绘制设计图、或者由有资质单位编制为可选来源。 -/
def designSourceAccepted
    (freeGovernmentCatalogue modifiedByQualifiedPractitioner drawnByQualifiedPractitioner
      preparedByQualifiedOrganization : Bool) : Bool :=
  freeGovernmentCatalogue || modifiedByQualifiedPractitioner || drawnByQualifiedPractitioner ||
    preparedByQualifiedOrganization

theorem qualifiedOrganizationDesignAccepted
    (freeGovernmentCatalogue modifiedByQualifiedPractitioner drawnByQualifiedPractitioner : Bool) :
    designSourceAccepted freeGovernmentCatalogue modifiedByQualifiedPractitioner
      drawnByQualifiedPractitioner true = true := by
  simp [designSourceAccepted]

example : designSourceAccepted false true false false = true := by decide
example : designSourceAccepted false false false false = false := by decide
```

</details>

> 第二十一条　农村自建房施工方应当按照设计图纸、技术标准和操作规程施工，保证施工安全和工程质量。

[第 21 条 · 农村自建房施工方的合规职责 · 查看 Lean 形式化](朔州市农村自建房管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村自建房施工方的合规职责。施工方按设计图纸、适用标准和规程施工并保证安全及质量 -/
def ruralSelfBuildContractorDuty (ruralSelfBuildContractor followsDrawings followsStandardsAndProcedures ensuresSafetyAndQuality : Bool) : Bool :=
  ruralSelfBuildContractor && followsDrawings && followsStandardsAndProcedures && ensuresSafetyAndQuality

theorem ruralSelfBuildContractorDutyBoundary :
    ruralSelfBuildContractorDuty true true true true = true ∧ ruralSelfBuildContractorDuty true true true false = false := by decide

example : ruralSelfBuildContractorDuty true true true true = true := by decide
example : ruralSelfBuildContractorDuty true true true false = false := by decide
```

</details>

### [朔州市固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594)

索引公布日 2021-10-11，施行日 2021-12-20。

> 第十四条　市、县（市、区）生态环境主管部门应当通过书面核查和实地检查等方式，加强对危险废物经营单位的监督检查，并定期向社会公布本行政区域内危险废物经营单位基本信息。
> 前款所述的基本信息应当包含企业名称、发证机关、许可证编号、法定代表人、设施地址、核准经营方式、核准经营废物类别、核准经营规模、许可证有效期等。

[第 14 条 · 危险废物经营单位公开基本信息 · 查看 Lean 形式化](朔州市固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险废物经营单位公开基本信息。检查公开信息是否包含条款明列的九个字段 -/
structure OperatorDisclosure where
  companyName : Bool
  issuer : Bool
  licenseNumber : Bool
  legalRepresentative : Bool
  facilityAddress : Bool
  approvedMethod : Bool
  approvedWasteCategories : Bool
  approvedScale : Bool
  licenseValidity : Bool

def listedFieldsPresent (disclosure : OperatorDisclosure) : Bool :=
  disclosure.companyName && disclosure.issuer && disclosure.licenseNumber &&
  disclosure.legalRepresentative && disclosure.facilityAddress &&
  disclosure.approvedMethod && disclosure.approvedWasteCategories &&
  disclosure.approvedScale && disclosure.licenseValidity

theorem missingValidityFailsDisclosure (disclosure : OperatorDisclosure)
    (missing : disclosure.licenseValidity = false) :
    listedFieldsPresent disclosure = false := by
  simp [listedFieldsPresent, missing]

example : listedFieldsPresent ⟨true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : listedFieldsPresent ⟨true, true, false, true, true, true, true, true, true⟩ = false := by decide
```

</details>

> 第二十四条　机动车保养维修单位，应当制定危险废物管理制度和操作规程，配备建设废矿物油、废铅蓄电池等危险废物贮存场所和设施，进行分类贮存，并采取防渗漏、防雨、防晒等污染防治措施。

[第 24 条 · 机动车维修单位危险废物管理 · 查看 Lean 形式化](朔州市固体废物污染环境防治条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车维修单位危险废物管理。核对制度、操作规程、贮存设施、分类贮存和明列的污染防治措施 -/
def listedMaintenanceMeasures (managementSystem procedures facilities sortedStorage
    leakProtection rainProtection sunProtection : Bool) : Bool :=
  managementSystem && procedures && facilities && sortedStorage &&
  leakProtection && rainProtection && sunProtection

theorem missingSortedStorageFails (managementSystem procedures facilities
    leakProtection rainProtection sunProtection : Bool) :
    listedMaintenanceMeasures managementSystem procedures facilities false
      leakProtection rainProtection sunProtection = false := by
  simp [listedMaintenanceMeasures]

example : listedMaintenanceMeasures true true true true true true true = true := by decide
example : listedMaintenanceMeasures true true true true true false true = false := by decide
```

</details>

### [朔州市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810)

索引公布日 2024-10-08，施行日 2024-10-08。

> 第十四条　下列立法建议项目常务委员会可以列入立法项目库：
> （一）未列入年度立法计划，且有立法必要、但立法条件暂不成熟的项目；
> （二）年度立法计划未完成但仍需要修改完成的项目；
> （三）向社会集中征集的立法建议，经论证有立法必要性和可行性的项目。

[第 14 条 · 立法建议项目入库 · 查看 Lean 形式化](朔州市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法建议项目入库。符合三类项目之一的，常委会可以列入立法项目库。 -/
def projectEligible (inPlan necessary ready unfinished stillNeedsRevision
    solicited demonstratedNecessary demonstratedFeasible : Bool) : Bool :=
  (!inPlan && necessary && !ready) ||
    (inPlan && unfinished && stillNeedsRevision) ||
    (solicited && demonstratedNecessary && demonstratedFeasible)

theorem necessaryUnreadyProjectEligible :
    projectEligible false true false false false false false false = true := rfl

example : projectEligible true false true true true false false false = true := rfl
example : projectEligible true false true false false true true false = false := rfl
```

</details>

> 第四十一条　列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前将法规案文本印发常务委员会组成人员。
> 常务委员会会议审议法规案，应当安排必要的时间，保证常务委员会组成人员充分发表意见。

[第 41 条 · 常委会会议议程中的法规案 · 查看 Lean 形式化](朔州市地方立法条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议议程中的法规案。一般情形下须至少提前七日印发文本；特殊情况适用印发期限例外，仍应安排必要的审议时间。 -/
def agendaRequirementsMet (specialCase : Bool) (daysBefore : Nat)
    (sufficientDebateTime : Bool) : Bool :=
  (specialCase || decide (7 ≤ daysBefore)) && sufficientDebateTime

theorem exceptionKeepsDebateRequirement (daysBefore : Nat) :
    agendaRequirementsMet true daysBefore false = false := rfl

example : agendaRequirementsMet false 7 true = true := rfl
example : agendaRequirementsMet false 6 true = false := rfl
example : agendaRequirementsMet true 6 true = true := rfl
```

</details>

### [朔州市城市垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9)

索引公布日 2024-12-03，施行日 2025-05-01。

> 第十条　生活垃圾分为可回收物、厨余垃圾、有害垃圾、其他垃圾，具体按照下列要求分类：
> （一）可回收物，是指适宜回收利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等；
> （二）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾；
> （三）有害垃圾，是指对人体健康或者自然环境具有直接或者潜在危害且应当进行专门处理的生活垃圾，包括废电池、废荧光灯管、废温度计、废血压计、废药品及其包装物、废油漆和溶剂及其包装物、废杀虫剂和消毒剂及其包装物、废矿物油及其包装物、废胶片及废相纸等；
> （四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾以外的其他生活垃圾。

[第 10 条 · 生活垃圾中其他垃圾的认定 · 查看 Lean 形式化](朔州市城市垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾中其他垃圾的认定。其他垃圾排除可回收物、厨余垃圾和有害垃圾。 -/
def isOtherWaste (recyclable kitchen hazardous : Bool) : Bool :=
  !(recyclable || kitchen || hazardous)

theorem listedCategoryRulesOutOtherWaste {recyclable kitchen hazardous : Bool}
    (listed : recyclable = true ∨ kitchen = true ∨ hazardous = true) :
    isOtherWaste recyclable kitchen hazardous = false := by
  rcases listed with h | h | h <;> simp [isOtherWaste, h]

example : isOtherWaste false false false = true := by decide
example : isOtherWaste true false false = false := by decide
example : isOtherWaste false true true = false := by decide
```

</details>

> 第十九条　生活垃圾和建筑垃圾投放实行管理责任人制度。管理责任人按照下列规定确定：
> （一）国家机关、企业事业单位、社会团体等单位的办公和生产经营场所，本单位或者其委托的物业服务企业为管理责任人；
> （二）道路、公园、广场、机场、客运站以及旅游景区、公共文化服务设施、商场等公共场所，管理单位或者其委托的物业服务企业为管理责任人；
> （三）住宅小区，物业服务企业或者其他管理人为管理责任人。
> 按照前款规定无法确定管理责任人的，由所在地乡镇人民政府、街道办事处管理或者由其确定管理责任人。

[第 19 条 · 投放管理责任人无法确定时的兜底 · 查看 Lean 形式化](朔州市城市垃圾管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投放管理责任人无法确定时的兜底。办公生产经营场所、公共场所及住宅小区有各自的确定途径，按规定无法确定责任人时才进入属地管理或指定途径。 -/
inductive WasteSite where
  | workplace | publicPlace | housing
  deriving DecidableEq

def managerIdentified (site : WasteSite)
    (unit publicManager propertyCompany otherHousingManager : Bool) : Bool :=
  match site with
  | .workplace => unit || propertyCompany
  | .publicPlace => publicManager || propertyCompany
  | .housing => propertyCompany || otherHousingManager

def localFallback (site : WasteSite)
    (unit publicManager propertyCompany otherHousingManager : Bool) : Bool :=
  !(managerIdentified site unit publicManager propertyCompany otherHousingManager)

theorem identifiedManagerPrecludesLocalFallback
    {site : WasteSite} {unit publicManager propertyCompany otherHousingManager : Bool}
    (assigned : managerIdentified site unit publicManager propertyCompany
      otherHousingManager = true) :
    localFallback site unit publicManager propertyCompany otherHousingManager = false := by
  simp [localFallback, assigned]

example : localFallback .housing false false false true = false := by decide
example : localFallback .workplace false true false true = true := by decide
example : localFallback .publicPlace false false true false = false := by decide
```

</details>

### [朔州市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278)

索引公布日 2019-12-04，施行日 2019-12-20。

> 第十三条　禁煤区内，除煤电、集中供热和原料用煤企业外，禁止向禁煤区运输或者在禁煤区内储存、销售和燃用煤炭及其制品。
> 地方各级人民政府应当采取措施，加强民用散煤的管理，禁止销售不符合民用散煤质量标准的煤炭，鼓励居民燃用优质煤炭和洁净型煤，推广节能环保型炉灶。

[第 13 条 · 禁煤区运输、储存、销售和燃用 · 查看 Lean 形式化](朔州市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁煤区运输、储存、销售和燃用。向禁煤区运输煤炭及其制品，或在禁煤区储存、销售或燃用，适用禁令，煤电、集中供热和原料用煤企业例外 -/
inductive CoalActivity where
  | transportIntoZone | storeInZone | sellInZone | burnInZone | other

def coalZoneProhibition (coalOrProduct coalPower districtHeat feedstock : Bool)
    (activity : CoalActivity) : Bool :=
  coalOrProduct && !(coalPower || districtHeat || feedstock) &&
    (match activity with | .other => false | _ => true)

theorem districtHeatExempt (coalOrProduct coalPower feedstock : Bool)
    (activity : CoalActivity) :
    coalZoneProhibition coalOrProduct coalPower true feedstock activity = false := by
  cases coalPower <;> simp [coalZoneProhibition]

example : coalZoneProhibition true false false false .transportIntoZone = true := by decide
example : coalZoneProhibition true false true false .burnInZone = false := by decide
example : coalZoneProhibition true false false false .other = false := by decide
```

</details>

> 第三十六条　市、县（市、区）人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据应急需要可以采取下列应急措施，相关单位和个人应当配合：
> （一）责令有关企业停产、限产或者错峰生产；
> （二）限制部分机动车行驶；
> （三）禁止燃放烟花爆竹；
> （四）停止工地土石方作业和建筑物拆除施工；
> （五）全面停止露天烧烤；
> （六）停止幼儿园和学校组织的户外活动；
> （七）组织开展人工影响天气作业；
> （八）其他应急措施。

[第 36 条 · 第三十六条第六项列举的户外活动应急措施 · 查看 Lean 形式化](朔州市大气污染防治条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十六条第六项列举的户外活动应急措施。市、县（市、区）人民政府在重污染天气应急响应中，根据应急需要可以停止幼儿园和学校组织的户外活动 -/
def mayStopSchoolOutdoorActivity (heavyPollutionResponse emergencyNeed school kindergarten outdoor : Bool) : Bool :=
  heavyPollutionResponse && emergencyNeed && (school || kindergarten) && outdoor

theorem indoorActivitiesOutsideListedMeasure (response need school kindergarten : Bool) :
    mayStopSchoolOutdoorActivity response need school kindergarten false = false := by
  simp [mayStopSchoolOutdoorActivity]

example : mayStopSchoolOutdoorActivity true true false true true = true := by decide
example : mayStopSchoolOutdoorActivity true false true false true = false := by decide
example : mayStopSchoolOutdoorActivity true true false false true = false := by decide
```

</details>

### [朔州市应县佛宫寺释迦塔保护条例](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c)

索引公布日 2019-03-29，施行日 2019-05-01。

> 第十三条　佛宫寺释迦塔的建设控制地带范围为：东至瑞东北路，西至大同路，南至新建东西街，北至荣乌高速公路，文物保护范围以外的区域。
> 建设控制地带分为：Ⅰ类建设控制区、Ⅱ类建设控制区和Ⅲ类建设控制区。
> Ⅰ类建设控制区范围：瑞东北路向北延长线以西，北环路以北，大同路向北延长线以东，荣乌高速公路以南区域。
> Ⅱ类建设控制区范围：瑞东北路以西，东西街以北，迎宾北路以东，北环路以南区域；南街以西，西街以南，迎宾路以东，二道巷以北区域，以及此区域南侧辽代街东西边界以内区域。
> Ⅲ类建设控制区范围：建设控制地带以内，文物保护范围和Ⅰ、Ⅱ类建设控制区以外区域。
> 建设控制地带的管理，按照山西省人民政府批准并公布实施的《佛宫寺释迦塔保护规划》执行。

[第 13 条 · 第三类建设控制区的范围判定 · 查看 Lean 形式化](朔州市应县佛宫寺释迦塔保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三类建设控制区的范围判定。在建设控制地带以内，并排除文物保护范围和第一、二类建设控制区 -/
def inThirdClass (insideControlBelt insideProtectedArea insideFirstClass insideSecondClass : Bool) : Bool :=
  insideControlBelt && !insideProtectedArea && !insideFirstClass && !insideSecondClass

theorem secondClassExcludedFromThird (belt protectedArea firstClass : Bool) :
    inThirdClass belt protectedArea firstClass true = false := by
  simp [inThirdClass]

example : inThirdClass true false false false = true := by decide
example : inThirdClass true true false false = false := by decide
example : inThirdClass false false false false = false := by decide
```

</details>

> 第二十四条　违反本条例第十四条规定的，分别由应县人民政府公安、生态环境、文物等行政部门依照有关法律、行政法规的规定处罚。

[第 24 条 · 第十四条违规的处罚依据和执法主体 · 查看 Lean 形式化](朔州市应县佛宫寺释迦塔保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条违规的处罚依据和执法主体。须由应县相应行政部门依有关法律或行政法规处罚 -/
def sanctionConditions (article14Violation countyDepartmentHasJurisdiction legalBasis regulatoryBasis : Bool) : Bool :=
  article14Violation && countyDepartmentHasJurisdiction && (legalBasis || regulatoryBasis)

theorem correspondingDepartmentRequired (legalBasis regulatoryBasis : Bool) :
    sanctionConditions true false legalBasis regulatoryBasis = false := by
  simp [sanctionConditions]

example : sanctionConditions true true false true = true := by decide
example : sanctionConditions true true false false = false := by decide
```

</details>

### [朔州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115)

索引公布日 2026-04-20，施行日 2026-05-01。

> 第三条　扬尘污染防治应当坚持预防为主、防治结合，源头控制、综合治理，公众参与、损害担责的原则。

[第 3 条 · 扬尘污染防治原则 · 查看 Lean 形式化](朔州市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染防治原则。防治工作兼顾预防优先、防治结合、源头控制、综合治理、公众参与和损害担责。 -/
def DustPrinciples (preventionFirst preventionAndControl sourceControl integratedManagement
    publicParticipation responsibilityForHarm : Bool) : Prop :=
  preventionFirst = true ∧ preventionAndControl = true ∧ sourceControl = true ∧
    integratedManagement = true ∧ publicParticipation = true ∧ responsibilityForHarm = true

theorem dust_principles_require_public_participation
    {preventionFirst preventionAndControl sourceControl integratedManagement publicParticipation responsibilityForHarm : Bool}
    (h : DustPrinciples preventionFirst preventionAndControl sourceControl integratedManagement
      publicParticipation responsibilityForHarm) : publicParticipation = true :=
  h.2.2.2.2.1

example : DustPrinciples true true true true true true := by
  unfold DustPrinciples
  decide
example : ¬ DustPrinciples true true true true false true := by
  unfold DustPrinciples
  decide
```

</details>

> 第十八条　房屋建筑施工，除遵守本条例第十七条的规定外，还应当采取下列扬尘污染防治措施：
> （一）拆除脚手架清理残留灰渣时采取洒水、喷淋等防尘措施；
> （二）清理建筑上层、脚手架和高处平台等位置易产生扬尘的物料或者废弃物的，应当采取洒水、喷淋等防尘措施；清运物料或者废弃物应采取密闭方式，禁止高空抛撒。

[第 18 条 · 房屋建筑施工扬尘防治 · 查看 Lean 形式化](朔州市扬尘污染防治条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋建筑施工扬尘防治。房屋建筑施工须遵守第十七条，对两类清理活动采取防尘措施，并对清运采取密闭措施且不得高空抛撒。 -/
def BuildingDustCompliant (article17 scaffoldAshCleanup scaffoldDustControl elevatedCleanup
    elevatedDustControl removal enclosed highAltitudeThrowing : Bool) : Prop :=
  article17 = true ∧ (scaffoldAshCleanup = true → scaffoldDustControl = true) ∧
    (elevatedCleanup = true → elevatedDustControl = true) ∧
    (removal = true → enclosed = true) ∧ highAltitudeThrowing = false

theorem building_removal_requires_enclosure
    {article17 scaffoldAshCleanup scaffoldDustControl elevatedCleanup elevatedDustControl removal enclosed highAltitudeThrowing : Bool}
    (h : BuildingDustCompliant article17 scaffoldAshCleanup scaffoldDustControl elevatedCleanup
      elevatedDustControl removal enclosed highAltitudeThrowing) (hr : removal = true) :
    enclosed = true := h.2.2.2.1 hr

example : BuildingDustCompliant true true true true true true true false := by
  unfold BuildingDustCompliant
  decide
example : ¬ BuildingDustCompliant true false false true true true false false := by
  unfold BuildingDustCompliant
  decide
```

</details>

> 第二十五条　本条例自2026年5月1日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [朔州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50)

索引公布日 2021-04-09，施行日 2021-05-01。

> 第二十二条　广播、电视、报刊、网站、微信公众号、微博、手机客户端等官方媒体应当依法批评、谴责不文明行为。

[第 22 条 · 官方媒体的不文明行为报道 · 查看 Lean 形式化](朔州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 官方媒体的不文明行为报道。官方媒体就不文明行为负有依法批评、谴责的义务。 -/
def mediaDutyMet (official uncivil lawful criticizes condemns : Bool) : Bool :=
  !(official && uncivil) || (lawful && criticizes && condemns)

theorem criticismAloneInsufficient :
    mediaDutyMet true true true true false = false := rfl

example : mediaDutyMet true true true true true = true := rfl
example : mediaDutyMet true true false true true = false := rfl
```

</details>

> 第二十八条　行政执法部门在纠正违法行为或者实施行政处罚时，应当坚持教育与处罚相结合，教育公民、法人和其他组织自觉遵守文明行为规范。

[第 28 条 · 行政执法部门纠正违法行为或实施行政处罚 · 查看 Lean 形式化](朔州市文明行为促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法部门纠正违法行为或实施行政处罚。纠正违法行为与实施行政处罚中的任一情形均触发教育要求。 -/
def enforcementEducationMet
    (enforcementDepartment correctsViolation imposesPenalty educatesOnNorms : Bool) : Bool :=
  !(enforcementDepartment && (correctsViolation || imposesPenalty)) || educatesOnNorms

theorem correctionWithoutEducationFails :
    enforcementEducationMet true true false false = false := rfl

example : enforcementEducationMet true false true true = true := rfl
example : enforcementEducationMet true false true false = false := rfl
```

</details>

### [朔州市桑干河流域生态修复与保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5)

索引公布日 2023-04-07，施行日 2023-05-01。

> 第八条　市、县（市、区）生态环境主管部门应当将企业、事业单位和其他生产经营者的生态环境违法信息记入社会诚信档案，纳入信用信息共享平台，并及时向社会公布违法者名单。

[第 8 条 · 生态环境违法信用信息处理 · 查看 Lean 形式化](朔州市桑干河流域生态修复与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境违法信用信息处理。针对条文列明的生产经营主体，主管部门须记入社会诚信档案、纳入共享平台，并及时公布违法者名单。 -/
def fulfillsCreditInformationDuty (coveredViolation archived shared timelyPublication : Bool)
    : Bool :=
  !coveredViolation || (archived && shared && timelyPublication)

theorem omittingPublicationFails :
    fulfillsCreditInformationDuty true true true false = false := by decide

example : fulfillsCreditInformationDuty true true true true = true := by decide
example : fulfillsCreditInformationDuty true true false true = false := by decide
```

</details>

> 第二十条　桑干河流域县（市、区）人民政府参照本条例规定，建立跨区域信息共享机制、突发环境事件和重大自然灾害联动预警和应急机制等协作机制。

[第 20 条 · 县级跨区域协作职责 · 查看 Lean 形式化](朔州市桑干河流域生态修复与保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级跨区域协作职责。桑干河流域县市区政府建立跨区域信息共享及突发环境事件与重大自然灾害联动预警应急机制 -/
def basinCrossAreaCooperation (basinCountyGovernment informationSharing jointWarning jointEmergencyResponse : Bool) : Bool :=
  basinCountyGovernment && informationSharing && jointWarning && jointEmergencyResponse

theorem basinCrossAreaCooperationBoundary :
    basinCrossAreaCooperation true true true true = true ∧ basinCrossAreaCooperation true true true false = false := by decide

example : basinCrossAreaCooperation true true true true = true := by decide
example : basinCrossAreaCooperation true true true false = false := by decide
```

</details>

> 第四十一条　市、县（市、区）人民政府农业农村主管部门应当推广节水灌溉、测土配方施肥等技术以及低毒低残留农药，倡导使用生物农药，组织开展病虫害绿色防控，实施农药、化肥减量增效工作。
> 市、县（市、区）人民政府生态环境主管部门应当会同水行政、农业农村主管部门加强对农田灌溉退水管理，禁止农田灌溉直接退水入河。

[第 41 条 · 农田灌溉直接退水入河 · 查看 Lean 形式化](朔州市桑干河流域生态修复与保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农田灌溉直接退水入河。农田灌溉退水直接进入河道时，触发本款所列禁止。 -/
def prohibitsIrrigationReturn (irrigationReturn directlyDischarged entersRiver : Bool) :
    Bool :=
  irrigationReturn && directlyDischarged && entersRiver

theorem indirectReturnOutsideProhibition (entersRiver : Bool) :
    prohibitsIrrigationReturn true false entersRiver = false := by
  cases entersRiver <;> decide

example : prohibitsIrrigationReturn true true true = true := by decide
example : prohibitsIrrigationReturn true true false = false := by decide
```

</details>

### [朔州市森林资源管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e)

索引公布日 2024-04-02，施行日 2024-06-01。

> 第二十三条　在符合公益林生态区位保护要求和不影响公益林生态功能的前提下，经科学论证，可以适度开展林下种植、养殖、采集加工以及森林旅游等非木质资源开发利用，法律法规规定禁止开发的区域除外。
> 县（市、区）人民政府应当根据本行政区域公益林林地资源状况和农民种养传统，制定林下经济发展负面清单，合理确定林下经济发展的产业类别、规模以及利用强度。

[第 23 条 · 公益林非木质资源适度开发利用 · 查看 Lean 形式化](朔州市森林资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益林非木质资源适度开发利用。建模生态区位保护要求、生态功能不受影响、科学论证、适度开发和禁止开发区域例外。 -/
def moderateDevelopmentAllowed (locationProtected functionUnaffected scientificallyReviewed moderate prohibitedArea : Bool) : Bool :=
  locationProtected && functionUnaffected && scientificallyReviewed && moderate && !prohibitedArea

theorem prohibitedAreaExcludesDevelopment (locationProtected functionUnaffected scientificallyReviewed moderate : Bool) :
    moderateDevelopmentAllowed locationProtected functionUnaffected scientificallyReviewed moderate true = false := by
  simp [moderateDevelopmentAllowed]

example : moderateDevelopmentAllowed true true true true false = true := by decide
example : moderateDevelopmentAllowed true true false true false = false := by decide
example : moderateDevelopmentAllowed true true true true true = false := by decide
```

</details>

> 第二十八条　禁止对公益林进行抚育、更新和改造以外的采伐，因科研或者实验、防治林业有害生物、建设护林防火设施、营造生物防火隔离带、遭受自然灾害等需要的除外。

[第 28 条 · 公益林采伐的禁止和例外 · 查看 Lean 形式化](朔州市森林资源管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益林采伐的禁止和例外。抚育更新改造以外的公益林采伐禁止，法定特殊需求除外 -/
def publicBenefitForestLoggingBan (publicBenefitForest logging tendingRenewalOrTransformation statutoryException : Bool) : Bool :=
  publicBenefitForest && logging && !tendingRenewalOrTransformation && !statutoryException

theorem publicBenefitForestLoggingBanBoundary :
    publicBenefitForestLoggingBan true true false false = true ∧ publicBenefitForestLoggingBan true true true false = false := by decide

example : publicBenefitForestLoggingBan true true false false = true := by decide
example : publicBenefitForestLoggingBan true true true false = false := by decide
```

</details>

> 第二十九条　禁止采伐自然保护区的林木，因防治林业有害生物、森林防火、维护主要保护对象生存环境、遭受自然灾害等特殊情况必须采伐的除外。

[第 29 条 · 自然保护区林木采伐的禁止和例外 · 查看 Lean 形式化](朔州市森林资源管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然保护区林木采伐的禁止和例外。保护区林木禁止采伐，法定特殊情况必须采伐的除外 -/
def natureReserveLoggingBan (treeInNatureReserve logging statutoryEmergency necessaryHarvest : Bool) : Bool :=
  treeInNatureReserve && logging && !(statutoryEmergency && necessaryHarvest)

theorem natureReserveLoggingBanBoundary :
    natureReserveLoggingBan true true true false = true ∧ natureReserveLoggingBan true true true true = false := by decide

example : natureReserveLoggingBan true true true false = true := by decide
example : natureReserveLoggingBan true true true true = false := by decide
```

</details>

> 第三十四条　除开展林业有害生物防治、森林防火、生态保护和修复重大工程、科学研究、公共安全隐患整治等特殊需要，以及经依法批准使用林地外，禁止采挖以下区域或者类型的林木：
> （一）古树名木；
> （二）名胜古迹和革命纪念地的林木；
> （三）国家和省设立的林木种质资源保存库和良种基地内的林木；
> （四）坡度35度以上林地上的林木；
> （五）法律、法规和国务院林业主管部门规定禁止采挖的其他林木。

[第 34 条 · 古树名木等采挖限制 · 查看 Lean 形式化](朔州市森林资源管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木等采挖限制。对古树名木等条列对象禁止采挖，法定特殊需要和依法批准使用林地除外 -/
def protectedTreeExcavationBan (coveredTree excavation specialStatutoryNeed approvedForestLandUse : Bool) : Bool :=
  coveredTree && excavation && !specialStatutoryNeed && !approvedForestLandUse

theorem protectedTreeExcavationBanBoundary :
    protectedTreeExcavationBan true true false false = true ∧ protectedTreeExcavationBan true true true false = false := by decide

example : protectedTreeExcavationBan true true false false = true := by decide
example : protectedTreeExcavationBan true true true false = false := by decide
```

</details>

> 第四十二条　违反本条例规定，未完成更新造林任务的，由市、县（市、区）人民政府林业主管部门责令限期完成；逾期未完成的，可以处未完成造林任务所需费用二倍以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。

[第 42 条 · 未完成更新造林任务的罚款 · 查看 Lean 形式化](朔州市森林资源管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未完成更新造林任务的罚款。建模责令限期完成后逾期未完成时可处的罚款上限，金额与费用采用相同单位。 -/
def fineWithinProvision (unfinishedAfterDeadline : Bool) (cost fine : Nat) : Bool :=
  unfinishedAfterDeadline && decide (fine ≤ 2 * cost)

theorem twiceCostIsWithinFineCeiling (cost : Nat) :
    fineWithinProvision true cost (2 * cost) = true := by
  simp [fineWithinProvision]

example : fineWithinProvision true 100 200 = true := by decide
example : fineWithinProvision true 100 201 = false := by decide
example : fineWithinProvision false 100 100 = false := by decide
```

</details>

### [朔州市湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4)

索引公布日 2022-02-08，施行日 2022-05-01。

> 第十四条　湿地公园保护的主要内容：
> （一）水体保护。保护湿地公园及其周边区域的水体与水网形态，改善水质；
> （二）生物多样性保护。保护国家和地方重点保护动物的繁殖地、停歇地、栖息地，保护植物物种及其生长环境；
> （三）土地资源保护。保护现有土地资源，提高土地资源的利用率；
> （四）各级文物保护单位、民俗民间文化、民族文化村以及古文化遗存保护。保护文物古迹、古树名木和反映地域特色的湿地水文化、农耕文化、鸟文化等；
> （五）其他需要保护的内容。

[第 14 条 · 湿地公园主要保护内容 · 查看 Lean 形式化](朔州市湿地公园保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地公园主要保护内容。保护水体、生物多样性、土地资源、所列文化遗产和其他需要保护的内容 -/
inductive WetlandProtectionSubject where
  | waterways | biodiversity | landResources | culturalHeritage
  | other (needsProtection : Bool)
def coveredForWetlandProtection : WetlandProtectionSubject → Bool
  | .other needsProtection => needsProtection
  | _ => true
theorem wetlandProtectionSubjects (needed : Bool) :
    coveredForWetlandProtection .waterways = true ∧
    coveredForWetlandProtection .biodiversity = true ∧
    coveredForWetlandProtection .landResources = true ∧
    coveredForWetlandProtection .culturalHeritage = true ∧
    (coveredForWetlandProtection (.other needed) = true ↔ needed = true) := by
  cases needed <;> decide
example : coveredForWetlandProtection .culturalHeritage = true := by decide
example : coveredForWetlandProtection (.other false) = false := by decide
```

</details>

> 第二十一条　湿地公园应当通过资源利用的方式可以发展独具特色的湿地生态旅游，带动相关产业的发展，形成产业结构合理、附加值高的湿地资源可持续利用产业链。

[第 21 条 · 湿地资源利用与产业发展目标 · 查看 Lean 形式化](朔州市湿地公园保护条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地资源利用与产业发展目标。通过资源利用可发展特色湿地生态旅游并促进相关产业，目标为可持续利用、结构合理和较高附加值 -/
inductive WetlandDevelopmentGoal where
  | developDistinctEcotourism | supportRelatedIndustries
  | sustainableResourceUse | balancedIndustryStructure | highAddedValue
  deriving DecidableEq
def wetlandTourismGoals (throughResourceUse : Bool) : List WetlandDevelopmentGoal :=
  if throughResourceUse then
    [.developDistinctEcotourism, .supportRelatedIndustries, .sustainableResourceUse,
      .balancedIndustryStructure, .highAddedValue]
  else []
theorem wetlandTourismDevelopment :
    WetlandDevelopmentGoal.developDistinctEcotourism ∈ wetlandTourismGoals true ∧
    WetlandDevelopmentGoal.supportRelatedIndustries ∈ wetlandTourismGoals true ∧
    WetlandDevelopmentGoal.sustainableResourceUse ∈ wetlandTourismGoals true ∧
    WetlandDevelopmentGoal.balancedIndustryStructure ∈ wetlandTourismGoals true ∧
    WetlandDevelopmentGoal.highAddedValue ∈ wetlandTourismGoals true := by decide
example : WetlandDevelopmentGoal.highAddedValue ∈ wetlandTourismGoals true := by decide
example : WetlandDevelopmentGoal.highAddedValue ∉ wetlandTourismGoals false := by decide
```

</details>

> 第二十三条　根据自然条件和管理需要，湿地公园应当划定保育区、恢复重建区、合理利用区，并实行分区管理。
> 保育区除开展保护、监测、科学研究等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动。
> 恢复重建区应当开展培育和恢复湿地的相关活动。
> 合理利用区应当开展以生态展示、科普教育为主的宣传教育活动，可以开展不损害湿地生态系统功能的生态体验以及管理服务等活动。

[第 23 条 · 分区活动限制和许可 · 查看 Lean 形式化](朔州市湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分区活动限制和许可。保育区可开展必需的保护管理活动，并禁止无关活动。合理利用区可以开展不损害湿地生态系统功能的生态体验 -/
inductive WetlandParkZone where
  | conservation | restoration | reasonableUse

inductive Article23ActivityTreatment where
  | permitted | prohibited | unspecified

def article23ActivityTreatment (zone : WetlandParkZone)
    (necessaryProtectionManagement relatedToProtectionManagement ecologicalExperience
      harmsEcosystemFunction : Bool) : Article23ActivityTreatment :=
  match zone with
  | .conservation =>
    if necessaryProtectionManagement && relatedToProtectionManagement then .permitted
    else if !relatedToProtectionManagement then .prohibited else .unspecified
  | .restoration => .unspecified
  | .reasonableUse =>
    if ecologicalExperience && !harmsEcosystemFunction then .permitted else .unspecified

theorem unrelatedActivityProhibitedInConservationZone (ecologicalExperience : Bool) :
    article23ActivityTreatment .conservation false false ecologicalExperience false = .prohibited :=
  rfl

example : article23ActivityTreatment .conservation true true false false = .permitted := rfl
example : article23ActivityTreatment .reasonableUse false false true false = .permitted := rfl
example : article23ActivityTreatment .reasonableUse false false true true = .unspecified := rfl
```

</details>

> 第二十七条　湿地公园划定的植被恢复区和栽培区内，应当采取相应的措施加强对湿地植被和生物生存环境的保护。禁止在植被恢复区和栽培区内从事放牧、擅自种植和破坏湿地植被的活动。

[第 27 条 · 特定植被区域中的活动禁止 · 查看 Lean 形式化](朔州市湿地公园保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定植被区域中的活动禁止。植被恢复区和栽培区均禁止放牧、擅自种植及破坏湿地植被 -/
def vegetationActivityProhibited (restorationZone cultivationZone grazing planting
    plantingAuthorized damagesWetlandVegetation : Bool) : Bool :=
  (restorationZone || cultivationZone) &&
    (grazing || (planting && !plantingAuthorized) || damagesWetlandVegetation)

theorem unauthorizedPlantingBannedInCultivationZone :
    vegetationActivityProhibited false true false true false false = true := rfl

example : vegetationActivityProhibited true false true false false false = true := rfl
example : vegetationActivityProhibited true false false true true false = false := rfl
example : vegetationActivityProhibited false false true false false false = false := rfl
```

</details>

### [朔州市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf)

索引公布日 2021-01-22，施行日 2021-05-01。

> 第十八条　电动自行车所有权发生转移，当事人办理转移登记的，应当向公安机关交通管理部门交验车辆，并提交下列材料：
> （一）原车辆所有人和现车辆所有人的身份证明；
> （二）原车辆的号牌、行驶证；
> （三）车辆所有权转移的有关证明、凭证。
> 实行过渡期管理的电动自行车不得转移登记。

[第 18 条 · 转移登记限制与手续 · 查看 Lean 形式化](朔州市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转移登记限制与手续。转移登记须非过渡期管理，并交验车辆、提交双方身份证明、原号牌行驶证及权属转移证明凭证 -/
def transferRequirements (transition inspected identities originalDocuments ownershipEvidence : Bool) : Prop :=
  transition = false ∧ inspected = true ∧ identities = true ∧
    originalDocuments = true ∧ ownershipEvidence = true

theorem transitionBlocksTransfer (inspected identities originalDocuments ownershipEvidence : Bool) :
    ¬ transferRequirements true inspected identities originalDocuments ownershipEvidence := by
  intro requirements
  have impossible := requirements.1
  cases impossible

example : transferRequirements false true true true true := by unfold transferRequirements; decide
example : ¬ transferRequirements true true true true true := by unfold transferRequirements; decide
example : ¬ transferRequirements false true true false true := by unfold transferRequirements; decide
```

</details>

> 第二十六条　电动自行车在公共场所停放，应当有序停放在非机动车停放区域内；没有设置非机动车停放区域的，电动自行车停放不得占用盲道和人行道、不得妨碍其他车辆和行人通行、不得影响市容环境。

[第 26 条 · 公共场所停放 · 查看 Lean 形式化](朔州市电动自行车管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所停放。有停放区须在区内有序停放，无停放区须满足通道、通行和市容要求 -/
def publicParking (hasZone orderlyInZone blocksWalkway impedesTraffic affectsAppearance : Bool) : Prop :=
  if hasZone then orderlyInZone = true
  else blocksWalkway = false ∧ impedesTraffic = false ∧ affectsAppearance = false

theorem blockedWalkwayViolates (orderlyInZone impedesTraffic affectsAppearance : Bool) :
    ¬ publicParking false orderlyInZone true impedesTraffic affectsAppearance := by
  simp [publicParking]

example : publicParking true true false false false := by unfold publicParking; decide
example : ¬ publicParking true false false false false := by unfold publicParking; decide
example : publicParking false false false false false := by unfold publicParking; decide
example : ¬ publicParking false false false true false := by unfold publicParking; decide
```

</details>

### [朔州市神头泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e)

索引公布日 2025-08-04，施行日 2025-08-04。

> 第十八条　神头泉域范围内应当坚持实施节水增效、节水减排、节水降损、节水开源，培育节水产业，建设节水设施，推广节水新技术与新工艺，加强取水行为、用水过程的管理和监督。

[第 18 条 · 神头泉域范围内的取水和用水管理、监督 · 查看 Lean 形式化](朔州市神头泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 神头泉域范围内的取水和用水管理、监督。本条同时要求加强取水行为与用水过程的管理和监督。 -/
def satisfiesManagementOversight
    (inSpringArea withdrawalManaged withdrawalSupervised useManaged useSupervised : Bool) : Bool :=
  !inSpringArea || (withdrawalManaged && withdrawalSupervised && useManaged && useSupervised)

theorem missingUseOversightLeavesGap
    (withdrawalManaged withdrawalSupervised useManaged : Bool) :
    satisfiesManagementOversight true withdrawalManaged withdrawalSupervised useManaged false = false := by
  simp [satisfiesManagementOversight]

example : satisfiesManagementOversight true true true true true = true := by decide
example : satisfiesManagementOversight true true false true true = false := by decide
```

</details>

> 第二十一条　神头泉域范围内应当采取绿化造林、生态护岸、水生物净化等措施保持水土、涵养水源，促进神头泉域生态自然修复。

[第 21 条 · 神头泉域范围内自然修复的列举措施 · 查看 Lean 形式化](朔州市神头泉域水资源保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 神头泉域范围内自然修复的列举措施。绿化造林、生态护岸和水生物净化是本条列举的措施，其他措施留作条文开放列举处理。 -/
def hasListedRestorationMeasure
    (inSpringArea afforestation ecologicalBankProtection aquaticPurification : Bool) : Bool :=
  inSpringArea && (afforestation || ecologicalBankProtection || aquaticPurification)

theorem bankProtectionIsListedMeasure (afforestation aquaticPurification : Bool) :
    hasListedRestorationMeasure true afforestation true aquaticPurification = true := by
  simp [hasListedRestorationMeasure]

example : hasListedRestorationMeasure true true false false = true := by decide
example : hasListedRestorationMeasure false true true true = false := by decide
```

</details>

### [朔州市长城及古堡保护条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55)

索引公布日 2024-04-02，施行日 2024-06-01。

> 第十八条　对长城及古堡利用的，应当以保护为前提，遵循依法利用、合理适度、公益优先、可持续的原则，发挥长城及古堡在爱国主义教育、国防教育、传承和弘扬中华优秀传统文化中的作用。

[第 18 条 · 长城及古堡利用的保护前提和四项原则 · 查看 Lean 形式化](朔州市长城及古堡保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长城及古堡利用的保护前提和四项原则。利用须以保护为前提，并遵循依法利用、合理适度、公益优先和可持续原则 -/
def heritageUseMeetsPrinciples (protectionSafeguarded lawful appropriate
    publicInterestPriority sustainable : Bool) : Bool :=
  protectionSafeguarded && lawful && appropriate && publicInterestPriority && sustainable

theorem useRequiresPublicInterestPriority (protectionSafeguarded lawful appropriate
    publicInterestPriority sustainable : Bool)
    (compliant : heritageUseMeetsPrinciples protectionSafeguarded lawful appropriate
      publicInterestPriority sustainable = true) : publicInterestPriority = true := by
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp compliant).1).2

example : heritageUseMeetsPrinciples true true true true true = true := by decide
example : heritageUseMeetsPrinciples true true true false true = false := by decide
example : heritageUseMeetsPrinciples false true true true true = false := by decide
```

</details>

### [朔州市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d)

索引公布日 2019-03-29，施行日 2019-05-01。

> 第十一条　任何单位和个人都有保护饮用水水源地的义务，有权对污染和破坏饮用水水源地的行为进行举报。
> 生态环境主管部门、水行政主管部门等相关部门应当根据各自职责负责受理举报并及时处理，对举报人的信息应当予以保密。
> 对在饮用水水源地保护工作中做出显著成绩的单位和个人，县级以上人民政府应当给予表彰和奖励。

[第 11 条 · 依职责受理举报 · 查看 Lean 形式化](朔州市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依职责受理举报。主管部门对职责范围内举报应受理、及时处理并保护举报人信息 -/
def reportHandled (assigned accepted timely confidential : Bool) : Bool :=
  !assigned || (accepted && timely && confidential)

theorem assignedReportingNeedsConfidentiality (accepted timely : Bool) :
    reportHandled true accepted timely false = false := by
  cases accepted <;> cases timely <;> decide

example : reportHandled true true true true = true := by decide
example : reportHandled true true false true = false := by decide
```

</details>

> 第十七条　饮用水水源地地下水开采，实行区域限制许可制度。
> 市、县（市、区）人民政府水行政主管部门制定本行政区域内的饮用水水源地地下水开采控制指标，对饮用水水源地地下水开采实行指标控制管理。

[第 17 条 · 水源地地下水开采 · 查看 Lean 形式化](朔州市饮用水水源地保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源地地下水开采。区域限制许可与本行政区域控制指标共同约束地下水开采 -/
def groundwaterExtractionAllowed (regionalPermit : Bool) (volume quota : Nat) : Bool :=
  regionalPermit && decide (volume ≤ quota)

theorem regionalPermitStillNeedsQuota (volume quota : Nat)
    (exceeds : ¬ volume ≤ quota) :
    groundwaterExtractionAllowed true volume quota = false := by
  simp [groundwaterExtractionAllowed, exceeds]

example : groundwaterExtractionAllowed true 10 10 = true := by decide
example : groundwaterExtractionAllowed true 11 10 = false := by decide
example : groundwaterExtractionAllowed false 9 10 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [朔州市人民代表大会代表建议、批评和意见的提出和处理办法](原文/朔州市人民代表大会代表建议、批评和意见的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db) | 33 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 2 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 3 条 · 并列行为核对](条文补录2301.lean#L12) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L53) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 7 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 8 条 · 比例下限](条文补录101.lean#L13) · [第 9 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 期限余量](数值规则.lean#L11) · [第 13 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 14 条 · 义务](行为规范001.lean#L57) · [第 15 条 · 日数余量](条文补录001.lean#L14) · [16](朔州市人民代表大会代表建议、批评和意见的提出和处理办法.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L61) · [第 18 条 · 义务](行为规范001.lean#L65) · [第 19 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [22](朔州市人民代表大会代表建议、批评和意见的提出和处理办法.lean#L26) · [第 23 条 · 数量上限](条文补录101.lean#L27) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 26 条 · 办理管理主体](条文补录2201.lean#L12) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 如实提供](条文补录1201.lean#L13) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [30](朔州市人民代表大会代表建议、批评和意见的提出和处理办法.lean#L64) · [第 31 条 · 主体许可行为](条文补录901.lean#L12) · [第 32 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 33 条 · 何时开始施行](条文补录001.lean#L28) |
| [朔州市人民代表大会代表议案的提出和处理办法](原文/朔州市人民代表大会代表议案的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4) | 24 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L27) · [2](朔州市人民代表大会代表议案的提出和处理办法.lean#L11) · [3](朔州市人民代表大会代表议案的提出和处理办法.lean#L67) · [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L72) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 10 条 · 过半数](条文补录101.lean#L44) · [第 11 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 12 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [13](朔州市人民代表大会代表议案的提出和处理办法.lean#L85) · [第 14 条 · 过半数](条文补录101.lean#L57) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 17 条 · 文件送达要求](条文补录2401.lean#L11) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [20](朔州市人民代表大会代表议案的提出和处理办法.lean#L34) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 24 条 · 何时开始施行](条文补录001.lean#L41) |
| [朔州市人民代表大会常务委员会议事规则](原文/朔州市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 办理程度核对](条文补录2501.lean#L13) · [第 6 条 · 过半数](条文补录101.lean#L71) · [第 7 条 · 决定审批主体](条文补录2201.lean#L25) · [第 8 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 10 条 · 及时办理](条文补录1201.lean#L26) · [第 11 条 · 分句条件义务](条文补录601.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L79) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 15 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 16 条 · 可选行为记录](条文补录9901.lean#L12) · [第 17 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 18 条 · 可选行为记录](条文补录9901.lean#L31) · [19](朔州市人民代表大会常务委员会议事规则.lean#L11) · [第 20 条 · 可选委托记录](条文补录9901.lean#L50) · [第 21 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L26) · [23](朔州市人民代表大会常务委员会议事规则.lean#L27) · [第 24 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 25 条 · 公告发布主体](条文补录2201.lean#L38) · [第 26 条 · 按项核对审议与决定事项](条文补录14202.lean#L12) · [第 27 条 · 期限余量](数值规则.lean#L26) · [第 28 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 31 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 32 条 · 可选决策程序](条文补录3101.lean#L68) · [第 33 条 · 报告报送要求](条文补录2401.lean#L24) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 37 条 · 及时办理](条文补录1201.lean#L39) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 40 条 · 特定发言或表决不受追究](条文补录23201.lean#L8) · [第 41 条 · 可选行为记录](条文补录9901.lean#L69) · [42](朔州市人民代表大会常务委员会议事规则.lean#L53) · [第 43 条 · 条件许可行为](条文补录901.lean#L25) · [第 44 条 · 过半数](条文补录101.lean#L87) · [第 45 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 46 条 · 数量上限](条文补录101.lean#L102) · [第 47 条 · 何时开始施行](条文补录14201.lean#L14) |
| [朔州市人民代表大会议事规则](原文/朔州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L26) · [4](朔州市人民代表大会议事规则.lean#L11) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [6](朔州市人民代表大会议事规则.lean#L73) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 8 条 · 清单义务适用](条文补录2001.lean#L13) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [10](朔州市人民代表大会议事规则.lean#L27) · [第 11 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 12 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 14 条 · 可选行为记录](条文补录9901.lean#L88) · [第 15 条 · 全体过半数核对](条文补录3601.lean#L28) · [第 16 条 · 明确事项核对](条文补录3001.lean#L12) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [18](朔州市人民代表大会议事规则.lean#L46) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [20](朔州市人民代表大会议事规则.lean#L86) · [第 21 条 · 职责清单中适用项目的记录](条文补录12801.lean#L63) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 23 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 24 条 · 按时办理](条文补录1201.lean#L52) · [25](朔州市人民代表大会议事规则.lean#L102) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 27 条 · 文件送达要求](条文补录2401.lean#L37) · [第 28 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 30 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 31 条 · 决定审批主体](条文补录2201.lean#L51) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 35 条 · 阶段义务](条文补录501.lean#L41) · [第 36 条 · 并列行为核对](条文补录2301.lean#L40) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 38 条 · 阶段义务](条文补录501.lean#L54) · [第 39 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 40 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 41 条 · 报告报送要求](条文补录2401.lean#L50) · [第 42 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 43 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 44 条 · 制定文件](条文补录1601.lean#L12) · [第 45 条 · 主体许可行为](条文补录901.lean#L38) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 47 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 48 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 49 条 · 计量要求的包含式下限](条文补录11701.lean#L11) · [第 50 条 · 组织职责核对](条文补录2801.lean#L13) · [第 51 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 52 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 53 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 54 条 · 登记备案要求](条文补录2401.lean#L63) · [第 55 条 · 联名路径比例下限](条文补录11001.lean#L13) · [第 56 条 · 登记备案要求](条文补录2401.lean#L76) · [第 57 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 58 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 59 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 60 条 · 派员职责核对](条文补录2801.lean#L26) · [第 61 条 · 明示记载内容核对](条文补录3001.lean#L64) · [62](朔州市人民代表大会议事规则.lean#L126) · [第 63 条 · 分句条件义务](条文补录601.lean#L53) · [第 64 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 65 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 66 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 67 条 · 联名路径比例下限](条文补录11001.lean#L30) · [第 68 条 · 主体许可行为](条文补录901.lean#L51) · [第 69 条 · 条件义务](条文补录401.lean#L41) · [第 70 条 · 报告报送要求](条文补录2401.lean#L89) · [第 71 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 72 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 73 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 74 条 · 前件和对应事项之同时办理](条文补录19501.lean#L44) · [第 75 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 76 条 · 全体过半数核对](条文补录3601.lean#L44) · [第 77 条 · 公告发布主体](条文补录2201.lean#L64) · [第 78 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 79 条 · 何时开始施行](条文补录14201.lean#L31) |
| [朔州市住宅小区物业管理条例](原文/朔州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 义务](行为规范001.lean#L86) · [第 7 条 · 并列原则核对](条文补录1401.lean#L26) · [第 8 条 · 工作日数余量](条文补录001.lean#L54) · [第 9 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 10 条 · 分句条件禁止](条文补录601.lean#L66) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 12 条 · 组织实施主体](条文补录2201.lean#L77) · [第 13 条 · 日数余量](条文补录001.lean#L69) · [第 14 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 15 条 · 组织构成及任职来源](条文补录23101.lean#L8) · [第 16 条 · 日数余量](条文补录001.lean#L85) · [17](朔州市住宅小区物业管理条例.lean#L11) · [第 18 条 · 组织实施主体](条文补录2201.lean#L90) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 日数余量](条文补录001.lean#L99) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 22 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 24 条 · 主体许可行为](条文补录901.lean#L64) · [第 25 条 · 条件义务](条文补录401.lean#L54) · [第 26 条 · 数量上限](条文补录101.lean#L114) · [第 27 条 · 期限余量](数值规则.lean#L41) · [第 28 条 · 日数余量](条文补录001.lean#L114) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 30 条 · 清单义务适用](条文补录2001.lean#L41) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 32 条 · 分句条件义务](条文补录601.lean#L79) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 34 条 · 分项禁止](条文补录301.lean#L32) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 36 条 · 日数余量](条文补录001.lean#L130) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 38 条 · 分句条件义务](条文补录601.lean#L92) · [第 39 条 · 日数余量](条文补录001.lean#L145) · [第 40 条 · 日数余量](条文补录001.lean#L160) · [第 41 条 · 指定承办关系与权限](条文补录21501.lean#L31) · [42](朔州市住宅小区物业管理条例.lean#L37) · [第 43 条 · 明确事项核对](条文补录3001.lean#L77) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 45 条 · 分项义务](条文补录301.lean#L53) · [第 46 条 · 禁止行为](条文补录001.lean#L175) · [第 47 条 · 条件义务](条文补录401.lean#L67) · [第 48 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 49 条 · 条件许可行为](条文补录901.lean#L77) · [第 50 条 · 分句条件义务](条文补录601.lean#L105) · [第 51 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 52 条 · 分项禁止](条文补录301.lean#L75) · [第 53 条 · 事后授权分支核对](条文补录3701.lean#L40) · [第 54 条 · 条件许可行为](条文补录901.lean#L90) · [第 55 条 · 条件义务](条文补录401.lean#L80) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 57 条 · 主体权利行使](条文补录901.lean#L103) · [第 58 条 · 条件义务](条文补录401.lean#L93) · [第 59 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 60 条 · 责任转致核对](条文补录3301.lean#L12) · [第 61 条 · 任一情形](条文补录001.lean#L194) · [第 62 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 63 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 64 条 · 限期指令核对](条文补录2601.lean#L12) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 66 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 67 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 68 条 · 何时开始施行](条文补录001.lean#L210) |
| [朔州市养犬管理条例](原文/朔州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001) | 55 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 7 条 · 分句条件义务](条文补录601.lean#L118) · [8](朔州市养犬管理条例.lean#L69) · [9](朔州市养犬管理条例.lean#L90) · [第 10 条 · 日数余量](条文补录001.lean#L223) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 13 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 14 条 · 工作日数余量](条文补录001.lean#L237) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 16 条 · 日数余量](条文补录001.lean#L250) · [第 17 条 · 期限余量](数值规则.lean#L55) · [第 18 条 · 义务](行为规范001.lean#L93) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 20 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [21](朔州市养犬管理条例.lean#L11) · [22](朔州市养犬管理条例.lean#L36) · [第 23 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 24 条 · 禁令和义务分句分别核对](条文补录10301.lean#L28) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L106) · [第 27 条 · 条件义务](条文补录401.lean#L119) · [第 28 条 · 条件义务](条文补录401.lean#L132) · [第 29 条 · 并列义务](条文补录401.lean#L145) · [第 30 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 31 条 · 日数余量](条文补录001.lean#L264) · [第 32 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [34](朔州市养犬管理条例.lean#L105) · [35](朔州市养犬管理条例.lean#L119) · [第 36 条 · 单项政策用词核对](条文补录14802.lean#L10) · [37](朔州市养犬管理条例.lean#L135) · [38](朔州市养犬管理条例.lean#L149) · [第 39 条 · 责任转致核对](条文补录3301.lean#L26) · [第 40 条 · 罚款上限](条文补录101.lean#L127) · [第 41 条 · 罚款区间](条文补录001.lean#L280) · [第 42 条 · 罚款上限](条文补录101.lean#L141) · [第 43 条 · 罚款上限](条文补录101.lean#L152) · [第 44 条 · 罚款上限](条文补录101.lean#L163) · [第 45 条 · 任一情形](条文补录001.lean#L293) · [第 46 条 · 罚款上限](条文补录101.lean#L174) · [第 47 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 48 条 · 罚款上限](条文补录101.lean#L188) · [第 49 条 · 罚款区间](条文补录001.lean#L308) · [第 50 条 · 任一情形](条文补录001.lean#L321) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [52](朔州市养犬管理条例.lean#L163) · [第 53 条 · 罚款上限](条文补录101.lean#L199) · [第 54 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 55 条 · 何时开始施行](条文补录14201.lean#L48) |
| [朔州市农村自建房管理条例](原文/朔州市农村自建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列三项任务](条文补录1101.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 规划方案核对](条文补录1401.lean#L39) · [第 8 条 · 条件义务](条文补录401.lean#L158) · [第 9 条 · 办理程度核对](条文补录2501.lean#L39) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 11 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 12 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 层级履行核对](条文补录4701.lean#L28) · [15](朔州市农村自建房管理条例.lean#L11) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [18](朔州市农村自建房管理条例.lean#L33) · [第 19 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 20 条 · 并列行为核对](条文补录2301.lean#L54) · [21](朔州市农村自建房管理条例.lean#L66) · [第 22 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 24 条 · 并列行为核对](条文补录2301.lean#L68) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 26 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 27 条 · 责任转致核对](条文补录3301.lean#L40) · [第 28 条 · 何时开始施行](条文补录14201.lean#L62) |
| [朔州市固体废物污染环境防治条例](原文/朔州市固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L23) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L27) · [第 11 条 · 并列三项任务](条文补录1101.lean#L26) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L65) · [14](朔州市固体废物污染环境防治条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L35) · [第 19 条 · 条件义务](条文补录401.lean#L171) · [第 20 条 · 义务](行为规范001.lean#L39) · [第 21 条 · 鼓励事项](条文补录1501.lean#L54) · [第 22 条 · 鼓励事项](条文补录1501.lean#L68) · [第 23 条 · 明示途径核对](条文补录2701.lean#L38) · [24](朔州市固体废物污染环境防治条例.lean#L42) · [第 25 条 · 层级职责核对](条文补录4701.lean#L43) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 29 条 · 另有约定例外核对](条文补录8001.lean#L11) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 31 条 · 责任转致核对](条文补录3301.lean#L54) · [第 32 条 · 倍数罚款](条文补录101.lean#L210) · [第 33 条 · 条件义务](条文补录401.lean#L184) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 35 条 · 何时开始施行](条文补录14201.lean#L76) |
| [朔州市地方立法条例](原文/朔州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 9 条 · 义务](行为规范001.lean#L100) · [第 10 条 · 按项核对办理要求](条文补录14202.lean#L29) · [第 11 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [14](朔州市地方立法条例.lean#L11) · [第 15 条 · 直接负责事项](条文补录801.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L104) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 19 条 · 明确事项核对](条文补录3001.lean#L90) · [第 20 条 · 组织实施主体](条文补录2201.lean#L103) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 22 条 · 征求职责核对](条文补录2801.lean#L52) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 24 条 · 并列行为核对](条文补录2301.lean#L82) · [第 25 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 29 条 · 主体许可行为](条文补录901.lean#L116) · [第 30 条 · 派员职责核对](条文补录2801.lean#L65) · [第 31 条 · 过半数](条文补录101.lean#L224) · [第 32 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L152) · [第 36 条 · 条件义务](条文补录401.lean#L210) · [第 37 条 · 日数余量](条文补录001.lean#L336) · [第 38 条 · 报告报送要求](条文补录2401.lean#L102) · [第 39 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L166) · [41](朔州市地方立法条例.lean#L31) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 44 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 45 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 46 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 47 条 · 数量下限](条文补录101.lean#L238) · [第 48 条 · 条件义务](条文补录401.lean#L223) · [第 49 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 50 条 · 条件义务](条文补录401.lean#L236) · [第 51 条 · 过半数](条文补录101.lean#L250) · [第 52 条 · 可选决策程序](条文补录3101.lean#L180) · [第 53 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 54 条 · 暂缓表决记录](条文补录9901.lean#L107) · [第 55 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 56 条 · 义务和选项分句分别核对](条文补录10301.lean#L44) · [第 57 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 58 条 · 阶段义务](条文补录501.lean#L67) · [第 59 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 60 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 61 条 · 日数余量](条文补录001.lean#L350) · [第 62 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 63 条 · 期限余量](数值规则.lean#L68) · [第 64 条 · 提请决定与决定记录](条文补录11601.lean#L30) · [第 65 条 · 分句条件义务](条文补录601.lean#L144) · [第 66 条 · 数量下限](条文补录101.lean#L263) · [第 67 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 68 条 · 及时办理](条文补录1201.lean#L78) · [第 69 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 70 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 71 条 · 日数余量](条文补录001.lean#L365) · [第 72 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 73 条 · 义务](行为规范001.lean#L108) · [第 74 条 · 条件义务](条文补录401.lean#L249) · [第 75 条 · 何时开始施行](条文补录14201.lean#L90) |
| [朔州市城市垃圾管理条例](原文/朔州市城市垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 并列两项任务](条文补录1101.lean#L52) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 8 条 · 社会公开](条文补录1201.lean#L91) · [第 9 条 · 义务](行为规范001.lean#L115) · [10](朔州市城市垃圾管理条例.lean#L11) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 鼓励事项](条文补录1501.lean#L96) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 分项义务](条文补录301.lean#L106) · [第 15 条 · 义务](行为规范001.lean#L119) · [第 16 条 · 义务](行为规范001.lean#L123) · [第 17 条 · 分项义务](条文补录301.lean#L127) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L55) · [19](朔州市城市垃圾管理条例.lean#L32) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 21 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 22 条 · 规定要求核对](条文补录1401.lean#L52) · [第 23 条 · 分项义务](条文补录301.lean#L146) · [第 24 条 · 责任转致核对](条文补录3301.lean#L68) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 26 条 · 何时开始施行](条文补录001.lean#L381) |
| [朔州市大气污染防治条例](原文/朔州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 并列三项任务](条文补录1101.lean#L65) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 并列三项任务](条文补录1101.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L130) · [第 9 条 · 义务](行为规范001.lean#L134) · [第 10 条 · 义务](行为规范001.lean#L138) · [第 11 条 · 并列义务](条文补录401.lean#L262) · [第 12 条 · 义务](行为规范001.lean#L142) · [13](朔州市大气污染防治条例.lean#L11) · [第 14 条 · 并列两项任务](条文补录1101.lean#L91) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 17 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L146) · [第 19 条 · 会同办理](条文补录1201.lean#L104) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 22 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 23 条 · 义务](行为规范001.lean#L150) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 28 条 · 加强工作](条文补录1701.lean#L12) · [第 29 条 · 普遍禁止](条文补录701.lean#L40) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 32 条 · 义务](行为规范001.lean#L154) · [第 33 条 · 并列义务](条文补录401.lean#L275) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L77) · [36](朔州市大气污染防治条例.lean#L34) · [第 37 条 · 责任转致核对](条文补录3301.lean#L82) · [第 38 条 · 罚款区间](条文补录001.lean#L394) · [第 39 条 · 罚款区间](条文补录001.lean#L407) · [第 40 条 · 罚款区间](条文补录001.lean#L420) · [第 41 条 · 罚款区间](数值规则.lean#L81) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 43 条 · 何时开始施行](条文补录001.lean#L433) |
| [朔州市应县佛宫寺释迦塔保护条例](原文/朔州市应县佛宫寺释迦塔保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c) | 27 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 4 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L161) · [第 6 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 9 条 · 并列行为核对](条文补录2301.lean#L96) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 11 条 · 分项禁止](条文补录301.lean#L167) · [第 12 条 · 条件义务](条文补录401.lean#L288) · [13](朔州市应县佛宫寺释迦塔保护条例.lean#L11) · [第 14 条 · 禁止行为](条文补录001.lean#L446) · [第 15 条 · 制定文件](条文补录1601.lean#L90) · [第 16 条 · 立即办理](条文补录1201.lean#L117) · [第 17 条 · 义务](行为规范001.lean#L165) · [第 18 条 · 义务](行为规范001.lean#L169) · [第 19 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L173) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 22 条 · 责任转致核对](条文补录3301.lean#L96) · [第 23 条 · 罚款区间](数值规则.lean#L94) · [24](朔州市应县佛宫寺释迦塔保护条例.lean#L32) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 27 条 · 何时开始施行](条文补录14201.lean#L107) |
| [朔州市扬尘污染防治条例](原文/朔州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L191) · [3](朔州市扬尘污染防治条例.lean#L11) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 义务](行为规范001.lean#L180) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 11 条 · 义务与禁止](条文补录601.lean#L183) · [第 12 条 · 并列行为核对](条文补录2301.lean#L110) · [第 13 条 · 并列三项任务](条文补录1101.lean#L104) · [第 14 条 · 分句条件义务](条文补录601.lean#L196) · [第 15 条 · 分句条件义务](条文补录601.lean#L209) · [第 16 条 · 分句条件义务](条文补录601.lean#L222) · [第 17 条 · 分句条件义务](条文补录601.lean#L235) · [18](朔州市扬尘污染防治条例.lean#L34) · [第 19 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 20 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 23 条 · 责任转致核对](条文补录3301.lean#L110) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L91) · [25](施行日期.lean#L1) |
| [朔州市文明行为促进条例](原文/朔州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L208) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 办理程度核对](条文补录2501.lean#L91) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 9 条 · 分项义务](条文补录301.lean#L224) · [第 10 条 · 分项义务](条文补录301.lean#L245) · [第 11 条 · 分项义务](条文补录301.lean#L266) · [第 12 条 · 分项义务](条文补录301.lean#L290) · [第 13 条 · 分项义务](条文补录301.lean#L310) · [第 14 条 · 分项义务](条文补录301.lean#L329) · [第 15 条 · 分项义务](条文补录301.lean#L350) · [第 16 条 · 鼓励事项](条文补录1501.lean#L138) · [第 17 条 · 禁止行为](条文补录001.lean#L463) · [第 18 条 · 禁止行为](条文补录001.lean#L481) · [第 19 条 · 禁止行为](条文补录001.lean#L497) · [第 20 条 · 禁止行为](条文补录001.lean#L514) · [第 21 条 · 条件义务](条文补录401.lean#L301) · [22](朔州市文明行为促进条例.lean#L11) · [第 23 条 · 主体权利行使](条文补录901.lean#L129) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [28](朔州市文明行为促进条例.lean#L25) · [第 29 条 · 责任转致核对](条文补录3301.lean#L124) · [第 30 条 · 罚款区间](数值规则.lean#L110) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 32 条 · 法律法规转致](条文补录1001.lean#L104) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 34 条 · 何时开始施行](条文补录14201.lean#L121) |
| [朔州市桑干河流域生态修复与保护条例](原文/朔州市桑干河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L369) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 7 条 · 并列两项任务](条文补录1101.lean#L117) · [8](朔州市桑干河流域生态修复与保护条例.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L314) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L187) · [第 12 条 · 并列义务](条文补录401.lean#L327) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 14 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 15 条 · 义务](行为规范001.lean#L191) · [第 16 条 · 义务](行为规范001.lean#L195) · [第 17 条 · 义务](行为规范001.lean#L199) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 19 条 · 义务](行为规范001.lean#L203) · [20](朔州市桑干河流域生态修复与保护条例.lean#L53) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 22 条 · 鼓励事项](条文补录1501.lean#L152) · [第 23 条 · 推进职责核对](条文补录2801.lean#L104) · [第 24 条 · 明示途径核对](条文补录2701.lean#L51) · [第 25 条 · 加强工作](条文补录1701.lean#L38) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [第 28 条 · 并列三项任务](条文补录1101.lean#L130) · [第 29 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 30 条 · 并列原则核对](条文补录1401.lean#L65) · [第 31 条 · 并列行为核对](条文补录2301.lean#L124) · [第 32 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 33 条 · 会同办理](条文补录1201.lean#L143) · [第 34 条 · 明示途径核对](条文补录2701.lean#L64) · [第 35 条 · 义务](行为规范001.lean#L207) · [第 36 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 37 条 · 分句条件义务](条文补录601.lean#L248) · [第 38 条 · 征求职责核对](条文补录2801.lean#L130) · [第 39 条 · 并列三项任务](条文补录1101.lean#L143) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L77) · [41](朔州市桑干河流域生态修复与保护条例.lean#L26) · [第 42 条 · 并列义务](条文补录401.lean#L340) · [第 43 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 44 条 · 义务](行为规范001.lean#L211) · [第 45 条 · 并列三项任务](条文补录1101.lean#L156) · [第 46 条 · 分句条件义务](条文补录601.lean#L261) · [第 47 条 · 周期办理](条文补录1201.lean#L156) · [第 48 条 · 责任转致核对](条文补录3301.lean#L138) · [第 49 条 · 罚款区间](数值规则.lean#L124) · [第 50 条 · 罚款区间](条文补录001.lean#L530) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 52 条 · 何时开始施行](条文补录14201.lean#L135) |
| [朔州市森林资源管理条例](原文/朔州市森林资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 8 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 9 条 · 层级权限核对](条文补录4701.lean#L58) · [第 10 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L10) · [第 11 条 · 并列两项任务](条文补录1101.lean#L169) · [第 12 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 14 条 · 分句条件义务](条文补录601.lean#L274) · [第 15 条 · 数量上限](条文补录101.lean#L274) · [第 16 条 · 擅自行为限制](条文补录14803.lean#L13) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 18 条 · 直接负责事项](条文补录801.lean#L116) · [第 19 条 · 层级履行核对](条文补录4701.lean#L73) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 22 条 · 并列两项任务](条文补录1101.lean#L182) · [23](朔州市森林资源管理条例.lean#L11) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 25 条 · 义务](行为规范001.lean#L218) · [第 26 条 · 办理程度核对](条文补录2501.lean#L143) · [第 27 条 · 规定要求核对](条文补录1401.lean#L78) · [28](朔州市森林资源管理条例.lean#L54) · [29](朔州市森林资源管理条例.lean#L68) · [第 30 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 31 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 33 条 · 阶段义务](条文补录501.lean#L80) · [34](朔州市森林资源管理条例.lean#L82) · [第 35 条 · 任一情形](条文补录001.lean#L543) · [第 36 条 · 期限余量](数值规则.lean#L139) · [第 37 条 · 义务](行为规范001.lean#L222) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 39 条 · 责任转致核对](条文补录3301.lean#L166) · [第 40 条 · 责令事项核对](条文补录2601.lean#L26) · [第 41 条 · 倍数罚款](条文补录101.lean#L286) · [42](朔州市森林资源管理条例.lean#L28) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 44 条 · 何时开始施行](条文补录001.lean#L560) |
| [朔州市湿地公园保护条例](原文/朔州市湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4) | 32 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 逐项分工核对](条文补录4301.lean#L60) · [第 7 条 · 并列两项任务](条文补录1101.lean#L195) · [第 8 条 · 表彰适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 12 条 · 会同分工核对](条文补录4401.lean#L28) · [第 13 条 · 规划方案核对](条文补录1401.lean#L104) · [14](朔州市湿地公园保护条例.lean#L71) · [第 15 条 · 并列两项任务](条文补录1101.lean#L208) · [第 16 条 · 义务](行为规范001.lean#L46) · [第 17 条 · 及时办理](条文补录1201.lean#L182) · [第 18 条 · 加强工作](条文补录1701.lean#L64) · [第 19 条 · 普遍禁止](条文补录701.lean#L92) · [第 20 条 · 分句条件义务](条文补录601.lean#L287) · [21](朔州市湿地公园保护条例.lean#L97) · [第 22 条 · 协调关系核对](条文补录2701.lean#L90) · [23](朔州市湿地公园保护条例.lean#L11) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 25 条 · 加强工作](条文补录1701.lean#L77) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [27](朔州市湿地公园保护条例.lean#L44) · [第 28 条 · 责任转致核对](条文补录3301.lean#L180) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 30 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 32 条 · 何时开始施行](条文补录14201.lean#L149) |
| [朔州市电动自行车管理条例](原文/朔州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L386) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 并列义务](条文补录401.lean#L353) · [第 7 条 · 明示途径核对](条文补录2701.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L229) · [第 9 条 · 标准规范核对](条文补录1401.lean#L117) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 11 条 · 分项禁止](条文补录301.lean#L402) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 13 条 · 直接负责事项](条文补录801.lean#L161) · [第 14 条 · 期限余量](数值规则.lean#L153) · [第 15 条 · 分句条件义务](条文补录601.lean#L300) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 17 条 · 日数余量](条文补录001.lean#L573) · [18](朔州市电动自行车管理条例.lean#L11) · [第 19 条 · 任一情形](条文补录001.lean#L586) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 21 条 · 主体许可行为](条文补录901.lean#L142) · [第 22 条 · 义务](行为规范001.lean#L233) · [第 23 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 24 条 · 分项义务](条文补录301.lean#L422) · [第 25 条 · 禁止行为](条文补录001.lean#L602) · [26](朔州市电动自行车管理条例.lean#L34) · [第 27 条 · 条件义务](条文补录401.lean#L366) · [第 28 条 · 按项核对政策支持](条文补录14202.lean#L46) · [第 29 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 30 条 · 义务](行为规范001.lean#L237) · [第 31 条 · 义务](行为规范001.lean#L241) · [第 32 条 · 禁止行为](条文补录001.lean#L626) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 34 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 35 条 · 任一情形](条文补录001.lean#L646) · [第 36 条 · 任一情形](条文补录001.lean#L665) · [第 37 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L63) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 39 条 · 当场办理](条文补录1201.lean#L195) · [第 40 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 41 条 · 何时开始施行](条文补录27401.lean#L14) |
| [朔州市神头泉域水资源保护条例](原文/朔州市神头泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L248) · [第 8 条 · 并列三项任务](条文补录1101.lean#L221) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 11 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 12 条 · 会同办理](条文补录1201.lean#L221) · [第 13 条 · 义务](行为规范001.lean#L252) · [第 14 条 · 分项禁止](条文补录301.lean#L446) · [第 15 条 · 分项义务](条文补录301.lean#L472) · [第 16 条 · 加强工作](条文补录1701.lean#L116) · [第 17 条 · 标准规范核对](条文补录1401.lean#L143) · [18](朔州市神头泉域水资源保护条例.lean#L11) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 20 条 · 加强工作](条文补录1701.lean#L129) · [21](朔州市神头泉域水资源保护条例.lean#L28) · [第 22 条 · 职责分工事项](条文补录801.lean#L191) · [第 23 条 · 普遍禁止](条文补录701.lean#L105) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 26 条 · 任一情形](条文补录001.lean#L683) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 28 条 · 及时办理](条文补录1201.lean#L234) · [第 29 条 · 普遍禁止](条文补录701.lean#L118) · [第 30 条 · 条件义务](条文补录401.lean#L379) · [第 31 条 · 条件义务](条文补录401.lean#L392) · [第 32 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 33 条 · 规定要求核对](条文补录1401.lean#L156) · [第 34 条 · 并列行为核对](条文补录2301.lean#L138) · [第 35 条 · 责任转致核对](条文补录3301.lean#L194) · [第 36 条 · 罚款区间](数值规则.lean#L169) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 38 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 39 条 · 何时开始施行](条文补录14201.lean#L163) |
| [朔州市长城及古堡保护条例](原文/朔州市长城及古堡保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L492) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 决定审批主体](条文补录2201.lean#L116) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 7 条 · 鼓励事项](条文补录1501.lean#L180) · [第 8 条 · 组织及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 并列义务](条文补录401.lean#L405) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L313) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L208) · [第 13 条 · 层级履行核对](条文补录4701.lean#L88) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [18](朔州市长城及古堡保护条例.lean#L11) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 20 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 21 条 · 立即办理](条文补录1201.lean#L247) · [第 22 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 23 条 · 制定文件](条文补录1601.lean#L181) · [第 24 条 · 周期办理](条文补录1201.lean#L260) · [第 25 条 · 如实提供](条文补录1201.lean#L273) · [第 26 条 · 责任转致核对](条文补录3301.lean#L208) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 28 条 · 何时开始施行](条文补录001.lean#L701) |
| [朔州市饮用水水源地保护条例](原文/朔州市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 4 条 · 公示公开要求](条文补录2401.lean#L115) · [第 5 条 · 原则适用核对](条文补录3801.lean#L12) · [第 6 条 · 村居委员会职责](条文补录701.lean#L131) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 8 条 · 条件义务](条文补录401.lean#L418) · [第 9 条 · 层级履行核对](条文补录4701.lean#L103) · [第 10 条 · 义务](行为规范001.lean#L259) · [11](朔州市饮用水水源地保护条例.lean#L11) · [第 12 条 · 组织活动](条文补录1701.lean#L142) · [第 13 条 · 普遍禁止](条文补录701.lean#L144) · [第 14 条 · 禁止行为](条文补录001.lean#L714) · [第 15 条 · 分项禁止](条文补录301.lean#L509) · [第 16 条 · 分项禁止](条文补录301.lean#L535) · [17](朔州市饮用水水源地保护条例.lean#L28) · [第 18 条 · 规定要求核对](条文补录1401.lean#L182) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 20 条 · 并列两项任务](条文补录1101.lean#L234) · [第 21 条 · 义务](行为规范001.lean#L263) · [第 22 条 · 并列义务](条文补录401.lean#L431) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 24 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 25 条 · 义务](行为规范001.lean#L267) · [第 26 条 · 直接负责事项](条文补录801.lean#L236) · [第 27 条 · 责任转致核对](条文补录3301.lean#L222) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 29 条 · 罚款区间](数值规则.lean#L186) · [第 30 条 · 罚款区间](条文补录001.lean#L737) · [第 31 条 · 罚款区间](条文补录001.lean#L753) · [第 32 条 · 罚款区间](条文补录001.lean#L766) · [第 33 条 · 罚款区间](条文补录001.lean#L780) · [第 34 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 37 条 · 何时开始施行](条文补录001.lean#L793) |
