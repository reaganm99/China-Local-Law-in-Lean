# 昌吉回族自治州地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 19 件**　共归档 19 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 687 / 687 个可计条号，其中 668 条涉及具体规则，另有 19 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [昌吉回族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c)

按索引 2025-04-30 公布版本，2025-05-01 施行。

> 第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](昌吉回族自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [昌吉回族自治州人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544)

索引公布日 2023-05-10，施行日 2023-06-01。

> 第二条　自治州人民代表大会以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家做主、依法治国有机统一,完整准确贯彻新时代党的治疆方略。

[第 2 条 · 三项原则的有机统一 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三项原则的有机统一。坚持党的领导、人民当家做主、依法治国有机统一 -/
def governancePrinciplesRule (partyLeadership peopleAsMasters ruleOfLaw : Bool) : Bool :=
  partyLeadership && peopleAsMasters && ruleOfLaw

theorem governancePrinciples (a b : Bool) : governancePrinciplesRule a b false = false := by
  cases a <;> cases b <;> rfl

example : governancePrinciplesRule true true true = true := by decide
example : governancePrinciplesRule true true false = false := by decide
```

</details>

> 第三条　自治州人民代表大会坚持以人民为中心，发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。

[第 3 条 · 联系人民、倾听意见和接受监督 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联系人民、倾听意见和接受监督。自治州人大同人民保持密切联系，倾听意见建议，接受人民监督 -/
def peopleEngagementRule (closeContact listens acceptsOversight : Bool) : Bool :=
  closeContact && listens && acceptsOversight

theorem peopleEngagement (a b : Bool) : peopleEngagementRule a b false = false := by
  cases a <;> cases b <;> rfl

example : peopleEngagementRule true true true = true := by decide
example : peopleEngagementRule true true false = false := by decide
```

</details>

> 第十一条　自治州人民代表大会会议举行前，代表按照选举单位组成代表团；驻自治州中国人民解放军和中国人民武装警察部队组成一个代表团。

[第 11 条 · 按选举单位组团 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按选举单位组团。人大会议前，代表按选举单位组成代表团 -/
def delegationFormationRule (beforeMeeting byElectoralUnit : Bool) : Bool :=
  beforeMeeting && byElectoralUnit

theorem delegationFormation : delegationFormationRule true true = true := by
  rfl

example : delegationFormationRule true true = true := by decide
example : delegationFormationRule true false = false := by decide
```

</details>

> 第十四条　审议会议议程草案、主席团和秘书长名单草案以及拟准备提交大会审议的其他事项，提出意见。

[第 14 条 · 会议议程及名单草案审议 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议议程及名单草案审议。审议会议议程、主席团和秘书长名单草案并提出意见 -/
def preparatoryReviewRule (agendaReviewed rosterReviewed opinionsOffered : Bool) : Bool :=
  agendaReviewed && rosterReviewed && opinionsOffered

theorem preparatoryReview (a b : Bool) : preparatoryReviewRule a b false = false := by
  cases a <;> cases b <;> rfl

example : preparatoryReviewRule true true true = true := by decide
example : preparatoryReviewRule true true false = false := by decide
```

</details>

> 第二十三条　自治州人民代表大会会议设立秘书处。秘书处由秘书长、副秘书长组成，副秘书长协助秘书长工作。秘书处办理主席团交办的事项和会议日常工作。

[第 23 条 · 秘书处工作 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 秘书处工作。秘书处办理主席团交办事项和会议日常工作 -/
def secretariatWorkRule (presidiumAssignment routineMeetingWork : Bool) : Bool :=
  presidiumAssignment || routineMeetingWork

theorem secretariatWork (r : Bool) : secretariatWorkRule true r = true := by
  rfl

example : secretariatWorkRule false true = true := by decide
example : secretariatWorkRule false false = false := by decide
```

</details>

> 第五十条　自治州人民代表大会会议选举自治州人民代表大会常务委员会组成人员，自治州州长、副州长，自治州监察委员会主任，自治州中级人民法院院长，自治州人民检察院检察长，自治州出席自治区人民代表大会代表，通过自治州人民代表大会专门委员会组成人员。

[第 50 条 · 专门委员会组成人员的产生 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门委员会组成人员的产生。由自治州人大会议通过专门委员会组成人员 -/
def approveCommitteeMembersRule (congressMeeting specializedCommitteeMembers : Bool) : Bool :=
  congressMeeting && specializedCommitteeMembers

theorem approveCommitteeMembers (a : Bool) : approveCommitteeMembersRule a false = false := by
  cases a <;> rfl

example : approveCommitteeMembersRule true true = true := by decide
example : approveCommitteeMembersRule true false = false := by decide
```

</details>

> 第六十四条　质询案按照主席团决定的形式和时间，由受质询机关的负责人在主席团会议、大会全体会议或者有关的专门委员会会议口头答复，或者由受质询的机关书面答复。

[第 64 条 · 质询案书面答复 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案书面答复。按主席团决定的形式和时间，由受质询机关书面答复 -/
def writtenInterpellationReplyRule (byQuestionedOrgan writtenFormChosen timely : Bool) : Bool :=
  byQuestionedOrgan && writtenFormChosen && timely

theorem writtenInterpellationReply : writtenInterpellationReplyRule true true true = true := by
  rfl

example : writtenInterpellationReplyRule true true true = true := by decide
example : writtenInterpellationReplyRule false true true = false := by decide
```

</details>

> 第七十一条　自治州人民代表大会或者常务委员会会议认为必要，可以不公布调查情况和材料。

[第 71 条 · 不公布调查情况和材料 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不公布调查情况和材料。自治州人大或常委会会议认为必要时，可以不公布调查情况和材料 -/
def withholdInvestigationRule (congressMeeting standingCommitteeMeeting considersNecessary : Bool) : Bool :=
  (congressMeeting || standingCommitteeMeeting) && considersNecessary

theorem withholdInvestigation : withholdInvestigationRule false true true = true := by
  rfl

example : withholdInvestigationRule false true true = true := by decide
example : withholdInvestigationRule true false false = false := by decide
```

</details>

> 第七十二条　代表在自治州人民代表大会各种会议上的发言和表决，不受法律追究。

[第 72 条 · 代表会议发言和表决 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表会议发言和表决。代表在自治州人大各种会议上的发言和表决不受法律追究 -/
def meetingSpeechProtectionRule (delegate inCongressMeeting speech vote : Bool) : Bool :=
  delegate && inCongressMeeting && (speech || vote)

theorem meetingSpeechProtection (s : Bool) : meetingSpeechProtectionRule true true s true = true := by
  cases s <;> rfl

example : meetingSpeechProtectionRule true true false true = true := by decide
example : meetingSpeechProtectionRule true false true false = false := by decide
```

</details>

> 第七十六条　在进行大会表决和选举的全体会议上，代表不进行大会发言。

[第 76 条 · 全体会议进行表决和选举时的发言 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全体会议进行表决和选举时的发言。在进行大会表决和选举的全体会议上代表不进行大会发言 -/
def barPlenarySpeechRule (votingAndElectionPlenary delegateSpeech : Bool) : Bool :=
  votingAndElectionPlenary && delegateSpeech

theorem barPlenarySpeech : barPlenarySpeechRule true true = true := by
  rfl

example : barPlenarySpeechRule true true = true := by decide
example : barPlenarySpeechRule false true = false := by decide
```

</details>

> 第七十七条　大会全体会议表决议案和决议、决定时，有修正案的，先表决修正案。

[第 77 条 · 修正案优先表决 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修正案优先表决。大会全体会议表决议案、决议或决定而有修正案时，先表决修正案 -/
def amendmentFirstRule (coveredPlenaryVote hasAmendment : Bool) : Bool :=
  coveredPlenaryVote && hasAmendment

theorem amendmentFirst (a : Bool) : amendmentFirstRule a false = false := by
  cases a <;> rfl

example : amendmentFirstRule true true = true := by decide
example : amendmentFirstRule true false = false := by decide
```

</details>

> 第八十二条　自治州人民代表大会会议审议通过的各项议案、工作报告、决议等依照相关规定分类、整理、归档。

[第 82 条 · 会议通过文件的归档 · 查看 Lean 形式化](昌吉回族自治州人民代表大会议事规则.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议通过文件的归档。会议审议通过的议案、工作报告和决议等依规分类、整理、归档 -/
def archiveApprovedDocumentsRule (classified organized filed : Bool) : Bool :=
  classified && organized && filed

theorem archiveApprovedDocuments (a b : Bool) : archiveApprovedDocumentsRule a b false = false := by
  cases a <;> cases b <;> rfl

example : archiveApprovedDocumentsRule true true true = true := by decide
example : archiveApprovedDocumentsRule true true false = false := by decide
```

</details>

### [昌吉回族自治州优质农产品生产条例](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd)

索引公布日 2021-06-29，施行日 2021-07-01。

> 第六条　自治州、县（市）农业农村、林业和草原主管部门应当与市场监督、生态环境、自然资源、水利等主管部门建立联席会议制度，定期召开会议，研究解决优质农产品生产中的相关问题。

[第 6 条 · 部门联席会议制度 · 查看 Lean 形式化](昌吉回族自治州优质农产品生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门联席会议制度。自治州、县（市）主管部门须与相关主管部门建立联席会议制度、定期开会并研究解决相关问题。 -/
def article6CoordinationSatisfied (jointSystem regularMeetings addressesIssues : Bool) : Bool :=
  jointSystem && regularMeetings && addressesIssues

theorem regular_meetings_required (regular : Bool) :
    article6CoordinationSatisfied true regular true = regular := by
  simp [article6CoordinationSatisfied]

example : article6CoordinationSatisfied true true true = true := by decide
example : article6CoordinationSatisfied true false true = false := by decide
```

</details>

> 第七条　任何单位和个人都有权对优质农产品生产中的违法行为进行劝阻、投诉和举报。
> 农业农村、林业和草原主管部门应当公布举报电话、投诉网站等，接受举报、投诉，并及时进行处理。

[第 7 条 · 违法行为举报、投诉渠道及处理 · 查看 Lean 形式化](昌吉回族自治州优质农产品生产条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为举报、投诉渠道及处理。主管部门须公布举报电话、投诉网站等，接受举报、投诉并及时处理。 -/
def article7IntakeSatisfied (channelsPublished reportsAccepted complaintsAccepted
    handledPromptly : Bool) : Bool :=
  channelsPublished && reportsAccepted && complaintsAccepted && handledPromptly

theorem intake_requires_timely_handling (prompt : Bool) :
    article7IntakeSatisfied true true true prompt = prompt := by
  simp [article7IntakeSatisfied]

example : article7IntakeSatisfied true true true true = true := by decide
example : article7IntakeSatisfied true true true false = false := by decide
example : article7IntakeSatisfied true true false true = false := by decide
```

</details>

### [昌吉回族自治州促进农作物种子产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67)

索引公布日 2024-06-28，施行日 2024-07-01。

> 第九条　州、县（市）农业农村主管部门应当公布制种合同范本，引导农作物种子生产企业与农户、村民委员会、集体经济组织或者其他组织签订规范的制种合同。

[第 9 条 · 州、县（市）农业农村主管部门的合同规范工作 · 查看 Lean 形式化](昌吉回族自治州促进农作物种子产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）农业农村主管部门的合同规范工作。农业农村主管部门应公布合同范本，并引导企业与农户、村民委员会、集体经济组织或其他组织签订规范合同。 -/
def article9ContractDuties (templatePublished signingGuidanceGiven : Bool) : Bool :=
  templatePublished && signingGuidanceGiven

theorem article9_publication_still_requires_guidance (signingGuidanceGiven : Bool) :
    article9ContractDuties true signingGuidanceGiven = true ↔ signingGuidanceGiven = true := by
  cases signingGuidanceGiven <;> decide

example : article9ContractDuties true true = true := by decide
example : article9ContractDuties true false = false := by decide
```

</details>

> 第十一条　农作物种子生产经营者依法自愿参加种子行业协会。
> 鼓励种子行业协会为成员和行业发展提供信息交流、技术培训、信用建设、市场营销和咨询等服务，按年度开展行业信用评价，评价结果应当向社会公布。
> 种子行业协会应当维护成员合法权益，加强行业自律管理。

[第 11 条 · 种子行业协会的成员权益和行业自律义务 · 查看 Lean 形式化](昌吉回族自治州促进农作物种子产业发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种子行业协会的成员权益和行业自律义务。行业协会应当维护成员合法权益，并加强行业自律管理。 -/
def article11AssociationDuties (memberRightsProtected selfRegulationStrengthened : Bool) : Bool :=
  memberRightsProtected && selfRegulationStrengthened

theorem article11_self_regulation_still_requires_member_protection (memberRightsProtected : Bool) :
    article11AssociationDuties memberRightsProtected true = true ↔ memberRightsProtected = true := by
  cases memberRightsProtected <;> decide

example : article11AssociationDuties true true = true := by decide
example : article11AssociationDuties false true = false := by decide
```

</details>

> 第十六条　鼓励农作物种子生产企业与高等院校、科研机构联合共建育种创新平台，打造集育种能力提升、新品种研发和成果转化为一体的种业科创空间。

[第 16 条 · 扶持主体 · 查看 Lean 形式化](昌吉回族自治州促进农作物种子产业发展条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扶持主体。鼓励种子企业和高校科研机构共建创新平台。 -/
def seedInnovationPlatform16 (cropSeedCompany higherEducationInstitution researchInstitute jointlyCreatesPlatform : Bool) : Bool := cropSeedCompany && (higherEducationInstitution || researchInstitute) && jointlyCreatesPlatform
theorem seedInnovationPlatform16Positive : seedInnovationPlatform16 true false true true = true := rfl
example : seedInnovationPlatform16 true false true true = true := rfl
example : seedInnovationPlatform16 true false false true = false := rfl
```

</details>

### [昌吉回族自治州全域旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc)

索引公布日 2021-04-30，施行日 2021-05-01。

> 第十四条　自治州、县（市）人民政府和园区管理机构应当建立规划督查、评估机制，依照法定程序，委托第三方对全域旅游发展规划的实施情况每两年进行一次评估，评估结果报告本级人大常委会。

[第 14 条 · 受委托的规划实施评估及报告 · 查看 Lean 形式化](昌吉回族自治州全域旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受委托的规划实施评估及报告。法定程序下委托第三方，每两年评估一次，结果报本级人大常委会。 -/
def periodicPlanReview
    (years : Nat) (statutoryProcess thirdParty reportedToStandingCommittee : Bool) : Bool :=
  (years == 2) && statutoryProcess && thirdParty && reportedToStandingCommittee

theorem wrongIntervalFailsReview (years : Nat) (procedure thirdParty reported : Bool)
    (h : years ≠ 2) : periodicPlanReview years procedure thirdParty reported = false := by
  simp [periodicPlanReview, h]

example : periodicPlanReview 2 true true true = true := by decide
example : periodicPlanReview 2 true false true = false := by decide
```

</details>

> 第三十五条　国有景区（点）门票价格实行政府定价和指导价。景区（点）应当在醒目位置公布门票价格。鼓励实行门票抵值景区（点）内区域消费、淡季免费开放。
> 景区（点）内不得设置另行收取门票的游览场所和区域。

[第 35 条 · 门票价格公布、另行收费与国有景区价格管理 · 查看 Lean 形式化](昌吉回族自治州全域旅游促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门票价格公布、另行收费与国有景区价格管理。景区须醒目公布门票价格，不得设另收门票的游览区域；国有景区还适用政府定价和指导价制度。 -/
def ticketRequirements
    (publiclyVisible separateTicketArea stateOwned governmentPricingRegime : Bool) : Bool :=
  publiclyVisible && !separateTicketArea && (!stateOwned || governmentPricingRegime)

theorem separateTicketAreaFails (stateOwned governmentPricingRegime : Bool) :
    ticketRequirements true true stateOwned governmentPricingRegime = false := by
  simp [ticketRequirements]

example : ticketRequirements true false true true = true := by decide
example : ticketRequirements true false true false = false := by decide
```

</details>

> 第五十一条　鼓励志愿者在重要节日和旅游高峰期，以及重点景区（点）、旅游集散中心、游客服务中心等为旅游者提供旅游咨询、文明引导、游览讲解、秩序维持、应急救护等公益服务。

[第 51 条 · 公益服务适用条件 · 查看 Lean 形式化](昌吉回族自治州全域旅游促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益服务适用条件。鼓励志愿者在旅游高峰、节日或重点旅游服务场所开展公益服务。 -/
def visitorVolunteerService51 (volunteer importantHoliday peakSeason keyAttraction distributionCenter visitorCenter publicBenefitService : Bool) : Bool := volunteer && ((importantHoliday || peakSeason) || (keyAttraction || distributionCenter || visitorCenter)) && publicBenefitService
theorem visitorVolunteerService51Positive : visitorVolunteerService51 true false false false false true true = true := rfl
example : visitorVolunteerService51 true false false false false true true = true := rfl
example : visitorVolunteerService51 true false false false false false true = false := rfl
```

</details>

### [昌吉回族自治州全民参与公益活动条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5)

索引公布日 2017-06-15，施行日 2017-07-01。

> 第三条　本条例所称全民参与公益活动（以下简称公益活动）是指自然人、法人和其他组织自愿、无偿帮助他人和服务社会的下列行为：
> （一）扶贫、济困；
> （二）扶老、救孤、恤病、助残、优抚；
> （三）救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害；
> （四）促进民族团结进步及教育、科学、文化、卫生、体育等事业的发展；
> （五）防治污染和其他公害，保护和改善生态环境；
> （六）精神抚慰、情绪纾解、心理援助；
> （七）法治与社会公德宣传、法律援助、社区服刑人员及刑释解矫人员的安置帮教；
> （八）参与基层群众性自治组织维稳工作和矛盾纠纷化解；
> （九）其他公益活动。

[第 3 条 · 扶贫济困与环境保护两类公益行为 · 查看 Lean 形式化](昌吉回族自治州全民参与公益活动条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扶贫济困与环境保护两类公益行为。自然人、法人或其他组织自愿无偿从事扶贫济困或保护和改善生态环境，属于公益活动 -/
def publicBenefitActivityRule (eligibleActor voluntary uncompensated povertyRelief environmentalProtection : Bool) : Bool :=
  eligibleActor && voluntary && uncompensated && (povertyRelief || environmentalProtection)

theorem publicBenefitActivity (a b c d : Bool) : publicBenefitActivityRule a b false c d = false := by
  cases a <;> cases b <;> rfl

example : publicBenefitActivityRule true true true true false = true := by decide
example : publicBenefitActivityRule true true false true false = false := by decide
```

</details>

> 第二十一条　县级以上人民政府成立或者指定公益活动办事机构，乡镇、街道指定公益活动办事机构，各单位成立公益活动协调小组，公益活动办事机构和公益活动协调小组在各级精神文明建设指导机构的指导下开展工作。

[第 21 条 · 县级以上政府设置公益活动办事机构 · 查看 Lean 形式化](昌吉回族自治州全民参与公益活动条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府设置公益活动办事机构。县级以上人民政府成立或指定公益活动办事机构 -/
def establishPublicBenefitOfficeRule (established designated : Bool) : Bool :=
  established || designated

theorem establishPublicBenefitOffice (e : Bool) : establishPublicBenefitOfficeRule e true = true := by
  cases e <;> rfl

example : establishPublicBenefitOfficeRule false true = true := by decide
example : establishPublicBenefitOfficeRule false false = false := by decide
```

</details>

> 第三十一条　对借用公益活动名义进行营利性活动的单位和个人，由民政、公安、工商等部门依法予以查处。

[第 31 条 · 借公益活动名义营利 · 查看 Lean 形式化](昌吉回族自治州全民参与公益活动条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 借公益活动名义营利。借用公益活动名义开展营利活动的，由相关部门依法查处 -/
def investigateProfitMakingRule (usesPublicBenefitName forProfit : Bool) : Bool :=
  usesPublicBenefitName && forProfit

theorem investigateProfitMaking (a : Bool) : investigateProfitMakingRule a false = false := by
  cases a <;> rfl

example : investigateProfitMakingRule true true = true := by decide
example : investigateProfitMakingRule true false = false := by decide
```

</details>

### [昌吉回族自治州北庭故城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a)

索引公布日 2025-04-30，施行日 2025-05-01。

> 第十一条　北庭故城遗址保护管理机构应当在北庭故城遗址禁止拍摄的区域设立警示标志。
> 不得在禁止拍摄的区域进行拍照、拍摄短视频或者直播等活动。

[第 11 条 · 北庭故城遗址保护管理机构在禁止拍摄区域设置警示标志 · 查看 Lean 形式化](昌吉回族自治州北庭故城遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 北庭故城遗址保护管理机构在禁止拍摄区域设置警示标志。按区域是否禁止拍摄，检查该区域是否满足本条第一款的警示标志要求。 -/
def warningSignRequirementMet (photographyProhibited signPosted : Bool) : Bool :=
  !photographyProhibited || signPosted

theorem missing_warning_sign_violates_requirement :
    warningSignRequirementMet true false = false := by
  rfl

example : warningSignRequirementMet true true = true := by rfl
example : warningSignRequirementMet true false = false := by rfl
example : warningSignRequirementMet false false = true := by rfl
```

</details>

> 第十二条　吉木萨尔县人民政府应当定期发布北庭故城遗址鼓励类、限制类、禁止类的经营项目目录，引导北庭故城遗址建设控制地带外各类业态合理布局；对鼓励类经营项目给予相应的政策扶持和资金支持。

[第 12 条 · 鼓励类经营项目的政策扶持与资金支持 · 查看 Lean 形式化](昌吉回族自治州北庭故城遗址保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励类经营项目的政策扶持与资金支持。对已确定为鼓励类的经营项目，分别检查吉木萨尔县人民政府是否给予相应的政策扶持及资金支持。 -/
def projectSupportRequirementMet (encouraged policySupport fundingSupport : Bool) : Bool :=
  !encouraged || (policySupport && fundingSupport)

theorem encouraged_project_requires_both_forms_of_support (policySupport fundingSupport : Bool) :
    projectSupportRequirementMet true policySupport fundingSupport = true ↔
      policySupport = true ∧ fundingSupport = true := by
  cases policySupport <;> cases fundingSupport <;> decide

example : projectSupportRequirementMet true true true = true := by rfl
example : projectSupportRequirementMet true true false = false := by rfl
example : projectSupportRequirementMet true false true = false := by rfl
```

</details>

### [昌吉回族自治州地下水保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae)

索引公布日 2023-08-28，施行日 2023-09-01。

> 第四条　州、县（市）人民政府应当将地下水保护和管理纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。

[第 4 条 · 州、县（市）人民政府 · 查看 Lean 形式化](昌吉回族自治州地下水保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）人民政府。地下水保护和管理应纳入本级国民经济和社会发展规划，所需经费应列入本级财政预算 -/
def groundwaterPlanningCompliance (inLocalPlan inLocalBudget : Bool) : Prop :=
  inLocalPlan = true ∧ inLocalBudget = true

theorem groundwaterBudgetRequired (inLocalPlan inLocalBudget : Bool)
    (h : groundwaterPlanningCompliance inLocalPlan inLocalBudget) :
    inLocalBudget = true :=
  h.2

example : groundwaterPlanningCompliance true true := by
  unfold groundwaterPlanningCompliance
  decide

example : ¬ groundwaterPlanningCompliance true false := by
  unfold groundwaterPlanningCompliance
  decide
```

</details>

> 第十一条　县（市）人民政府水行政主管部门应当根据自治区地下水取水总量控制指标、地下水水位控制指标以及地下水需求量和用水结构，制定本行政区域内年度用水总量控制方案和地下水水位控制目标，经本级人民政府批准并报上一级人民政府水行政主管部门备案后组织实施。

[第 11 条 · 县（市）年度用水总量控制方案和地下水水位控制目标的实施前程序 · 查看 Lean 形式化](昌吉回族自治州地下水保护管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）年度用水总量控制方案和地下水水位控制目标的实施前程序。实施前须经本级人民政府批准并向上一级人民政府水行政主管部门备案 -/
def waterControlProcedureComplete (localApproval filedWithSuperiorWaterAuthority : Bool) : Prop :=
  localApproval = true ∧ filedWithSuperiorWaterAuthority = true

theorem approvedAndFiledBeforeImplementation (approval filing : Bool)
    (h : waterControlProcedureComplete approval filing) :
    approval = true ∧ filing = true :=
  h

example : waterControlProcedureComplete true true := by
  unfold waterControlProcedureComplete
  decide

example : ¬ waterControlProcedureComplete true false := by
  unfold waterControlProcedureComplete
  decide
```

</details>

### [昌吉回族自治州城乡人居环境绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff)

索引公布日 2019-12-20，施行日 2020-01-01。

> 第三条　城乡人居环境绿化事业坚持创新、协调、绿色、开放、共享的发展理念，实行以人为本、生态优先，因地制宜、统筹规划，科学栽植、加强管护的原则。

[第 3 条 · 城乡人居绿化原则 · 查看 Lean 形式化](昌吉回族自治州城乡人居环境绿化条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡人居绿化原则。以人为本生态优先、因地制宜统筹规划并科学栽植加强管护 -/
def residentialGreeningPlanningPrinciples (residentCentered ecologyPriority adaptsToLocalConditions comprehensivePlanning scientificPlanting strengthenedStewardship : Bool) : Bool :=
  residentCentered && ecologyPriority && adaptsToLocalConditions && comprehensivePlanning && scientificPlanting && strengthenedStewardship

theorem residentialGreeningPlanningPrinciplesBoundary :
    residentialGreeningPlanningPrinciples true true true true true true = true ∧ residentialGreeningPlanningPrinciples true true true true true false = false := by decide

example : residentialGreeningPlanningPrinciples true true true true true true = true := by decide
example : residentialGreeningPlanningPrinciples true true true true true false = false := by decide
```

</details>

> 第十七条　居住区配套绿化的初期建设由开发单位建设，居住区后期的绿化养护和管理由业主、物业服务企业或者受委托的其他服务机构负责。
> 居住区绿化以种植乔木和亚乔木为主，规划绿地中胸径不小于5cm的乔木，每亩不少于四十株。

[第 17 条 · 绿化初建及后期的责任分工 · 查看 Lean 形式化](昌吉回族自治州城乡人居环境绿化条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化初建及后期的责任分工。初建由开发单位负责，后期由业主、物业企业或受委托服务机构养护管理 -/
def residentialGreenCareAssignment (initialDevelopment developer laterMaintenance owner propertyServiceCompany entrustedProvider : Bool) : Bool :=
  (initialDevelopment && developer) || (laterMaintenance && (owner || propertyServiceCompany || entrustedProvider))

theorem residentialGreenCareAssignmentBoundary :
    residentialGreenCareAssignment true true true true true true = true ∧ residentialGreenCareAssignment true false false true true true = false := by decide

example : residentialGreenCareAssignment true true true true true true = true := by decide
example : residentialGreenCareAssignment true false false true true true = false := by decide
```

</details>

> 第二十二条　城市、乡镇、道路、村庄居民点、农田防护林绿化年配水纳入县（市）年度用水总量分配方案。绿化用水不低于二轮承包土地的用水定额。
> 城市、乡镇、村庄居民点绿化用水定额内水费，按二轮承包土地限额内水价执行。农田防护林、道路防护林等生态林灌溉用水水费采取先征后返，由财政适当予以补贴。

[第 22 条 · 绿化用水分配与收费类别 · 查看 Lean 形式化](昌吉回族自治州城乡人居环境绿化条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化用水分配与收费类别。规定用水列入县市年度分配，城镇居民点等定额内依承包土地限额价计费，生态林灌溉先征后返 -/
def greeningWaterBudgetAndFee (listedGreeningUse annualWaterAllocation coveredResidentialGreening withinQuota contractLandQuotaPrice ecologicalForestIrrigation levyThenRefund : Bool) : Bool :=
  (listedGreeningUse && annualWaterAllocation) || (coveredResidentialGreening && withinQuota && contractLandQuotaPrice) || (ecologicalForestIrrigation && levyThenRefund)

theorem greeningWaterBudgetAndFeeBoundary :
    greeningWaterBudgetAndFee true true true true true true true = true ∧ greeningWaterBudgetAndFee true false true true false true false = false := by decide

example : greeningWaterBudgetAndFee true true true true true true true = true := by decide
example : greeningWaterBudgetAndFee true false true true false true false = false := by decide
```

</details>

> 第二十七条　县（市）人民政府应当按照上一年度城乡人居环境绿化设施量和绿化养护定额，安排下一年度公共绿化的养护经费，养护经费应当专款专用。
> 县（市）人民政府应当根据行政村管护工作量，配备一到两名林木管护员。林木管护员由县（市）林业和草原主管部门管理，管护员工资从养护经费中列支。

[第 27 条 · 县（市）公共绿化养护经费与行政村管护员配备 · 查看 Lean 形式化](昌吉回族自治州城乡人居环境绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）公共绿化养护经费与行政村管护员配备。次年经费按上年设施量和养护定额安排，专款专用；按村管护工作量配备一至两人，工资从养护经费列支。 -/
def villageMaintenanceCompliant (usesPreviousYearFacilityCount usesMaintenanceQuota
    earmarked wagesFromMaintenanceFunds : Bool) (staffCount : Nat) : Prop :=
  usesPreviousYearFacilityCount = true ∧ usesMaintenanceQuota = true ∧
    earmarked = true ∧ wagesFromMaintenanceFunds = true ∧ 1 ≤ staffCount ∧ staffCount ≤ 2

theorem staffingCannotExceedTwo (staffCount : Nat)
    (h : villageMaintenanceCompliant true true true true staffCount) : staffCount ≤ 2 :=
  h.2.2.2.2.2

example : villageMaintenanceCompliant true true true true 2 := by unfold villageMaintenanceCompliant; decide
example : ¬ villageMaintenanceCompliant true true true true 3 := by unfold villageMaintenanceCompliant; decide
```

</details>

> 第三十条　农牧民在房前屋后、庭院内、自留地种植的林木和在其承包耕地上种植的用材林归农牧民所有，林木的采伐不需办理相关批准手续。

[第 30 条 · 农牧民林木所有权及采伐手续 · 查看 Lean 形式化](昌吉回族自治州城乡人居环境绿化条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农牧民林木所有权及采伐手续。农牧民在列明房屋周边自留地种植林木或在承包耕地种的用材林归该农牧民所有，采伐不需相关批准 -/
def personalTreeOwnershipAndLogging (farmerOrHerder plantedAtListedHomeLocation plantedTimberInOwnContractedLand : Bool) : Bool :=
  farmerOrHerder && (plantedAtListedHomeLocation || plantedTimberInOwnContractedLand)

theorem personalTreeOwnershipAndLoggingBoundary :
    personalTreeOwnershipAndLogging true true true = true ∧ personalTreeOwnershipAndLogging false true true = false := by decide

example : personalTreeOwnershipAndLogging true true true = true := by decide
example : personalTreeOwnershipAndLogging false true true = false := by decide
```

</details>

> 第三十二条　任何单位和个人不得擅自占用城市绿地。
> 临时占用城市绿地的期限不得超过一年。因特殊原因确需继续临时占用绿地的，应当提前一个月办理延长临时占用绿地的审批手续，延长时间不得超过一年。占用期满后，应当按照规定期限恢复绿化原状。

[第 32 条 · 通常情形下城市绿地临时占用及其延长 · 查看 Lean 形式化](昌吉回族自治州城乡人居环境绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常情形下城市绿地临时占用及其延长。初次临时占用最长一年；延长须有特殊原因且确需继续，提前一个月办理审批手续，延长最长一年。 -/
def temporaryGreenSpaceExtensionCompliant (specialReason continuedNeed
    filedAtLeastOneMonthBefore : Bool) (initialMonths extendedMonths : Nat) : Prop :=
  specialReason = true ∧ continuedNeed = true ∧ filedAtLeastOneMonthBefore = true ∧
    initialMonths ≤ 12 ∧ extendedMonths ≤ 12

theorem extensionOverOneYearFails (initialMonths extendedMonths : Nat)
    (h : 12 < extendedMonths) :
    ¬ temporaryGreenSpaceExtensionCompliant true true true initialMonths extendedMonths := by
  intro compliant
  exact (Nat.not_le_of_lt h) compliant.2.2.2.2

example : temporaryGreenSpaceExtensionCompliant true true true 12 12 := by unfold temporaryGreenSpaceExtensionCompliant; decide
example : ¬ temporaryGreenSpaceExtensionCompliant true true false 6 3 := by unfold temporaryGreenSpaceExtensionCompliant; decide
```

</details>

> 第三十三条　林地承包经营权人或者林木所有权人可以对其林地承包经营权和林木所有权，依法进行流转经营或者出资合作。

[第 33 条 · 林地经营权及林木所有权流转合作 · 查看 Lean 形式化](昌吉回族自治州城乡人居环境绿化条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林地经营权及林木所有权流转合作。合法权利人可依法流转经营或出资合作 -/
def forestRightsBusinessTransfer (forestLandContractOperationHolder treeOwner lawful businessTransfer capitalCooperation : Bool) : Bool :=
  (forestLandContractOperationHolder || treeOwner) && lawful && (businessTransfer || capitalCooperation)

theorem forestRightsBusinessTransferBoundary :
    forestRightsBusinessTransfer true true true true true = true ∧ forestRightsBusinessTransfer true true false true true = false := by decide

example : forestRightsBusinessTransfer true true true true true = true := by decide
example : forestRightsBusinessTransfer true true false true true = false := by decide
```

</details>

### [昌吉回族自治州城乡容貌和环境卫生治理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a)

索引公布日 2023-06-27，施行日 2023-07-01。

> 第三条　城乡容貌和环境卫生治理工作实行党委领导、政府主导、分级负责、属地管理、公众参与、社会监督的原则。

[第 3 条 · 城乡容貌与卫生治理原则 · 查看 Lean 形式化](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡容貌与卫生治理原则。党委领导政府主导、分级负责属地管理、公众参与社会监督 -/
def urbanRuralSanitationGovernance (partyLeadership governmentLed tieredResponsibility territorialManagement publicParticipation socialSupervision : Bool) : Bool :=
  partyLeadership && governmentLed && tieredResponsibility && territorialManagement && publicParticipation && socialSupervision

theorem urbanRuralSanitationGovernanceBoundary :
    urbanRuralSanitationGovernance true true true true true true = true ∧ urbanRuralSanitationGovernance true true true true true false = false := by decide

example : urbanRuralSanitationGovernance true true true true true true = true := by decide
example : urbanRuralSanitationGovernance true true true true true false = false := by decide
```

</details>

> 第十一条　道路两旁或者公共场所设置的体育锻炼器械、雕塑、街景小品等设施，由管理维护单位保持整洁美观，确保使用安全。

[第 11 条 · 道路两旁及公共场所设施养护义务 · 查看 Lean 形式化](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路两旁及公共场所设施养护义务。所列公共设施的管理维护单位保持整洁美观及使用安全 -/
def publicFacilityMaintenanceDuty (roadside publicPlace listedFacility managementMaintenanceUnit cleanlinessAndSafety : Bool) : Bool :=
  (roadside || publicPlace) && listedFacility && managementMaintenanceUnit && cleanlinessAndSafety

theorem publicFacilityMaintenanceDutyBoundary :
    publicFacilityMaintenanceDuty true true true true true = true ∧ publicFacilityMaintenanceDuty true true true true false = false := by decide

example : publicFacilityMaintenanceDuty true true true true true = true := by decide
example : publicFacilityMaintenanceDuty true true true true false = false := by decide
```

</details>

> 第三十七条　县（市）城乡容貌和环境卫生主管部门和其他有关主管部门、乡（镇）人民政府、街道办事处应当建立城乡容貌和环境卫生投诉处理机制，设立并公布举报信箱、投诉电话和其他联系方式，及时查处影响城乡容貌和环境卫生的行为。
> 对损害城乡容貌和环境卫生行为的投诉，自受理投诉之日起三十个工作日内将处理意见答复投诉人。

[第 37 条 · 第二款规定的投诉处理意见答复 · 查看 Lean 形式化](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规定的投诉处理意见答复。对损害城乡容貌和环境卫生行为的投诉，受理后应在三十个工作日内将处理意见答复投诉人。 -/
def complaintReplyMet (sentOpinionToComplainant : Bool) (workingDaysAfterAcceptance : Nat) :
    Prop :=
  sentOpinionToComplainant = true ∧ workingDaysAfterAcceptance ≤ 30

theorem complaintReplyWithinThirtyWorkingDays {sent : Bool} {days : Nat}
    (h : complaintReplyMet sent days) : days ≤ 30 :=
  h.2

example : complaintReplyMet true 30 := by unfold complaintReplyMet; decide

example : ¬ complaintReplyMet true 31 := by unfold complaintReplyMet; decide
```

</details>

> 第四十条　违反本条例第十五条第三款规定的，由城乡容貌和环境卫生主管部门或者其委托的组织责令改正；拒不改正的，处以两百元以上五百元以下罚款。

[第 40 条 · 违反第十五条第三款且拒不改正的罚款 · 查看 Lean 形式化](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十五条第三款且拒不改正的罚款。违反第十五条第三款规定的，先责令改正；拒不改正的，罚款二百元至五百元，含上下限。 -/
def marketFineApplicable
    (violatesMarketRule orderedToCorrect refusesCorrection : Bool) (yuan : Nat) : Prop :=
  violatesMarketRule = true ∧ orderedToCorrect = true ∧ refusesCorrection = true ∧
    200 ≤ yuan ∧ yuan ≤ 500

theorem marketFineRequiresRefusalAfterOrder {violation order refusal : Bool} {yuan : Nat}
    (h : marketFineApplicable violation order refusal yuan) :
    order = true ∧ refusal = true :=
  ⟨h.2.1, h.2.2.1⟩

example : marketFineApplicable true true true 200 := by unfold marketFineApplicable; decide

example : ¬ marketFineApplicable true true false 500 := by unfold marketFineApplicable; decide

example : ¬ marketFineApplicable true true true 501 := by unfold marketFineApplicable; decide
```

</details>

### [昌吉回族自治州城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e)

国家库快照版本 4028abcc6127779301612826db9c697e。

> 第一条　为科学制定城乡规划，加强城乡规划管理，保障城乡规划的有效实施，根据《中华人民共和国城乡规划法》、《新疆维吾尔自治区实施\<中华人民共和国城乡规划法\>办法》及其他有关法律法规，结合自治州实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](昌吉回族自治州城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规划制定、管理与实施保障为立法目的 -/
def planningPurposesRule (formulation management implementation : Bool) : Bool :=
  formulation && management && implementation

theorem planningPurposes (a b : Bool) : planningPurposesRule a b false = false := by
  cases a <;> cases b <;> rfl

example : planningPurposesRule true true true = true := by decide
example : planningPurposesRule true true false = false := by decide
```

</details>

> 第二条　自治州行政区域内的城市、镇、乡、村和城乡规划区以外居民聚居的特定区域，制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
> 本条例所称城乡规划区以外居民聚居的特定区域（以下简称特定区域）包括边境口岸、工业园、农业园、矿区、农场、林场和牧场等独立场区。

[第 2 条 · 建设活动适用范围 · 查看 Lean 形式化](昌吉回族自治州城乡规划条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设活动适用范围。自治州行政区域内，规划区内建设活动适用条例 -/
def planningAppliesRule (inPrefecture inPlanningArea construction : Bool) : Bool :=
  inPrefecture && inPlanningArea && construction

theorem planningApplies : planningAppliesRule true true true = true := by
  rfl

example : planningAppliesRule true true true = true := by decide
example : planningAppliesRule true false true = false := by decide
```

</details>

> 第五条　自治州、县（市）人民政府城乡规划委员会研究和审议城乡规划工作中的重大事项，为本级人民政府制定和实施城乡规划提供决策依据。

[第 5 条 · 重大规划事项 · 查看 Lean 形式化](昌吉回族自治州城乡规划条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大规划事项。州、县市城乡规划委员会研究审议规划重大事项 -/
def committeeReviewRule (planningWork majorMatter : Bool) : Bool :=
  planningWork && majorMatter

theorem committeeReview : committeeReviewRule true true = true := by
  rfl

example : committeeReviewRule true true = true := by decide
example : committeeReviewRule true false = false := by decide
```

</details>

> 第三十条　有下列情形之一的，城乡规划主管部门不得做出建设工程规划许可：
> （一）擅自改变城乡规划用地性质的；
> （二）建筑间距不符合规定标准的；
> （三）压占城市主干管线的；
> （四）影响军事设施安全的；
> （五）影响航空安全和破坏测量标志的；
> （六）占用行洪通道，影响河道综合治理的；
> （七）影响气象探测环境的；
> （八）在县（市）人民政府确定并公告的整体搬迁或者改造的城中村内申请建设的；
> （九）公共建筑及居住区不能满足规划条件要求设置停车泊位的；
> （十）绿化指标未达到规划条件的；
> （十一）毁坏历史文物和近代具有保护价值的建筑物、构筑物和古树名木的；
> （十二）侵占有林地的；
> （十三）其他不符合法律法规规定和城乡规划标准、技术规范的。

[第 30 条 · 停车泊位与绿化两项禁止许可情形 · 查看 Lean 形式化](昌吉回族自治州城乡规划条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车泊位与绿化两项禁止许可情形。公共建筑或居住区泊位不满足规划条件，或绿化指标不满足规划条件时不得许可 -/
def denyPlanningPermitRule (publicOrResidential insufficientParking insufficientGreenery : Bool) : Bool :=
  (publicOrResidential && insufficientParking) || insufficientGreenery

theorem denyPlanningPermit (a b : Bool) : denyPlanningPermitRule a b true = true := by
  cases a <;> cases b <;> rfl

example : denyPlanningPermitRule true true false = true := by decide
example : denyPlanningPermitRule false true false = false := by decide
```

</details>

> 第四十六条　未取得建设工程规划许可证，在城市和县人民政府所在地镇规划区内进行建设，有下列情形之一的，由县（市）人民政府城乡规划主管部门责令停止建设并限期拆除；不停止建设和逾期不拆除的，县（市）人民政府可以责成有关部门查封施工现场并强制拆除；拆除所需费用由违法建设单位或者个人承担。不能拆除的，没收实物或者违法收入，可以并处违法建设工程的单项工程总造价10%以下的罚款：
> （一）在县（市）人民政府确定并公告的整体搬迁或者改造的城中村内违法修建的各类建筑物、构筑物；
> （二）在居住小区内私搭乱建、侵占公共空间的；
> （三）在城市道路两侧搭建建筑物、构筑物的；
> （四）在沿街两侧或者公共地带、绿地放置电话亭、书报亭和其他构筑物的。

[第 46 条 · 居住小区侵占公共空间情形 · 查看 Lean 形式化](昌吉回族自治州城乡规划条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住小区侵占公共空间情形。适用地域内无许可证并在居住小区私搭乱建侵占公共空间的，责令停止并限期拆除 -/
def orderStopAndDismantleRule (inCoveredArea hasPermit unauthorizedEncroachment : Bool) : Bool :=
  inCoveredArea && !hasPermit && unauthorizedEncroachment

theorem orderStopAndDismantle (a b : Bool) : orderStopAndDismantleRule a true b = false := by
  cases a <;> cases b <;> rfl

example : orderStopAndDismantleRule true false true = true := by decide
example : orderStopAndDismantleRule true true true = false := by decide
```

</details>

> 第四十七条　未按照建设工程规划许可证的规定进行建设，有下列情形之一的，由县级以上地方人民政府城乡规划主管部门责令停止建设；采取改正措施能够消除对规划实施的影响的，限期改正，并处建设工程造价5%以上10%以下的罚款；无法采取改正措施消除影响的，限期拆除；不能拆除的，没收实物或者违法收入，可以并处建设工程造价10%以下的罚款：
> （一）超越道路红线的；
> （二）侵占现有或规划确定的城市公共绿地、城市广场、体育场地、城市基础设施、城市公共事业用地的；
> （三）占压城市主干管线的；
> （四）影响城市消防、防洪、抗震的；
> （五）严重妨碍国防设施、测量标志、文物保护的；
> （六）侵害规划确定的微波通道、通信、机场净空、高压供电走廊的；
> （七）与规划确定的使用性质不符，通过整改仍不能达到规划要求的;
> （八）临时性建（构）筑物逾期不拆除的。

[第 47 条 · 超越道路红线且能消除规划影响的处罚程序 · 查看 Lean 形式化](昌吉回族自治州城乡规划条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超越道路红线且能消除规划影响的处罚程序。未按许可建设且超越道路红线，能改正消除影响的，应限期改正并处罚款 -/
def correctBeyondRoadLineRule (violatesPermit beyondRoadLine impactRemovable : Bool) : Bool :=
  violatesPermit && beyondRoadLine && impactRemovable

theorem correctBeyondRoadLine (a b : Bool) : correctBeyondRoadLineRule a b false = false := by
  cases a <;> cases b <;> rfl

example : correctBeyondRoadLineRule true true true = true := by decide
example : correctBeyondRoadLineRule true true false = false := by decide
```

</details>

> 第五十二条　施工单位对未取得建设工程规划许可证的项目进行建设或者未按照建设工程规划许可证的规定进行建设的，在收到城乡规划主管部门责令停止违法建设行为的通知后继续施工的，由项目所在地城乡规划主管部门处施工合同约定价格1%以上3%以下的罚款。

[第 52 条 · 收到责令停止通知后继续施工 · 查看 Lean 形式化](昌吉回族自治州城乡规划条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到责令停止通知后继续施工。无证或违反许可证建设且收到责令停止通知后继续施工的，适用本条罚款 -/
def contractorFineRule (unpermitted permitViolation notified continued : Bool) : Bool :=
  (unpermitted || permitViolation) && notified && continued

theorem contractorFine (a b c : Bool) : contractorFineRule a b false c = false := by
  cases a <;> cases b <;> cases c <;> rfl

example : contractorFineRule false true true true = true := by decide
example : contractorFineRule true false false true = false := by decide
```

</details>

> 第五十四条　违反本条例规定，案情复杂、跨县（市）行政区域、行政处罚额度较大或者在自治州区域内影响较大的违法行为，由自治州人民政府城乡规划主管部门予以查处。

[第 54 条 · 州规划主管部门查处 · 查看 Lean 形式化](昌吉回族自治州城乡规划条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州规划主管部门查处。违反本条例且案情复杂、跨县市、处罚额度较大或在州内影响较大的，由州规划主管部门查处 -/
def prefectureEnforcementRule (violation complex crossCounty largePenalty substantialImpact : Bool) : Bool :=
  violation && (complex || crossCounty || largePenalty || substantialImpact)

theorem prefectureEnforcement (a b c : Bool) : prefectureEnforcementRule true a true b c = true := by
  cases a <;> rfl

example : prefectureEnforcementRule true false true false false = true := by decide
example : prefectureEnforcementRule true false false false false = false := by decide
```

</details>

### [昌吉回族自治州天山天池风景名胜区保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305)

索引公布日 2026-08-31，施行日 2026-09-01。

> 第三条　天山天池风景名胜区的范围为国家批准的《天山天池风景名胜区总体规划》所确定的区域。

[第 3 条 · 景区范围 · 查看 Lean 形式化](昌吉回族自治州天山天池风景名胜区保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区范围。景区范围由国家批准的总体规划确定 -/
def scenicBoundaryRule (nationallyApproved withinPlan : Bool) : Bool :=
  nationallyApproved && withinPlan

theorem scenicBoundary (a : Bool) : scenicBoundaryRule false a = false := by
  rfl

example : scenicBoundaryRule true true = true := by decide
example : scenicBoundaryRule false true = false := by decide
```

</details>

> 第十六条　天池管委会应当依法加强对天山天池风景名胜区内的森林资源管理，做好绿化封育、护林防火、森林病虫害防治、水资源管理、水土保持、地质灾害防治工作。

[第 16 条 · 森林资源管理中的绿化封育和水土保持 · 查看 Lean 形式化](昌吉回族自治州天山天池风景名胜区保护管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林资源管理中的绿化封育和水土保持。天池管委会应依法做好绿化封育和水土保持 -/
def forestConservationRule (revegetation soilAndWaterConservation : Bool) : Bool :=
  revegetation && soilAndWaterConservation

theorem forestConservation : forestConservationRule true false = false := by
  rfl

example : forestConservationRule true true = true := by decide
example : forestConservationRule true false = false := by decide
```

</details>

> 第二十六条　阜康市人民政府、天池管委会应当加强对天山天池风景名胜区公共卫生和食品安全的监督管理，设置必要的卫生医疗、检测检疫等服务设施，保障天山天池风景名胜区内公共卫生和食品安全。
> 天池管委会应当加强监督管理，保障天山天池风景名胜区内的污水、建筑和生活垃圾等及时清运处理，保持天山天池风景名胜区良好的生态环境。

[第 26 条 · 污水和垃圾及时清运处理 · 查看 Lean 形式化](昌吉回族自治州天山天池风景名胜区保护管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污水和垃圾及时清运处理。天池管委会应加强监督管理，保障污水、建筑垃圾和生活垃圾及时清运处理 -/
def scenicWasteManagementRule (sewageTimely constructionWasteTimely householdWasteTimely : Bool) : Bool :=
  sewageTimely && constructionWasteTimely && householdWasteTimely

theorem scenicWasteManagement (a b : Bool) : scenicWasteManagementRule a b false = false := by
  cases a <;> cases b <;> rfl

example : scenicWasteManagementRule true true true = true := by decide
example : scenicWasteManagementRule true true false = false := by decide
```

</details>

### [昌吉回族自治州居住区公共服务配套设施建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181994cc0a101994cdd545d0091)

索引公布日 2025-09-01，施行日 2025-09-01。

> 第一条　为了规范居住区公共服务配套设施建设管理，改善居住环境，根据《中华人民共和国城乡规划法》等法律、法规，结合自治州实际，制定本条例。

[第 1 条 · 立法目的和依据 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的和依据。依法规范居住区配套设施建设管理并改善居住环境 -/
def residentialServicesLegislativePurpose (regulatesServiceFacilityDevelopment improvesResidentialEnvironment underPlanningLaw : Bool) : Bool :=
  regulatesServiceFacilityDevelopment && improvesResidentialEnvironment && underPlanningLaw

theorem residentialServicesLegislativePurposeBoundary :
    residentialServicesLegislativePurpose true true true = true ∧ residentialServicesLegislativePurpose true true false = false := by decide

example : residentialServicesLegislativePurpose true true true = true := by decide
example : residentialServicesLegislativePurpose true true false = false := by decide
```

</details>

> 第二条　自治州行政区域内县（市）中心城区居住区公共服务配套设施的规划、建设、移交和监督管理活动，适用本条例。

[第 2 条 · 适用地域设施及事项 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用地域设施及事项。州内县市中心城区居住区配套设施规划建设移交和监管适用条例 -/
def residentialServiceRegulationScope (withinPrefecture countyCityCentralUrbanArea residentialServiceFacility planning construction transfer supervision : Bool) : Bool :=
  withinPrefecture && countyCityCentralUrbanArea && residentialServiceFacility && (planning || construction || transfer || supervision)

theorem residentialServiceRegulationScopeBoundary :
    residentialServiceRegulationScope true true true true true true true = true ∧ residentialServiceRegulationScope true true false true true true true = false := by decide

example : residentialServiceRegulationScope true true true true true true true = true := by decide
example : residentialServiceRegulationScope true true false true true true true = false := by decide
```

</details>

> 第三条　本条例所称居住区，是指县（市）中心城区居民生活和城市治理的基本单元，包括新建居住区和既有居住区。
> 本条例所称居住区公共服务配套设施，是指居民步行5分钟至10分钟范围内，与居住人口规模或者住宅建筑面积规模相匹配，能满足居民基本生活需求的配套设施，主要包括：教育设施、养老设施、文化设施、体育设施、卫生健康设施、社区服务设施、商业服务设施、物业管理与服务设施、停车及充电设施、通讯设施、无障碍设施以及其他配套设施。

[第 3 条 · 配套设施步行服务范围与规模需求 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套设施步行服务范围与规模需求。配套设施步行五至十分钟、规模匹配居住人口或住宅建筑面积并满足基本生活需要 -/
def residentialServiceFacilityDefinition (atLeastFiveMinutes atMostTenMinutes matchesPopulation matchesFloorArea meetsBasicNeeds : Bool) : Bool :=
  atLeastFiveMinutes && atMostTenMinutes && (matchesPopulation || matchesFloorArea) && meetsBasicNeeds

theorem residentialServiceFacilityDefinitionBoundary :
    residentialServiceFacilityDefinition true true true true true = true ∧ residentialServiceFacilityDefinition true true true true false = false := by decide

example : residentialServiceFacilityDefinition true true true true true = true := by decide
example : residentialServiceFacilityDefinition true true true true false = false := by decide
```

</details>

> 第四条　居住区公共服务配套设施的配置应当符合国土空间规划，遵循以人为本、因地制宜、合理布局、节能省地的原则。

[第 4 条 · 设施配置原则 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施配置原则。符合国土空间规划，以人为本因地制宜布局合理节能省地 -/
def residentialFacilityPlanningPrinciples (agreesWithSpatialPlan residentCentered locallyAdapted reasonableLayout energyAndLandEfficient : Bool) : Bool :=
  agreesWithSpatialPlan && residentCentered && locallyAdapted && reasonableLayout && energyAndLandEfficient

theorem residentialFacilityPlanningPrinciplesBoundary :
    residentialFacilityPlanningPrinciples true true true true true = true ∧ residentialFacilityPlanningPrinciples true true true true false = false := by decide

example : residentialFacilityPlanningPrinciples true true true true true = true := by decide
example : residentialFacilityPlanningPrinciples true true true true false = false := by decide
```

</details>

> 第五条　州、县（市）人民政府应当加强对居住区公共服务配套设施规划、建设、移交和监督管理工作的领导，建立统筹、高效、协调的工作机制和资金投入保障机制，决策重大事项、解决突出问题。
> 乡（镇）人民政府、街道办事处承担本辖区内居住区公共服务配套设施的接收以及管理等相关工作。

[第 5 条 · 基层政府及街道接收管理职责 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层政府及街道接收管理职责。乡镇政府和街道承担本辖区设施接收及管理相关工作 -/
def residentialFacilityAcceptanceAuthority (townshipGovernmentOrStreetOffice localJurisdiction acceptance management : Bool) : Bool :=
  townshipGovernmentOrStreetOffice && localJurisdiction && (acceptance || management)

theorem residentialFacilityAcceptanceAuthorityBoundary :
    residentialFacilityAcceptanceAuthority true true true true = true ∧ residentialFacilityAcceptanceAuthority true false true true = false := by decide

example : residentialFacilityAcceptanceAuthority true true true true = true := by decide
example : residentialFacilityAcceptanceAuthority true false true true = false := by decide
```

</details>

> 第六条　州、县（市）住房和城乡建设部门会同自然资源部门对本行政区域内的居住区公共服务配套设施建设活动实施统一监督管理。
> 发展和改革、财政、教育、民政、文化和旅游、卫生健康、市场监管、商务、工业和信息化等部门，按照各自职责负责居住区公共服务配套设施建设管理的相关工作。

[第 6 条 · 住建和自然资源部门共同监督 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住建和自然资源部门共同监督。州县市住建部门会同自然资源部门统一监督辖区内建设活动 -/
def jointResidentialConstructionSupervision (prefectureCountyHousingDepartment joinedNaturalResourcesDepartment withinJurisdiction constructionSupervision : Bool) : Bool :=
  prefectureCountyHousingDepartment && joinedNaturalResourcesDepartment && withinJurisdiction && constructionSupervision

theorem jointResidentialConstructionSupervisionBoundary :
    jointResidentialConstructionSupervision true true true true = true ∧ jointResidentialConstructionSupervision true true true false = false := by decide

example : jointResidentialConstructionSupervision true true true true = true := by decide
example : jointResidentialConstructionSupervision true true true false = false := by decide
```

</details>

> 第七条　居住区公共服务配套设施按照下列规定确定投资建设主体：
> （一）符合划拨用地条件的居住区公共服务配套设施，由政府或者政府相关部门投资建设，鼓励社会资本参与投资建设，法律、法规另有规定的，从其规定。
> （二）符合出让用地条件的居住区公共服务配套设施，按照国家和自治区有关规定进行投资建设。

[第 7 条 · 划拨用地的投资建设主体 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划拨用地的投资建设主体。符合划拨用地条件由政府或政府有关部门投资建设，法律法规另有规定的从其规定 -/
def publicInvestmentOnAllocatedLand (residentialServiceFacility allocationEligibility otherLegalProvision governmentInvestor governmentDepartmentInvestor : Bool) : Bool :=
  residentialServiceFacility && allocationEligibility && !otherLegalProvision && (governmentInvestor || governmentDepartmentInvestor)

theorem publicInvestmentOnAllocatedLandBoundary :
    publicInvestmentOnAllocatedLand true true false true true = true ∧ publicInvestmentOnAllocatedLand true true true true true = false := by decide

example : publicInvestmentOnAllocatedLand true true false true true = true := by decide
example : publicInvestmentOnAllocatedLand true true true true true = false := by decide
```

</details>

> 第八条　住房和城乡建设、教育、工业和信息化、民政、商务、文化和旅游、卫生健康等部门编制的有关专项规划应当按照国家和自治区有关规定统筹居住区公共服务配套设施内容，经依法批准后实施。相关专项规划应当遵循国土空间总体规划，不得违反总体规划强制性内容，其主要内容纳入详细规划。
> 县（市）自然资源部门编制国土空间详细规划时，应当载明居住区公共服务配套设施的具体地块、建设类型、规模和控制要求，并征求有关部门和所在行政区域乡（镇）人民政府、街道办事处的意见。
> 县（市）自然资源部门在出让或者划拨国有土地使用权前应当依据国土空间详细规划提出规划条件，规划条件应当具有居住区公共服务配套设施的配建类型、建设规模、设置要求等内容，并在土地出让合同或者土地划拨审批文件中载明。
> 建设单位不得擅自变更已确定的规划条件。确需变更的，应当依法向县（市）自然资源部门提出申请。

[第 8 条 · 建设单位规划条件变更程序 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位规划条件变更程序。建设单位不得擅自变更规划条件，确需变更依法申请县市自然资源部门 -/
def planningConditionChangeApplication (constructionEntity establishedPlanningCondition amendmentNeeded lawfulApplicationToCountyNaturalResources : Bool) : Bool :=
  constructionEntity && establishedPlanningCondition && amendmentNeeded && lawfulApplicationToCountyNaturalResources

theorem planningConditionChangeApplicationBoundary :
    planningConditionChangeApplication true true true true = true ∧ planningConditionChangeApplication true true true false = false := by decide

example : planningConditionChangeApplication true true true true = true := by decide
example : planningConditionChangeApplication true true true false = false := by decide
```

</details>

> 第九条　建设单位在签订国有建设用地使用权出让合同时，或者取得国有建设用地划拨决定书后，应当与县（市）有关部门或者本辖区乡（镇）人民政府、街道办事处签订居住区公共服务配套设施配建协议，明确建设内容、建设标准、开（竣）工期限、产权归属、移交方式以及时间、保修责任、违约责任等。
> 县（市）自然资源部门审查修建性详细规划和建设工程设计方案时，应当对居住区公共服务配套设施的内容是否符合规划条件进行审核，与配建协议一并征求有关部门意见。
> 建设单位不得擅自变更配建协议的内容。确需变更的，应当取得签订协议部门的同意，并签订变更协议。

[第 9 条 · 配建协议的变更条件 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配建协议的变更条件。建设单位确需变更配建协议时取得原签订部门同意并签变更协议 -/
def ancillaryAgreementChangeProcedure (constructionEntity necessaryAgreementAmendment originalAgencyConsent signedAmendment : Bool) : Bool :=
  constructionEntity && necessaryAgreementAmendment && originalAgencyConsent && signedAmendment

theorem ancillaryAgreementChangeProcedureBoundary :
    ancillaryAgreementChangeProcedure true true true true = true ∧ ancillaryAgreementChangeProcedure true true true false = false := by decide

example : ancillaryAgreementChangeProcedure true true true true = true := by decide
example : ancillaryAgreementChangeProcedure true true true false = false := by decide
```

</details>

> 第十条　产权属于政府的居住区公共服务配套设施，建成后移交给有关部门或者乡（镇）人民政府、街道办事处，统一登记造册，实施编号管理；产权不属于政府的居住区公共服务配套设施，由建设单位建成后，按照规划确定的使用功能进行使用和经营管理，有关部门应当加强日常指导和监督管理。
> 鼓励社会资本参与居住区公共服务配套设施运营。

[第 10 条 · 政府产权设施的移交编号 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府产权设施的移交编号。政府产权设施建成后向有关部门乡镇政府或街道移交，并统一登记编号 -/
def governmentFacilityTransfer (governmentTitle facilityCompleted transferToEligibleAuthority commonRegistryAndNumber : Bool) : Bool :=
  governmentTitle && facilityCompleted && transferToEligibleAuthority && commonRegistryAndNumber

theorem governmentFacilityTransferBoundary :
    governmentFacilityTransfer true true true true = true ∧ governmentFacilityTransfer true true true false = false := by decide

example : governmentFacilityTransfer true true true true = true := by decide
example : governmentFacilityTransfer true true true false = false := by decide
```

</details>

> 第十一条　县（市）人民政府制定并向社会公布居住区公共服务配套设施移交标准，对移交方式、接收单位、主管部门、产权归属以及使用管理等进行规范指引。
> 接收单位应当按照移交标准和配建协议接收，不得提高或者降低标准，不得改变使用功能。确需改变使用功能的，按照国家和自治区有关规定办理。

[第 11 条 · 接收标准及使用功能 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接收标准及使用功能。依移交标准和协议接收，不得提高或降低标准，也不得擅改使用功能 -/
def facilityReceptionStandard (receivingEntity compliesWithTransferStandard compliesWithAgreement changesFunction followedExceptionProcedure : Bool) : Bool :=
  receivingEntity && compliesWithTransferStandard && compliesWithAgreement && (!changesFunction || followedExceptionProcedure)

theorem facilityReceptionStandardBoundary :
    facilityReceptionStandard true true true true true = true ∧ facilityReceptionStandard true true true true false = false := by decide

example : facilityReceptionStandard true true true true true = true := by decide
example : facilityReceptionStandard true true true true false = false := by decide
```

</details>

> 第十二条　新建居住区公共服务配套设施应当按照规划条件、配建协议以及相关技术标准实施建设，并遵循下列规定：
> （一）规模较小的居住区，应当科学评估周边既有公共服务配套设施的状况后合理配建；
> （二）规模较大的居住区，应当合理划分若干区块单元，按照建设标准配建。
> 新建居住区公共服务配套设施应当与居住区建设项目同步规划、同步建设、同步验收、同步交付使用。

[第 12 条 · 新建项目配套设施四同步 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L225)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建项目配套设施四同步。新建居住区配套设施与主体建设项目同步规划、建设、验收及交付 -/
def synchronizedNewResidentialFacilities (newResidentialArea coordinatedPlanning coordinatedConstruction coordinatedAcceptance coordinatedDelivery : Bool) : Bool :=
  newResidentialArea && coordinatedPlanning && coordinatedConstruction && coordinatedAcceptance && coordinatedDelivery

theorem synchronizedNewResidentialFacilitiesBoundary :
    synchronizedNewResidentialFacilities true true true true true = true ∧ synchronizedNewResidentialFacilities true true true true false = false := by decide

example : synchronizedNewResidentialFacilities true true true true true = true := by decide
example : synchronizedNewResidentialFacilities true true true true false = false := by decide
```

</details>

> 第十三条　县（市）人民政府应当合理划定、公布既有居住区公共服务配套设施建设实施范围，优先对养老、托育、助餐、停车、电动自行车以及电动汽车充电设施等居住区公共服务配套设施进行补建或者改造。
> 县（市）人民政府在划定居住区公共服务配套设施建设实施范围时可以通过居民会议、问卷调查等方式，收集、听取居民意见。

[第 13 条 · 既有居住区补建改造和优先顺序 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L242)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有居住区补建改造和优先顺序。县市政府划定公布既有建设实施范围并优先补建改造所列设施 -/
def existingAreaServiceUpgradePriority (countyOrCityGovernment existingResidentialArea implementationAreaAnnounced prioritizesListedFacilities : Bool) : Bool :=
  countyOrCityGovernment && existingResidentialArea && implementationAreaAnnounced && prioritizesListedFacilities

theorem existingAreaServiceUpgradePriorityBoundary :
    existingAreaServiceUpgradePriority true true true true = true ∧ existingAreaServiceUpgradePriority true true true false = false := by decide

example : existingAreaServiceUpgradePriority true true true true = true := by decide
example : existingAreaServiceUpgradePriority true true true false = false := by decide
```

</details>

> 第十四条　县（市）人民政府可以采取补建、购置、置换、租赁、改造等方式完善既有居住区公共服务配套设施，将符合相关配套设施建设条件的闲置空间资源，优先转型为居住区公共服务配套设施。

[第 14 条 · 利用闲置空间完善设施 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L257)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用闲置空间完善设施。县市政府可按条示方式完善设施，符合条件的闲置空间优先转型 -/
def idleSpaceConversionPriority (countyOrCityGovernment existingResidentialArea idleSpace eligibleForFacilityConstruction : Bool) : Bool :=
  countyOrCityGovernment && existingResidentialArea && idleSpace && eligibleForFacilityConstruction

theorem idleSpaceConversionPriorityBoundary :
    idleSpaceConversionPriority true true true true = true ∧ idleSpaceConversionPriority true true true false = false := by decide

example : idleSpaceConversionPriority true true true true = true := by decide
example : idleSpaceConversionPriority true true true false = false := by decide
```

</details>

> 第十五条　县（市）住房和城乡建设部门应当结合城市更新、改造等工作，会同教育、民政、文化和旅游、卫生健康等部门开展既有居住区公共服务配套设施建设情况调查，摸清既有居住区公共服务配套设施状况，合理确定改造类型、改造方案以及建设标准。

[第 15 条 · 既有配套设施的共同调查 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L271)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有配套设施的共同调查。县市住建部门会同列明部门结合城市更新改造调查设施并确定改造类型方案标准 -/
def jointResidentialFacilitiesSurvey (countyHousingAuthority cooperatesWithListedAgencies existingFacilitySurvey identifiesRenovationTypePlanStandards : Bool) : Bool :=
  countyHousingAuthority && cooperatesWithListedAgencies && existingFacilitySurvey && identifiesRenovationTypePlanStandards

theorem jointResidentialFacilitiesSurveyBoundary :
    jointResidentialFacilitiesSurvey true true true true = true ∧ jointResidentialFacilitiesSurvey true true true false = false := by decide

example : jointResidentialFacilitiesSurvey true true true true = true := by decide
example : jointResidentialFacilitiesSurvey true true true false = false := by decide
```

</details>

> 第十六条　建设单位在项目所在地醒目位置公示修建性详细规划、建设工程设计方案总平面图，并注明居住区公共服务配套设施的类型、建设位置、建筑规模等。

[第 16 条 · 项目所在地公示与注明内容 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L285)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目所在地公示与注明内容。建设单位在醒目位置公示详细规划及设计总平面图，并注明配套设施类型、位置及建设规模 -/
def sitePlanDisplay (constructionEntity prominentProjectSiteDisplay planAndSiteMap facilityType location constructionScale : Bool) : Bool :=
  constructionEntity && prominentProjectSiteDisplay && planAndSiteMap && facilityType && location && constructionScale

theorem sitePlanDisplayBoundary :
    sitePlanDisplay true true true true true true = true ∧ sitePlanDisplay true true true true true false = false := by decide

example : sitePlanDisplay true true true true true true = true := by decide
example : sitePlanDisplay true true true true true false = false := by decide
```

</details>

> 第十七条　建设单位在报批施工图设计文件时，应当在施工图设计说明中载明居住区公共服务配套设施建设的类型、建设位置、建筑面积等内容。

[第 17 条 · 报批施工图时配建说明 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L299)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报批施工图时配建说明。建设单位报批施工图须在设计说明中列明配套设施类型、位置及建筑面积 -/
def constructionDrawingSubmission (submitsDrawingsForApproval identifiesType identifiesLocation identifiesFloorArea : Bool) : Bool :=
  submitsDrawingsForApproval && identifiesType && identifiesLocation && identifiesFloorArea

theorem constructionDrawingSubmissionBoundary :
    constructionDrawingSubmission true true true true = true ∧ constructionDrawingSubmission true true true false = false := by decide

example : constructionDrawingSubmission true true true true = true := by decide
example : constructionDrawingSubmission true true true false = false := by decide
```

</details>

> 第十八条　建设单位销售房屋时，除依法公示建设工程规划许可证、建筑工程施工许可证等外，应当一并公示居住区公共服务配套设施建设项目清单。

[第 18 条 · 销售房屋时一并公开清单 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L313)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售房屋时一并公开清单。建设单位销售房屋时除公开相关许可证外，一并公开设施建设项目清单 -/
def salesFacilityListDisclosure (developerSelling permitDisclosure facilityProjectListDisclosed : Bool) : Bool :=
  developerSelling && permitDisclosure && facilityProjectListDisclosed

theorem salesFacilityListDisclosureBoundary :
    salesFacilityListDisclosure true true true = true ∧ salesFacilityListDisclosure true true false = false := by decide

example : salesFacilityListDisclosure true true true = true := by decide
example : salesFacilityListDisclosure true true false = false := by decide
```

</details>

> 第十九条　产权属于政府的居住区公共服务配套设施，建设单位应当在建设项目竣工验收合格后三个月内，按照移交标准以及配建协议办理居住区公共服务配套设施移交手续。

[第 19 条 · 政府产权设施的移交 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府产权设施的移交。项目竣工验收合格后，建设单位应在三个月内按移交标准和配建协议办理设施移交手续。模型只处理已验收合格的政府产权设施，以布尔值表示是否在三个月内办理。 -/
def art19TransferCompliant (withinThreeMonths conformsStandard conformsAgreement : Bool) : Bool :=
  withinThreeMonths && conformsStandard && conformsAgreement

theorem art19LateTransferFails (conformsStandard conformsAgreement : Bool) :
    art19TransferCompliant false conformsStandard conformsAgreement = false := by
  simp [art19TransferCompliant]

example : art19TransferCompliant true true true = true := by decide
example : art19TransferCompliant false true true = false := by decide
example : art19TransferCompliant true true false = false := by decide
```

</details>

> 第二十条　县（市）住房和城乡建设部门应当会同有关部门建立联合巡查监督机制，对居住区公共服务配套设施建设项目进行动态监管以及联合竣工验收。对发现违规使用居住区公共服务配套设施的，应当及时纠正，并予以通报。

[第 20 条 · 违规使用的纠正和通报 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L327)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规使用的纠正和通报。县市住建部门会同有关部门监督发现违规使用的及时纠正并通报 -/
def unauthorizedFacilityUseCorrection (jointFacilitySupervision unauthorizedUseFound promptCorrection notified : Bool) : Bool :=
  jointFacilitySupervision && unauthorizedUseFound && promptCorrection && notified

theorem unauthorizedFacilityUseCorrectionBoundary :
    unauthorizedFacilityUseCorrection true true true true = true ∧ unauthorizedFacilityUseCorrection true true true false = false := by decide

example : unauthorizedFacilityUseCorrection true true true true = true := by decide
example : unauthorizedFacilityUseCorrection true true true false = false := by decide
```

</details>

> 第二十一条　任何单位和个人有权对违反本条例的行为进行投诉与举报，接收和管理居住区公共服务配套设施的有关部门、乡（镇）人民政府、街道办事处应当公布举报、投诉方式。属于职责范围内的，应当及时处理；不属于职责范围内的，应当及时转交有权处理的部门，并告知举报人或者投诉人。

[第 21 条 · 举报投诉的分流办理 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉的分流办理。已收到举报或投诉时，职责范围内须及时处理，职责范围外须及时转交有权处理的部门并告知提出人。 -/
def art21HandlingCompliant
    (withinDuties handledPromptly referredPromptlyToCompetentDept notifiedComplainant : Bool) :
    Bool :=
  if withinDuties then handledPromptly
  else referredPromptlyToCompetentDept && notifiedComplainant

theorem art21OutsideDutiesRequiresReferralAndNotice
    (handledPromptly referredPromptlyToCompetentDept notifiedComplainant : Bool) :
    art21HandlingCompliant false handledPromptly referredPromptlyToCompetentDept
        notifiedComplainant = true ↔
      referredPromptlyToCompetentDept = true ∧ notifiedComplainant = true := by
  simp [art21HandlingCompliant]

example : art21HandlingCompliant true true false false = true := by decide
example : art21HandlingCompliant false false true true = true := by decide
example : art21HandlingCompliant false true true false = false := by decide
```

</details>

> 第二十二条　负有居住区公共服务配套设施监管职责的行政机关违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。

[第 22 条 · 直接责任人员处分条件 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L341)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员处分条件。监管机关滥用职权玩忽职守或徇私舞弊的，处分直接负责主管人员及其他直接责任人员 -/
def supervisoryMisconductDiscipline (responsibleSupervisoryAuthority abuseOfPower dereliction favoritism directlyResponsible : Bool) : Bool :=
  responsibleSupervisoryAuthority && (abuseOfPower || dereliction || favoritism) && directlyResponsible

theorem supervisoryMisconductDisciplineBoundary :
    supervisoryMisconductDiscipline true true true true true = true ∧ supervisoryMisconductDiscipline true true true true false = false := by decide

example : supervisoryMisconductDiscipline true true true true true = true := by decide
example : supervisoryMisconductDiscipline true true true true false = false := by decide
```

</details>

> 第二十三条　违反本条例规定，应当承担法律责任的其他行为，依照相关法律、法规执行。

[第 23 条 · 其他应追责行为适用法律法规 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L355)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他应追责行为适用法律法规。违反本条例应承担法律责任的其他行为依相关法律法规处理 -/
def otherRegulatoryLiability (otherRegulationViolation separateLegalLiability : Bool) : Bool :=
  otherRegulationViolation && separateLegalLiability

theorem otherRegulatoryLiabilityBoundary :
    otherRegulatoryLiability true true = true ∧ otherRegulatoryLiability true false = false := by decide

example : otherRegulatoryLiability true true = true := by decide
example : otherRegulatoryLiability true false = false := by decide
```

</details>

> 第二十四条　园区管委会、县（市）中心城区以外有条件的建制镇可以参照本条例执行。

[第 24 条 · 参照执行的地域与主体 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L369)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行的地域与主体。园区管委会和中心城区以外有条件的建制镇可参照执行 -/
def referenceApplicationEligibility (parkManagementCommittee organizedTown outsideCountyCityCenter hasNecessaryConditions : Bool) : Bool :=
  parkManagementCommittee || (organizedTown && outsideCountyCityCenter && hasNecessaryConditions)

theorem referenceApplicationEligibilityBoundary :
    referenceApplicationEligibility true true true true = true ∧ referenceApplicationEligibility false true true false = false := by decide

example : referenceApplicationEligibility true true true true = true := by decide
example : referenceApplicationEligibility false true true false = false := by decide
```

</details>

> 第二十五条　本条例自2025年9月1日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L383)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自2025年9月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def changjiResidentialRegulationEffective (date : Nat) : Bool :=
  decide (20250901 ≤ date)

theorem changjiResidentialRegulationEffectiveBoundary :
    changjiResidentialRegulationEffective 20250901 = true ∧ changjiResidentialRegulationEffective 20250831 = false := by decide

example : changjiResidentialRegulationEffective 20250901 = true := by decide
example : changjiResidentialRegulationEffective 20250831 = false := by decide
```

</details>

### [昌吉回族自治州居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7)

索引公布日 2025-06-30，施行日 2025-07-01。

> 第十二条　州、县（市）人民政府应当落实新建居住区人均用地不少于0.1平方米的标准配套建设养老服务设施，并保障同步规划、同步建设、同步验收、同步交付。
> 州、县（市）自然资源、住房和城乡建设部门在并联审查建设方案、联合验收时应当通知民政部门参与。

[第 12 条 · 新建居住区养老设施配建 · 查看 Lean 形式化](昌吉回族自治州居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建居住区养老设施配建。按人均不少于0.1平方米配建，并同步规划、建设、验收、交付。面积以十分之一平方米计。 -/
def facilityProvision (residents areaTenths : Nat)
    (plan build inspect handover : Bool) : Bool :=
  decide (residents ≤ areaTenths) && plan && build && inspect && handover

theorem minimumAreaWithAllMilestones (residents : Nat) :
    facilityProvision residents residents true true true true = true := by
  simp [facilityProvision]

example : facilityProvision 100 99 true true true true = false := by decide
example : facilityProvision 100 110 true true true false = false := by decide
```

</details>

> 第十五条　州、县（市）人民政府应当将居家养老服务事业所需经费列入本级财政预算，建立与老年人口增长和居家养老服务发展需求相适应的财政投入机制。州级留成的福利彩票公益金用于养老服务的占比不得低于55%。
> 居家养老服务机构依法享受税收优惠政策，用电、用水、用气、用热以及电视、电话、宽带网络等按照国家和自治区有关居民生活类价格执行。

[第 15 条 · 州级留成福利彩票公益金用途比例 · 查看 Lean 形式化](昌吉回族自治州居家养老服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州级留成福利彩票公益金用途比例。用于养老服务的占比不得低于55%。以同一单位的金额交叉相乘。 -/
def meetsLotteryShare (retained elderServices : Nat) : Bool :=
  decide (55 * retained ≤ 100 * elderServices)

theorem lotteryShareInclusiveThreshold (units : Nat) :
    meetsLotteryShare (100 * units) (55 * units) = true := by
  simp [meetsLotteryShare, Nat.mul_left_comm]

example : meetsLotteryShare 100 54 = false := by decide
example : meetsLotteryShare 200 111 = true := by decide
```

</details>

### [昌吉回族自治州居民燃气安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4)

索引公布日 2025-09-01，施行日 2025-09-01。

> 第七条　燃气经营企业应当履行法律、法规规定的安全生产管理职责，承担居民燃气安全生产主体责任，依法与居民用户签订书面供用气合同，明确双方权利义务和违约责任。

[第 7 条 · 居民供用气合同 · 查看 Lean 形式化](昌吉回族自治州居民燃气安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民供用气合同。仅刻画依法签订书面合同，并明确双方权利义务和违约责任。 -/
def residentialGasContractRequirements (signedWritten rightsAndDuties breachLiability : Bool) : Bool :=
  signedWritten && rightsAndDuties && breachLiability

theorem missingBreachTermsFails (signedWritten rightsAndDuties : Bool) :
    residentialGasContractRequirements signedWritten rightsAndDuties false = false := by
  cases signedWritten <;> cases rightsAndDuties <;> rfl

example : residentialGasContractRequirements true true true = true := rfl
example : residentialGasContractRequirements false true true = false := rfl
```

</details>

> 第十五条　居民用户有权就燃气收费、经营服务质量等向州、县（市）人民政府市场监管部门、燃气管理部门以及相关部门投诉。
> 燃气管理部门对用户投诉应当自接到投诉之日起七个工作日内予以答复；涉及燃气安全的，应当立即处理。

[第 15 条 · 燃气收费与服务投诉答复 · 查看 Lean 形式化](昌吉回族自治州居民燃气安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气收费与服务投诉答复。仅刻画燃气管理部门对一般用户投诉的七个工作日答复期限，从接到投诉起计。 -/
def ordinaryComplaintReplyTimely (elapsedWorkingDays : Nat) : Prop :=
  elapsedWorkingDays ≤ 7

theorem seventhWorkingDayTimely : ordinaryComplaintReplyTimely 7 := by unfold ordinaryComplaintReplyTimely; decide

example : ordinaryComplaintReplyTimely 5 := by unfold ordinaryComplaintReplyTimely; decide
example : ¬ ordinaryComplaintReplyTimely 8 := by unfold ordinaryComplaintReplyTimely; decide
```

</details>

### [昌吉回族自治州平安建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53)

索引公布日 2024-08-29，施行日 2024-09-01。

> 第九条　自治州加强政治安全能力建设，维护国家政权安全、制度安全和意识形态安全，严密防范和依法打击各种渗透颠覆破坏活动、暴力恐怖活动、民族分裂活动、宗教极端活动、邪教活动以及其他危害国家安全等违法犯罪行为。

[第 9 条 · 行政职责 · 查看 Lean 形式化](昌吉回族自治州平安建设促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政职责。自治州加强行政能力、维护法定安全目标，依法预防查处相关违法犯罪。 -/
def prefecturePublicAdministration9 (autonomousPrefecture capabilityDevelopment protectsPoliticalInstitutions lawfulPreventionAndEnforcement : Bool) : Bool := autonomousPrefecture && capabilityDevelopment && protectsPoliticalInstitutions && lawfulPreventionAndEnforcement
theorem prefecturePublicAdministration9Positive : prefecturePublicAdministration9 true true true true = true := rfl
example : prefecturePublicAdministration9 true true true true = true := rfl
example : prefecturePublicAdministration9 true true true false = false := rfl
```

</details>

> 第十六条　州、县（市）人民政府及相关部门应当完善社会矛盾纠纷多元预防调处化解机制，聚焦源头预防、排查梳理、前端调处、实质解纷、后期修复等重点环节，实施矛盾纠纷全周期管理。
> 司法行政部门应当推进公共法律服务、信访接待与矛盾纠纷调处机构职能整合，拓展律师、公证、司法鉴定、仲裁、人民调解、法律援助等法律服务资源融合，通过一站式公共法律服务推动矛盾纠纷源头化解，为平安建设提供法律服务保障。

[第 16 条 · 第二款公共法律服务行政职责 · 查看 Lean 形式化](昌吉回族自治州平安建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公共法律服务行政职责。司法行政部门应推进三类机构职能整合并拓展法律服务资源融合。 -/
def legalServiceMeasures (legalServices petitionReception disputeResolution resourceIntegration : Bool) : Bool :=
  legalServices && petitionReception && disputeResolution && resourceIntegration

theorem missingIntegrationPreventsCompliance (legalServices petitionReception disputeResolution resources : Bool)
    (h : legalServices = false ∨ petitionReception = false ∨ disputeResolution = false) :
    legalServiceMeasures legalServices petitionReception disputeResolution resources = false := by
  rcases h with h | h | h <;> simp [legalServiceMeasures, h]

example : legalServiceMeasures true true true true = true := by decide
example : legalServiceMeasures true false true true = false := by decide
```

</details>

> 第十八条　州、县（市）人民政府及相关部门应当加强信访问题源头治理，建立健全信访重大问题协调处理、信息预警、应急处置、研判分析、督查督办等工作制度，推进信访预防、受理、办理、监督追责、维护秩序法治化，依法维护人民群众合法权益。
> 信访部门应当畅通和规范公民诉求表达、权益保障渠道，引导公民依法采用信息网络、书信、电话、传真、走访等形式合理表达诉求。

[第 18 条 · 第二款信访部门诉求表达与权益保障渠道 · 查看 Lean 形式化](昌吉回族自治州平安建设促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款信访部门诉求表达与权益保障渠道。信访部门应畅通和规范公民诉求表达、权益保障渠道，并引导公民依法合理表达诉求。 -/
def petitionDepartmentMeasures (expressionOpen expressionRegulated rightsOpen rightsRegulated guidance : Bool) : Bool :=
  expressionOpen && expressionRegulated && rightsOpen && rightsRegulated && guidance

theorem guidanceCannotReplaceChannels (expressionOpen expressionRegulated rightsOpen rightsRegulated : Bool)
    (h : expressionOpen = false ∨ expressionRegulated = false ∨ rightsOpen = false ∨ rightsRegulated = false) :
    petitionDepartmentMeasures expressionOpen expressionRegulated rightsOpen rightsRegulated true = false := by
  rcases h with h | h | h | h <;> simp [petitionDepartmentMeasures, h]

example : petitionDepartmentMeasures true true true true true = true := by decide
example : petitionDepartmentMeasures true true false true true = false := by decide
```

</details>

### [昌吉回族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a)

索引公布日 2026-10-30，施行日 2026-11-01。

> 第四条　自治州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，明确工作目标、任务和要求，所需经费纳入同级财政预算，建立健全文明行为规范实施工作长效机制，推动文明行为促进工作与经济社会协调发展。
> 乡（镇）人民政府、街道办事处应当做好本辖区内的文明行为促进工作。
> 村（居）民委员会应当加强文明行为的宣传和引导，推动将文明行为规范要求纳入村规民约、居民公约，协助做好文明行为促进工作。

[第 4 条 · 自治州、县（市）人民政府的规划、预算及长效机制 · 查看 Lean 形式化](昌吉回族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府的规划、预算及长效机制。同级财政预算应列入所需经费，同时须纳入发展规划、明确目标任务要求并建立健全长效机制。 -/
def meetsGovernmentPlanningRequirements
    (includedInPlan goalsTasksRequirementsSet sameLevelBudget standingMechanism : Prop) : Prop :=
  includedInPlan ∧ goalsTasksRequirementsSet ∧ sameLevelBudget ∧ standingMechanism

theorem planning_requirements_include_same_level_budget
    {includedInPlan goalsTasksRequirementsSet sameLevelBudget standingMechanism : Prop}
    (h : meetsGovernmentPlanningRequirements includedInPlan goalsTasksRequirementsSet
      sameLevelBudget standingMechanism) : sameLevelBudget :=
  h.2.2.1

example : meetsGovernmentPlanningRequirements True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro⟩

example : ¬ meetsGovernmentPlanningRequirements True True False True :=
  fun h => planning_requirements_include_same_level_budget h
```

</details>

> 第二十条　任何单位和个人有权对不文明行为提出意见建议，劝阻、投诉、举报不文明行为。
> 自治州、县（市）人民政府及其有关部门、精神文明建设工作机构应当建立统一的投诉举报平台，有关部门接到投诉举报应当及时调查处理。

[第 20 条 · 有关部门接到不文明行为投诉举报后的处理 · 查看 Lean 形式化](昌吉回族自治州文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门接到不文明行为投诉举报后的处理。有关部门接到投诉或举报后应及时调查处理。 -/
def owesTimelyInvestigation
    (receivedComplaint receivedReport isRelevantDepartment : Prop) : Prop :=
  isRelevantDepartment ∧ (receivedComplaint ∨ receivedReport)

theorem report_alone_triggers_investigation
    {receivedComplaint receivedReport isRelevantDepartment : Prop}
    (department : isRelevantDepartment) (report : receivedReport) :
    owesTimelyInvestigation receivedComplaint receivedReport isRelevantDepartment :=
  ⟨department, Or.inr report⟩

example : owesTimelyInvestigation True False True :=
  ⟨True.intro, Or.inl True.intro⟩

example : ¬ owesTimelyInvestigation False False True :=
  fun h => h.2.elim id id
```

</details>

> 第二十八条　本条例自2026年11月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [昌吉回族自治州煤矿安全智能化建设促进条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6)

索引公布日 2024-06-28，施行日 2024-07-01。

> 第四条　州、县（市）人民政府，准东经济技术开发区管委会应当建立协调联动机制，推进解决煤矿安全智能化建设重大问题，督促相关部门履行监督管理职责，鼓励开展煤矿安全智能化建设产学研交流活动，促进自主可控的装备、软件、系统集成示范应用。

[第 4 条 · 州县政府及开发区管委会的部门协调 · 查看 Lean 形式化](昌吉回族自治州煤矿安全智能化建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府及开发区管委会的部门协调。有关人民政府和准东经济技术开发区管委会应建立协调联动机制，推动解决重大建设问题，并督促相关部门履行监管职责。 -/
def CoordinationDutiesSatisfied (mechanism issueResolutionPrompt departmentOversight : Prop) : Prop :=
  mechanism ∧ issueResolutionPrompt ∧ departmentOversight

theorem coordinationIncludesDepartmentOversight
    (mechanism issueResolutionPrompt departmentOversight : Prop)
    (compliance : CoordinationDutiesSatisfied mechanism issueResolutionPrompt departmentOversight) :
    departmentOversight :=
  compliance.2.2

example : CoordinationDutiesSatisfied True True True := ⟨trivial, trivial, trivial⟩
example : ¬ CoordinationDutiesSatisfied True True False := fun h => h.2.2
```

</details>

> 第六条　煤矿企业应当加强对安全智能化建设工作的管理，建立健全配套制度，确定安全智能化建设目标和任务，保障智能化项目建设及运行维护资金，落实安全智能化建设主体责任。

[第 6 条 · 企业的智能化项目经费保障 · 查看 Lean 形式化](昌吉回族自治州煤矿安全智能化建设促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业的智能化项目经费保障。煤矿企业须保障项目建设资金和运行维护资金。 -/
def ProjectFundingSatisfied (constructionFunds operationAndMaintenanceFunds : Prop) : Prop :=
  constructionFunds ∧ operationAndMaintenanceFunds

theorem fundingIncludesOperationAndMaintenance
    (constructionFunds operationAndMaintenanceFunds : Prop)
    (compliance : ProjectFundingSatisfied constructionFunds operationAndMaintenanceFunds) :
    operationAndMaintenanceFunds :=
  compliance.2

example : ProjectFundingSatisfied True True := ⟨trivial, trivial⟩
example : ¬ ProjectFundingSatisfied True False := fun h => h.2
```

</details>

### [江布拉克景区保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95)

索引公布日 2018-10-24，施行日 2019-01-01。

> 第三条　景区的范围为依法批准的《奇台县城乡总体规划》（以下简称总体规划）确定的范围。

[第 3 条 · 景区范围依据 · 查看 Lean 形式化](江布拉克景区保护管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区范围依据。景区范围以依法批准的奇台县城乡总体规划确定范围为准 -/
def jiangbulakePlanningBoundary (lawfullyApprovedQitaiMasterPlan includedInDesignatedScenicRange : Bool) : Bool :=
  lawfullyApprovedQitaiMasterPlan && includedInDesignatedScenicRange

theorem jiangbulakePlanningBoundaryBoundary :
    jiangbulakePlanningBoundary true true = true ∧ jiangbulakePlanningBoundary true false = false := by decide

example : jiangbulakePlanningBoundary true true = true := by decide
example : jiangbulakePlanningBoundary true false = false := by decide
```

</details>

> 第八条　景区专项保护规划或详细规划由奇台县人民政府组织编制，经自治州人民政府批准后实施。
> 专项保护规划或详细规划应当纳入城乡规划进行管理。
> 依法批准的专项保护规划或详细规划不得擅自改变。

[第 8 条 · 景区专项保护规划或详细规划的编制与实施 · 查看 Lean 形式化](江布拉克景区保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区专项保护规划或详细规划的编制与实施。由奇台县人民政府组织编制，经自治州人民政府批准后实施 -/
def planningProcedureComplete (preparedByCounty approvedByPrefecture : Bool) : Bool :=
  preparedByCounty && approvedByPrefecture

theorem countyPreparationWithoutPrefectureApprovalInsufficient
    (preparedByCounty : Bool) :
    planningProcedureComplete preparedByCounty false = false := by
  cases preparedByCounty <;> rfl

example : planningProcedureComplete true true = true := rfl
example : planningProcedureComplete false true = false := rfl
example : planningProcedureComplete true false = false := rfl
```

</details>

> 第十七条　公民、法人或者其他组织在景区内开展有关活动依法应当取得行政许可的，可以直接向景区管委会提出申请，由景区管委会转送有关主管部门审批。

[第 17 条 · 景区内依法须取得行政许可的活动 · 查看 Lean 形式化](江布拉克景区保护管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内依法须取得行政许可的活动。申请人可直接向景区管委会申请，由管委会转送有关主管部门审批 -/
def committeeForwardingRequired (inScenicArea permitRequired filedWithCommittee : Bool) : Bool :=
  inScenicArea && permitRequired && filedWithCommittee

theorem directApplicationForInScenicAreaPermitTriggersForwarding
    (inScenicArea permitRequired filedWithCommittee : Bool)
    (hArea : inScenicArea = true) (hPermit : permitRequired = true)
    (hFiled : filedWithCommittee = true) :
    committeeForwardingRequired inScenicArea permitRequired filedWithCommittee = true := by
  simp [committeeForwardingRequired, hArea, hPermit, hFiled]

example : committeeForwardingRequired true true true = true := rfl
example : committeeForwardingRequired true false true = false := rfl
example : committeeForwardingRequired true true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [昌吉回族自治州人民代表大会及其常务委员会立法条例](原文/昌吉回族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 16 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L13) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 20 条 · 报告报送要求](条文补录2401.lean#L11) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 日数余量](条文补录001.lean#L14) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 分句条件义务](条文补录601.lean#L27) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 28 条 · 决定审批主体](条文补录2201.lean#L12) · [第 29 条 · 决定审批主体](条文补录2201.lean#L25) · [第 30 条 · 决定审批主体](条文补录2201.lean#L38) · [第 31 条 · 条件义务](条文补录401.lean#L15) · [第 32 条 · 过半数](条文补录101.lean#L26) · [第 33 条 · 阶段义务](条文补录501.lean#L15) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 35 条 · 派员职责核对](条文补录2801.lean#L26) · [第 36 条 · 分句条件义务](条文补录601.lean#L40) · [第 37 条 · 报告报送要求](条文补录2401.lean#L24) · [第 38 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [39](昌吉回族自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 40 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 42 条 · 可选决策程序](条文补录3101.lean#L54) · [第 43 条 · 可选决策程序](条文补录3101.lean#L68) · [第 44 条 · 可选办理方式](条文补录3101.lean#L82) · [第 45 条 · 日数余量](条文补录001.lean#L27) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 47 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 48 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 49 条 · 日数余量](条文补录001.lean#L40) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 51 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 52 条 · 听取职责核对](条文补录2801.lean#L39) · [第 53 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 54 条 · 主体许可行为](条文补录901.lean#L25) · [第 55 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 56 条 · 决定审批主体](条文补录2201.lean#L51) · [第 57 条 · 决定审批主体](条文补录2201.lean#L64) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 59 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 60 条 · 及时办理](条文补录1201.lean#L13) · [第 61 条 · 分句条件义务](条文补录601.lean#L53) · [第 62 条 · 条件许可行为](条文补录901.lean#L38) · [第 63 条 · 义务](行为规范001.lean#L16) · [第 64 条 · 日数余量](条文补录001.lean#L54) · [第 65 条 · 义务](行为规范001.lean#L20) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 67 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 68 条 · 何时开始施行](条文补录14201.lean#L14) |
| [昌吉回族自治州人民代表大会议事规则](原文/昌吉回族自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](昌吉回族自治州人民代表大会议事规则.lean#L11) · [3](昌吉回族自治州人民代表大会议事规则.lean#L25) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 决定审批主体](条文补录2201.lean#L77) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 8 条 · 比例下限](条文补录101.lean#L39) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [11](昌吉回族自治州人民代表大会议事规则.lean#L39) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [14](昌吉回族自治州人民代表大会议事规则.lean#L53) · [第 15 条 · 过半数](条文补录101.lean#L52) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 17 条 · 过半数](条文补录101.lean#L68) · [第 18 条 · 按项核对审议与决定事项](条文补录9301.lean#L46) · [第 19 条 · 过半数](条文补录101.lean#L95) · [第 20 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 21 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 22 条 · 报告报送要求](条文补录2401.lean#L37) · [23](昌吉回族自治州人民代表大会议事规则.lean#L67) · [第 24 条 · 义务](行为规范001.lean#L31) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 31 条 · 义务](行为规范001.lean#L35) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 33 条 · 并列行为核对](条文补录2301.lean#L12) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 36 条 · 并列行为核对](条文补录2301.lean#L26) · [第 37 条 · 主体许可行为](条文补录901.lean#L51) · [第 38 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 39 条 · 主体权利行使](条文补录901.lean#L64) · [第 40 条 · 并列义务](条文补录401.lean#L41) · [第 41 条 · 及时办理](条文补录1201.lean#L26) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 阶段义务](条文补录501.lean#L41) · [第 46 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 48 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 49 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [50](昌吉回族自治州人民代表大会议事规则.lean#L81) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 52 条 · 数量下限](条文补录101.lean#L110) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 55 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 56 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 60 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 61 条 · 登记备案要求](条文补录2401.lean#L50) · [第 62 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 63 条 · 明示记载内容核对](条文补录3001.lean#L25) · [64](昌吉回族自治州人民代表大会议事规则.lean#L95) · [第 65 条 · 分句条件义务](条文补录601.lean#L66) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 67 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 68 条 · 主体许可行为](条文补录901.lean#L77) · [第 69 条 · 条件义务](条文补录401.lean#L54) · [第 70 条 · 义务](行为规范001.lean#L39) · [71](昌吉回族自治州人民代表大会议事规则.lean#L109) · [72](昌吉回族自治州人民代表大会议事规则.lean#L123) · [第 73 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 74 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 75 条 · 过半数](条文补录101.lean#L122) · [76](昌吉回族自治州人民代表大会议事规则.lean#L137) · [77](昌吉回族自治州人民代表大会议事规则.lean#L151) · [第 78 条 · 过半数](条文补录101.lean#L136) · [第 79 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 80 条 · 公告发布主体](条文补录2201.lean#L90) · [第 81 条 · 及时办理](条文补录1201.lean#L39) · [82](昌吉回族自治州人民代表大会议事规则.lean#L165) · [第 83 条 · 何时开始施行](条文补录001.lean#L67) |
| [昌吉回族自治州优质农产品生产条例](原文/昌吉回族自治州优质农产品生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14804.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14023.lean#L10) · [第 5 条 · 机构身份与职责记录](条文补录14023.lean#L28) · [6](昌吉回族自治州优质农产品生产条例.lean#L11) · [7](昌吉回族自治州优质农产品生产条例.lean#L26) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14023.lean#L46) · [第 10 条 · 遵照依据核对](条文补录14004.lean#L12) · [第 11 条 · 机构身份与应办事项记录](条文补录14023.lean#L64) · [第 12 条 · 两项措施逐项核对](条文补录14025.lean#L12) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 限定方式与履行义务](条文补录14032.lean#L11) · [第 18 条 · 指定主体实际经办的核对](条文补录14020.lean#L10) · [第 19 条 · 适用语境与履行义务](条文补录14032.lean#L28) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 21 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [第 22 条 · 处分对象与直接责任核对](条文补录14008.lean#L11) · [第 23 条 · 处罚条件及认定核对](条文补录14007.lean#L11) · [第 24 条 · 何时开始施行](条文补录14201.lean#L28) |
| [昌吉回族自治州促进农作物种子产业发展条例](原文/昌吉回族自治州促进农作物种子产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67) | 22 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 同句分段核对义务与义务](条文补录14024.lean#L12) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [9](昌吉回族自治州促进农作物种子产业发展条例.lean#L11) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [11](昌吉回族自治州促进农作物种子产业发展条例.lean#L26) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 13 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L50) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [16](昌吉回族自治州促进农作物种子产业发展条例.lean#L53) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 20 条 · 刑事责任分支](条文补录14030.lean#L13) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 22 条 · 何时开始施行](条文补录14201.lean#L42) |
| [昌吉回族自治州全域旅游促进条例](原文/昌吉回族自治州全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14018.lean#L12) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 5 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 6 条 · 机构身份与应办事项记录](条文补录14023.lean#L82) · [第 7 条 · 工作措施与目标分列核对](条文补录14025.lean#L31) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L79) · [第 9 条 · 同一义务下的连续要求记录](条文补录14001.lean#L96) · [第 10 条 · 指定事件之后的办理记录](条文补录14013.lean#L10) · [第 11 条 · 适用语境与履行义务](条文补录14032.lean#L45) · [第 12 条 · 办理场合与履行记录](条文补录14009.lean#L12) · [第 13 条 · 完整前件与应办分支](条文补录14006.lean#L11) · [14](昌吉回族自治州全域旅游促进条例.lean#L11) · [第 15 条 · 主语或事项与履行记录](条文补录14009.lean#L30) · [第 16 条 · 机构身份与应办事项记录](条文补录14023.lean#L100) · [第 17 条 · 两项措施逐项核对](条文补录14025.lean#L50) · [第 18 条 · 两项措施逐项核对](条文补录14025.lean#L69) · [第 19 条 · 工作措施与目标分列核对](条文补录14025.lean#L88) · [第 20 条 · 适用语境与履行义务](条文补录14032.lean#L62) · [第 21 条 · 适用语境与履行义务](条文补录14032.lean#L79) · [第 22 条 · 适用语境与履行义务](条文补录14032.lean#L96) · [第 23 条 · 适用语境与履行义务](条文补录14032.lean#L113) · [第 24 条 · 两项措施逐项核对](条文补录14025.lean#L107) · [第 25 条 · 两项措施逐项核对](条文补录14025.lean#L126) · [第 26 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L107) · [第 27 条 · 机构身份与应办事项记录](条文补录14023.lean#L118) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 29 条 · 适用语境与履行义务](条文补录14032.lean#L130) · [第 30 条 · 同一义务下的连续要求记录](条文补录14001.lean#L113) · [第 31 条 · 适用语境与履行义务](条文补录14032.lean#L147) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 33 条 · 同一义务下的连续要求记录](条文补录14001.lean#L130) · [第 34 条 · 机构身份与应办事项记录](条文补录14023.lean#L136) · [35](昌吉回族自治州全域旅游促进条例.lean#L27) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 37 条 · 同一义务下的连续要求记录](条文补录14001.lean#L147) · [第 38 条 · 同一义务下的连续要求记录](条文补录14001.lean#L164) · [第 39 条 · 同一义务下的连续要求记录](条文补录14001.lean#L181) · [第 40 条 · 同一义务下的连续要求记录](条文补录14001.lean#L198) · [第 41 条 · 两项措施逐项核对](条文补录14025.lean#L145) · [第 42 条 · 同一义务下的连续要求记录](条文补录14001.lean#L215) · [第 43 条 · 指定主体实际经办的核对](条文补录14020.lean#L27) · [第 44 条 · 主语或事项与履行记录](条文补录14009.lean#L48) · [第 45 条 · 正向行为及其限定核对](条文补录14028.lean#L12) · [第 46 条 · 加强工作](条文补录14002.lean#L12) · [第 47 条 · 适用语境与履行义务](条文补录14032.lean#L164) · [第 48 条 · 机构身份与应办事项记录](条文补录14023.lean#L154) · [第 49 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 50 条 · 机构身份与应办事项记录](条文补录14023.lean#L172) · [51](昌吉回族自治州全域旅游促进条例.lean#L54) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 53 条 · 适用语境与履行义务](条文补录14032.lean#L181) · [第 54 条 · 两项措施逐项核对](条文补录14025.lean#L164) · [第 55 条 · 工作措施与目标分列核对](条文补录14025.lean#L183) · [第 56 条 · 处罚条件及认定核对](条文补录14007.lean#L29) · [第 57 条 · 处分对象与直接责任核对](条文补录14008.lean#L27) · [第 58 条 · 何时开始施行](条文补录14201.lean#L56) |
| [昌吉回族自治州全民参与公益活动条例](原文/昌吉回族自治州全民参与公益活动条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](昌吉回族自治州全民参与公益活动条例.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L46) · [第 10 条 · 职责分工事项](条文补录801.lean#L11) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 12 条 · 为字限定与同案行为核对](条文补录8101.lean#L56) · [第 13 条 · 清单权利适用](条文补录2001.lean#L13) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 任一情形](条文补录001.lean#L80) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 18 条 · 普遍禁止](条文补录701.lean#L14) · [第 19 条 · 普遍禁止](条文补录701.lean#L27) · [第 20 条 · 主体许可行为](条文补录901.lean#L90) · [21](昌吉回族自治州全民参与公益活动条例.lean#L34) · [第 22 条 · 义务](行为规范001.lean#L50) · [第 23 条 · 义务](行为规范001.lean#L54) · [第 24 条 · 义务](行为规范001.lean#L58) · [第 25 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 26 条 · 义务](行为规范001.lean#L62) · [第 27 条 · 鼓励事项](条文补录1501.lean#L40) · [第 28 条 · 义务](行为规范001.lean#L66) · [第 29 条 · 鼓励事项](条文补录1501.lean#L54) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [31](昌吉回族自治州全民参与公益活动条例.lean#L48) · [第 32 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L98) |
| [昌吉回族自治州北庭故城遗址保护条例](原文/昌吉回族自治州北庭故城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a) | 27 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 并列三项任务](条文补录1101.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L73) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L77) · [11](昌吉回族自治州北庭故城遗址保护条例.lean#L11) · [12](昌吉回族自治州北庭故城遗址保护条例.lean#L28) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 鼓励事项](条文补录1501.lean#L68) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 义务](行为规范001.lean#L81) · [第 21 条 · 义务](行为规范001.lean#L85) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 23 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 26 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 27 条 · 何时开始施行](条文补录14201.lean#L70) |
| [昌吉回族自治州地下水保护管理条例](原文/昌吉回族自治州地下水保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录14003.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14001.lean#L232) · [4](昌吉回族自治州地下水保护管理条例.lean#L11) · [第 5 条 · 机构身份与职责记录](条文补录14023.lean#L190) · [第 6 条 · 适用语境与履行义务](条文补录14032.lean#L198) · [第 7 条 · 两处明示条件及对应事项核对](条文补录14005.lean#L12) · [第 8 条 · 适用语境与履行义务](条文补录14032.lean#L215) · [第 9 条 · 机构身份与应办事项记录](条文补录14023.lean#L208) · [第 10 条 · 机构身份与应办事项记录](条文补录14023.lean#L226) · [11](昌吉回族自治州地下水保护管理条例.lean#L32) · [第 12 条 · 机构身份与应办事项记录](条文补录14023.lean#L244) · [第 13 条 · 指定主体实际经办的核对](条文补录14020.lean#L44) · [第 14 条 · 机构身份与应办事项记录](条文补录14023.lean#L262) · [第 15 条 · 适用语境与履行义务](条文补录14032.lean#L232) · [第 16 条 · 完整前件与应办分支](条文补录14006.lean#L28) · [第 17 条 · 逐项禁止与行为发生核对](条文补录14021.lean#L12) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 19 条 · 同句分段核对义务与禁止](条文补录14024.lean#L30) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 21 条 · 责令事项及前提核对](条文补录14007.lean#L47) · [第 22 条 · 处分对象及认定核对](条文补录14007.lean#L65) · [第 23 条 · 转引依据与办理记录](条文补录14019.lean#L10) · [第 24 条 · 何时开始施行](条文补录14201.lean#L84) |
| [昌吉回族自治州城乡人居环境绿化条例](原文/昌吉回族自治州城乡人居环境绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L41) · [3](昌吉回族自治州城乡人居环境绿化条例.lean#L59) · [第 4 条 · 机构身份与应办事项记录](条文补录14023.lean#L280) · [第 5 条 · 机构身份与职责记录](条文补录14023.lean#L298) · [第 6 条 · 机构身份与应办事项记录](条文补录14023.lean#L316) · [第 7 条 · 机构身份与应办事项记录](条文补录14023.lean#L334) · [第 8 条 · 列明手段与对应事项核对](条文补录14017.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录14032.lean#L249) · [第 10 条 · 正向行为及其限定核对](条文补录14028.lean#L28) · [第 11 条 · 同一义务下的连续要求记录](条文补录14001.lean#L249) · [第 12 条 · 适用语境与履行义务](条文补录14032.lean#L266) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L283) · [第 15 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 16 条 · 机构身份与可选事项记录](条文补录14023.lean#L352) · [17](昌吉回族自治州城乡人居环境绿化条例.lean#L73) · [第 18 条 · 机构身份与应办事项记录](条文补录14023.lean#L370) · [第 19 条 · 明示选择分句的行使与保留](条文补录30201.lean#L9) · [第 20 条 · 适用语境与履行义务](条文补录14032.lean#L300) · [第 21 条 · 适用语境与履行义务](条文补录14032.lean#L317) · [22](昌吉回族自治州城乡人居环境绿化条例.lean#L88) · [第 23 条 · 适用语境与履行义务](条文补录14032.lean#L334) · [第 24 条 · 适用语境与禁止行为](条文补录14032.lean#L351) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 26 条 · 指定主体实际经办的核对](条文补录14020.lean#L61) · [27](昌吉回族自治州城乡人居环境绿化条例.lean#L11) · [第 28 条 · 转引依据与办理记录](条文补录14019.lean#L26) · [第 29 条 · 转引依据与办理记录](条文补录14019.lean#L42) · [30](昌吉回族自治州城乡人居环境绿化条例.lean#L103) · [第 31 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [32](昌吉回族自治州城乡人居环境绿化条例.lean#L29) · [33](昌吉回族自治州城乡人居环境绿化条例.lean#L117) · [第 34 条 · 指定主体实际经办的核对](条文补录14020.lean#L78) · [第 35 条 · 适用语境与选择办理](条文补录14032.lean#L368) · [第 36 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 37 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 38 条 · 适用语境与履行义务](条文补录14032.lean#L385) · [第 39 条 · 责令事项及前提核对](条文补录14007.lean#L83) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 41 条 · 处分对象及认定核对](条文补录14007.lean#L101) · [第 42 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 43 条 · 何时开始施行](条文补录14201.lean#L98) |
| [昌吉回族自治州城乡容貌和环境卫生治理条例](原文/昌吉回族自治州城乡容貌和环境卫生治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L56) · [3](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L60) · [第 4 条 · 机构身份与职责记录](条文补录14023.lean#L388) · [第 5 条 · 机构身份与应办事项记录](条文补录14023.lean#L406) · [第 6 条 · 适用语境与履行义务](条文补录14032.lean#L402) · [第 7 条 · 并列主体的权利行使](条文补录14027.lean#L11) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 9 条 · 完整前件与应办分支](条文补录14006.lean#L45) · [第 10 条 · 适用语境与履行义务](条文补录14032.lean#L419) · [11](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L74) · [第 12 条 · 指定主体实际经办的核对](条文补录14020.lean#L95) · [第 13 条 · 机构身份与应办事项记录](条文补录14023.lean#L424) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L436) · [第 15 条 · 机构身份与应办事项记录](条文补录14023.lean#L442) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 17 条 · 同句分段核对义务与禁止](条文补录14024.lean#L48) · [第 18 条 · 触发事实下的义务记录](条文补录14012.lean#L13) · [第 19 条 · 义务和禁令分句分别核对](条文补录14033.lean#L12) · [第 20 条 · 机构身份与应办事项记录](条文补录14023.lean#L460) · [第 21 条 · 机构身份与应办事项记录](条文补录14023.lean#L478) · [第 22 条 · 指定主体实际经办的核对](条文补录14020.lean#L112) · [第 23 条 · 同一义务下的连续要求记录](条文补录14001.lean#L266) · [第 24 条 · 完整前件与应办分支](条文补录14006.lean#L62) · [第 25 条 · 机构身份与应办事项记录](条文补录14023.lean#L496) · [第 26 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L12) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 28 条 · 指定主体实际经办的核对](条文补录14020.lean#L129) · [第 29 条 · 同句分段核对义务与禁止](条文补录14024.lean#L66) · [第 30 条 · 适用语境与履行义务](条文补录14032.lean#L453) · [第 31 条 · 完整前件与应办分支](条文补录14006.lean#L79) · [第 32 条 · 机构身份与应办事项记录](条文补录14023.lean#L514) · [第 33 条 · 并列主体的禁止行为](条文补录14027.lean#L26) · [第 34 条 · 两处明示条件及对应事项核对](条文补录14005.lean#L30) · [第 35 条 · 逐项要求的履行记录](条文补录14011.lean#L12) · [第 36 条 · 机构身份与应办事项记录](条文补录14023.lean#L532) · [37](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L11) · [第 38 条 · 处分对象与直接责任核对](条文补录14008.lean#L43) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [40](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L29) · [第 41 条 · 责令事项及前提核对](条文补录14007.lean#L119) · [第 42 条 · 责令事项及前提核对](条文补录14007.lean#L137) · [第 43 条 · 后续条件和初始情形分开核对](条文补录14005.lean#L48) · [第 44 条 · 同一地方版本的明示违项条件](条文补录29101.lean#L12) · [第 45 条 · 处罚条件及认定核对](条文补录14007.lean#L155) · [第 46 条 · 何时开始施行](条文补录14201.lean#L112) |
| [昌吉回族自治州城乡规划条例](原文/昌吉回族自治州城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e) | 58 | [1](昌吉回族自治州城乡规划条例.lean#L11) · [2](昌吉回族自治州城乡规划条例.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [5](昌吉回族自治州城乡规划条例.lean#L40) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 义务履行逐份记录核对](条文补录14806.lean#L12) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 组织实施主体](条文补录2201.lean#L103) · [第 10 条 · 分项义务](条文补录301.lean#L14) · [第 11 条 · 分项义务](条文补录301.lean#L36) · [第 12 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 15 条 · 日数余量](条文补录001.lean#L111) · [第 16 条 · 日数余量](条文补录001.lean#L125) · [第 17 条 · 分句条件义务](条文补录601.lean#L92) · [第 18 条 · 义务](行为规范001.lean#L92) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 可选行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 周期办理](条文补录1201.lean#L52) · [第 22 条 · 单项禁止记录核对](条文补录14801.lean#L12) · [第 23 条 · 制定编制主体](条文补录2201.lean#L116) · [第 24 条 · 阶段义务](条文补录501.lean#L54) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 26 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 27 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 28 条 · 依规办理核对](条文补录3801.lean#L12) · [第 29 条 · 分句条件义务](条文补录601.lean#L105) · [30](昌吉回族自治州城乡规划条例.lean#L54) · [第 31 条 · 条件义务](条文补录401.lean#L80) · [第 32 条 · 期限余量](数值规则.lean#L24) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 34 条 · 阶段义务](条文补录501.lean#L67) · [第 35 条 · 义务](行为规范001.lean#L96) · [第 36 条 · 任一情形](条文补录001.lean#L140) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 38 条 · 条件义务](条文补录401.lean#L93) · [第 39 条 · 阶段义务](条文补录501.lean#L80) · [第 40 条 · 义务](行为规范001.lean#L100) · [第 41 条 · 主体许可行为](条文补录901.lean#L103) · [第 42 条 · 条件许可行为](条文补录901.lean#L116) · [第 43 条 · 分句条件义务](条文补录601.lean#L131) · [第 44 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 45 条 · 完整前件与应办分支](条文补录14803.lean#L11) · [46](昌吉回族自治州城乡规划条例.lean#L81) · [47](昌吉回族自治州城乡规划条例.lean#L99) · [第 48 条 · 数量下限](条文补录101.lean#L150) · [第 49 条 · 倍数罚款](条文补录101.lean#L161) · [第 50 条 · 责令改正主体](条文补录2201.lean#L129) · [第 51 条 · 责令事项核对](条文补录2601.lean#L12) · [52](昌吉回族自治州城乡规划条例.lean#L121) · [第 53 条 · 倍数罚款](条文补录101.lean#L175) · [54](昌吉回族自治州城乡规划条例.lean#L135) · [第 55 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 56 条 · 刑事责任分支](条文补录14807.lean#L13) · [第 57 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 58 条 · 何时开始施行](条文补录14201.lean#L126) |
| [昌吉回族自治州天山天池风景名胜区保护管理条例](原文/昌吉回族自治州天山天池风景名胜区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](昌吉回族自治州天山天池风景名胜区保护管理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 分项义务](条文补录301.lean#L59) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 鼓励事项](条文补录1501.lean#L96) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 12 条 · 规划方案核对](条文补录1401.lean#L39) · [第 13 条 · 及时办理](条文补录1201.lean#L65) · [第 14 条 · 义务](行为规范001.lean#L107) · [第 15 条 · 并列行为核对](条文补录2301.lean#L40) · [16](昌吉回族自治州天山天池风景名胜区保护管理条例.lean#L25) · [第 17 条 · 鼓励事项](条文补录1501.lean#L110) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 21 条 · 禁止行为](条文补录001.lean#L156) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 24 条 · 并列两项任务](条文补录1101.lean#L26) · [第 25 条 · 并列时效核对](条文补录2301.lean#L54) · [26](昌吉回族自治州天山天池风景名胜区保护管理条例.lean#L39) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 29 条 · 何时开始施行](条文补录14201.lean#L140) |
| [昌吉回族自治州居住区公共服务配套设施建设管理条例](原文/昌吉回族自治州居住区公共服务配套设施建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181994cc0a101994cdd545d0091) | 25 | [1](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L59) · [2](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L73) · [3](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L87) · [4](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L102) · [5](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L116) · [6](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L131) · [7](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L146) · [8](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L162) · [9](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L179) · [10](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L195) · [11](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L210) · [12](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L225) · [13](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L242) · [14](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L257) · [15](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L271) · [16](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L285) · [17](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L299) · [18](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L313) · [19](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L11) · [20](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L327) · [21](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L27) · [22](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L341) · [23](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L355) · [24](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L369) · [25](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L383) |
| [昌吉回族自治州居家养老服务条例](原文/昌吉回族自治州居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L71) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 4 条 · 适用语境与履行义务](条文补录14032.lean#L470) · [第 5 条 · 机构身份与应办事项记录](条文补录14023.lean#L550) · [第 6 条 · 指定主体实际经办的核对](条文补录14020.lean#L146) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L80) · [第 8 条 · 列举事项的分项归属](条文补录14011.lean#L29) · [第 9 条 · 适用语境与履行义务](条文补录14032.lean#L487) · [第 10 条 · 工作措施与目标分列核对](条文补录14025.lean#L202) · [第 11 条 · 机构身份与应办事项记录](条文补录14023.lean#L568) · [12](昌吉回族自治州居家养老服务条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14023.lean#L586) · [第 14 条 · 机构身份与应办事项记录](条文补录14023.lean#L604) · [15](昌吉回族自治州居家养老服务条例.lean#L28) · [第 16 条 · 机构身份与应办事项记录](条文补录14023.lean#L622) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 18 条 · 机构身份与应办事项记录](条文补录14023.lean#L640) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 20 条 · 机构身份与应办事项记录](条文补录14023.lean#L658) · [第 21 条 · 机构身份与应办事项记录](条文补录14023.lean#L676) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 23 条 · 处分对象及认定核对](条文补录14007.lean#L173) · [第 24 条 · 刑事责任分支](条文补录14030.lean#L26) · [第 25 条 · 责令事项及前提核对](条文补录14007.lean#L191) · [第 26 条 · 转引依据与办理记录](条文补录14019.lean#L58) · [第 27 条 · 何时开始施行](条文补录14201.lean#L154) |
| [昌吉回族自治州居民燃气安全管理条例](原文/昌吉回族自治州居民燃气安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4) | 23 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L86) · [第 3 条 · 机构身份与应办事项记录](条文补录14023.lean#L694) · [第 4 条 · 指定主体实际经办的核对](条文补录14020.lean#L163) · [第 5 条 · 机构身份与应办事项记录](条文补录14023.lean#L712) · [第 6 条 · 机构身份与应办事项记录](条文补录14023.lean#L730) · [7](昌吉回族自治州居民燃气安全管理条例.lean#L11) · [第 8 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 9 条 · 按项核对办理要求](条文补录14016.lean#L12) · [第 10 条 · 机构身份与应办事项记录](条文补录14023.lean#L748) · [第 11 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 13 条 · 完整前件与可选分支](条文补录14006.lean#L96) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L504) · [15](昌吉回族自治州居民燃气安全管理条例.lean#L26) · [第 16 条 · 适用语境与履行义务](条文补录14032.lean#L521) · [第 17 条 · 转引依据与办理记录](条文补录14019.lean#L74) · [第 18 条 · 适用语境与禁止行为](条文补录14032.lean#L538) · [第 19 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 20 条 · 处分对象及认定核对](条文补录14007.lean#L209) · [第 21 条 · 责令事项及前提核对](条文补录14007.lean#L227) · [第 22 条 · 转引依据与办理记录](条文补录14019.lean#L90) · [第 23 条 · 何时开始施行](条文补录14201.lean#L168) |
| [昌吉回族自治州平安建设促进条例](原文/昌吉回族自治州平安建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L119) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L101) · [第 3 条 · 并列工作原则逐项记录](条文补录14026.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14032.lean#L555) · [第 5 条 · 适用语境与履行义务](条文补录14032.lean#L572) · [第 6 条 · 机构身份与应办事项记录](条文补录14023.lean#L766) · [第 7 条 · 机构身份与应办事项记录](条文补录14023.lean#L784) · [第 8 条 · 同句分段核对义务与可选行为](条文补录14024.lean#L84) · [9](昌吉回族自治州平安建设促进条例.lean#L55) · [第 10 条 · 正向行为及其限定核对](条文补录14805.lean#L12) · [第 11 条 · 适用语境与履行义务](条文补录14032.lean#L589) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 13 条 · 适用语境与履行义务](条文补录14032.lean#L606) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L623) · [第 15 条 · 适用语境与履行义务](条文补录14032.lean#L640) · [16](昌吉回族自治州平安建设促进条例.lean#L11) · [第 17 条 · 机构身份与应办事项记录](条文补录14023.lean#L802) · [18](昌吉回族自治州平安建设促进条例.lean#L28) · [第 19 条 · 机构身份与应办事项记录](条文补录14023.lean#L820) · [第 20 条 · 机构身份与应办事项记录](条文补录14023.lean#L838) · [第 21 条 · 适用语境与行使权利](条文补录14032.lean#L657) · [第 22 条 · 完整前件与应办分支](条文补录14006.lean#L113) · [第 23 条 · 处分对象及认定核对](条文补录14007.lean#L245) · [第 24 条 · 转引依据与办理记录](条文补录14019.lean#L106) · [第 25 条 · 何时开始施行](条文补录14201.lean#L182) |
| [昌吉回族自治州文明行为促进条例](原文/昌吉回族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L137) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L116) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [4](昌吉回族自治州文明行为促进条例.lean#L11) · [第 5 条 · 属地管辖及办理职责核对](条文补录14022.lean#L11) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 7 条 · 适用语境与履行义务](条文补录14032.lean#L674) · [第 8 条 · 适用语境与履行义务](条文补录14032.lean#L691) · [第 9 条 · 列举事项的分项归属](条文补录14011.lean#L46) · [第 10 条 · 列举事项的分项归属](条文补录14011.lean#L63) · [第 11 条 · 列举事项的分项归属](条文补录14011.lean#L80) · [第 12 条 · 列举事项的分项归属](条文补录14011.lean#L97) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L708) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L283) · [第 16 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L145) · [第 17 条 · 列明手段与对应事项核对](条文补录14017.lean#L26) · [第 18 条 · 指定主体实际经办的核对](条文补录14020.lean#L180) · [第 19 条 · 适用语境与履行义务](条文补录14032.lean#L725) · [20](昌吉回族自治州文明行为促进条例.lean#L34) · [第 21 条 · 办理程度核对](条文补录14029.lean#L13) · [第 22 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 23 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L131) · [第 24 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 26 条 · 处分对象及认定核对](条文补录14007.lean#L263) · [第 27 条 · 追责前提及认定核对](条文补录14007.lean#L281) · [28](施行日期.lean#L1) |
| [昌吉回族自治州煤矿安全智能化建设促进条例](原文/昌吉回族自治州煤矿安全智能化建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6) | 17 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L131) · [第 3 条 · 并列工作原则逐项记录](条文补录14026.lean#L29) · [4](昌吉回族自治州煤矿安全智能化建设促进条例.lean#L11) · [第 5 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [6](昌吉回族自治州煤矿安全智能化建设促进条例.lean#L28) · [第 7 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 8 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 9 条 · 机构身份与应办事项记录](条文补录14023.lean#L856) · [第 10 条 · 两项措施逐项核对](条文补录14025.lean#L221) · [第 11 条 · 可选行为及其限定核对](条文补录14028.lean#L44) · [第 12 条 · 工作措施与目标分列核对](条文补录14025.lean#L240) · [第 13 条 · 工作措施与目标分列核对](条文补录14025.lean#L259) · [第 14 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L32) · [第 15 条 · 处分对象及认定核对](条文补录14007.lean#L299) · [第 16 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 17 条 · 何时开始施行](条文补录14201.lean#L196) |
| [江布拉克景区保护管理条例](原文/江布拉克景区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L155) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14018.lean#L30) · [3](江布拉克景区保护管理条例.lean#L59) · [第 4 条 · 多项原则分项复核](条文补录14014.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14020.lean#L197) · [第 6 条 · 转引依据与办理记录](条文补录14019.lean#L122) · [第 7 条 · 明列事项的承办核对](条文补录14015.lean#L12) · [8](江布拉克景区保护管理条例.lean#L11) · [第 9 条 · 指定事件之后的办理记录](条文补录14013.lean#L26) · [第 10 条 · 机构身份与应办事项记录](条文补录14023.lean#L874) · [第 11 条 · 适用语境与履行义务](条文补录14032.lean#L742) · [第 12 条 · 同一义务下的连续要求记录](条文补录14001.lean#L300) · [第 13 条 · 机构身份与应办事项记录](条文补录14023.lean#L892) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L317) · [第 16 条 · 明示办理依据和办理记录](条文补录14802.lean#L12) · [17](江布拉克景区保护管理条例.lean#L30) · [第 18 条 · 适用语境与履行义务](条文补录14032.lean#L759) · [第 19 条 · 完整前件与应办分支](条文补录14006.lean#L130) · [第 20 条 · 适用语境与履行义务](条文补录14032.lean#L776) · [第 21 条 · 适用语境与履行义务](条文补录14032.lean#L793) · [第 22 条 · 责令事项及前提核对](条文补录14007.lean#L317) · [第 23 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 24 条 · 处分对象及认定核对](条文补录14007.lean#L335) · [第 25 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 26 条 · 转引依据与办理记录](条文补录14019.lean#L138) · [第 27 条 · 何时开始施行](条文补录14201.lean#L210) |
