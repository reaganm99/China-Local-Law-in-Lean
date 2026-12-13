# 汕头市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 879 / 879 个可计条号，其中 855 条涉及具体规则，另有 24 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [汕头市专利保护和促进条例](https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa)

索引公布日 2021-10-09，施行日 2021-11-01。

> 第二十九条　市、区（县)人民政府应当加强对专利人才的培养和引进，鼓励教育机构、社会机构提供专利相关知识培训，为专利人才培养提供社会服务。

[第 29 条 · 专利人才的培养和引进 · 查看 Lean 形式化](汕头市专利保护和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利人才的培养和引进。市、区、县人民政府承担加强培养和引进的义务，教育机构和社会机构属于提供相关知识培训与人才培养服务的鼓励对象。 -/
inductive Article29Actor where
  | municipalGovernment | districtGovernment | countyGovernment
  | educationalInstitution | socialInstitution | other

def article29MustStrengthenTrainingAndRecruitment : Article29Actor → Bool
  | .municipalGovernment | .districtGovernment | .countyGovernment => true
  | _ => false

def article29EncouragedTrainingAndSupport : Article29Actor → Bool
  | .educationalInstitution | .socialInstitution => true
  | _ => false

theorem article29MunicipalAndCountyDuties :
    article29MustStrengthenTrainingAndRecruitment .municipalGovernment = true ∧
    article29MustStrengthenTrainingAndRecruitment .countyGovernment = true := ⟨rfl, rfl⟩

example : article29EncouragedTrainingAndSupport .educationalInstitution = true := rfl
example : article29MustStrengthenTrainingAndRecruitment .socialInstitution = false := rfl
```

</details>

### [汕头市人民代表大会常务委员会立法听证条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb)

索引公布日 2003-11-27，施行日 2004-01-01。

> 第二条　市人民代表大会常务委员会（以下简称常委会）的立法听证工作，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](汕头市人民代表大会常务委员会立法听证条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。条例适用于市人大常委会的立法听证工作。 -/
def hearingScope (standingCommittee legislativeHearing : Bool) : Bool :=
  standingCommittee && legislativeHearing

theorem HearingScopeRule (standingCommittee : Bool) : hearingScope standingCommittee false = false := by
  simp [hearingScope]

example : hearingScope true true = true := by decide
example : hearingScope true false = false := by decide
```

</details>

> 第三条　本条例下列用语的含义为：
> "听证"，是指常委会、市人民代表大会专门委员会（以下简称专门委员会）、常委会工作委员会（以下简称工作委员会）在立法工作中，按照本条例的规定，以听证会的形式收
> 集信息、听取意见的活动。
> "听证机构"，是指举行听证会的常委会、专门委员会或工作委员会。
> "听证人"，是指出席听证会的常委会、专门委员会、工作委员会的人员。
> "主持人"，是指听证机构中负责主持听证会议的人员。
> "陈述人"，是指参加听证会或者以其他形式陈述与听证事项有关事实、意见和建议的公民、法人或其他组织。

[第 3 条 · 听证机构定义 · 查看 Lean 形式化](汕头市人民代表大会常务委员会立法听证条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 听证机构定义。举行听证会的常委会、专门委员会或工作委员会为听证机构。 -/
def hearingBody (holdsHearing standingCommittee specialCommittee workingCommittee : Bool) : Bool :=
  holdsHearing && (standingCommittee || specialCommittee || workingCommittee)

theorem HearingBodyRule (standingCommittee workingCommittee : Bool) : hearingBody false standingCommittee true workingCommittee = false := by
  simp [hearingBody]

example : hearingBody true false true false = true := by decide
example : hearingBody false false true false = false := by decide
```

</details>

> 第五条　听证应当遵循客观、平等、公正、公开的原则。
> 听证活动应当公开进行，新闻媒体可以报道，但依法不予公开的除外。

[第 5 条 · 公开听证 · 查看 Lean 形式化](汕头市人民代表大会常务委员会立法听证条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开听证。听证原则上公开进行，依法不予公开的除外。 -/
def publicHearingRequired (hearing lawfulNonpublic : Bool) : Bool :=
  hearing && !lawfulNonpublic

theorem PublicHearingRequiredRule (hearing : Bool) : publicHearingRequired hearing true = false := by
  simp [publicHearingRequired]

example : publicHearingRequired true false = true := by decide
example : publicHearingRequired true true = false := by decide
```

</details>

> 第九条　常委会举行听证会，在常委会组成人员中确定听证人。听证人的人数不得少于常委会组成人员四分之一。
> 专门委员会、工作委员会举行听证会，在委员会中确定听证人，并可邀请常委会组成人员或有关委员会的负责人作为听证人。

[第 9 条 · 常委会举行听证会的人数下限 · 查看 Lean 形式化](汕头市人民代表大会常务委员会立法听证条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会举行听证会的人数下限。常委会举行听证会时，听证人数不得少于其组成人数的四分之一。 -/
def hearingMinimum (members hearers : Nat) : Bool :=
  decide (members ≤ 4 * hearers)

theorem HearingMinimumRule  : hearingMinimum 8 2 = true := by
  decide

example : hearingMinimum 8 2 = true := by decide
example : hearingMinimum 9 2 = false := by decide
```

</details>

> 第十六条　有关组织和个人对确定的陈述人身份或者利害关系各方陈述人的人数有异议的，可以在举行听证会七日前向听证机构提出，由听证机构决定是否变更。

[第 16 条 · 对陈述人安排提出异议的时间与对象 · 查看 Lean 形式化](汕头市人民代表大会常务委员会立法听证条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对陈述人安排提出异议的时间与对象。对确定的陈述人身份或各方陈述人人数有异议，可以在听证会七日前向听证机构提出。 -/
def hearingObjection (eligibleGround toHearingBody : Bool) (daysBefore : Nat) : Bool :=
  eligibleGround && toHearingBody && decide (7 ≤ daysBefore)

theorem HearingObjectionRule (eligibleGround : Bool) (daysBefore : Nat) : hearingObjection eligibleGround false daysBefore = false := by
  simp [hearingObjection]

example : hearingObjection true true 7 = true := by decide
example : hearingObjection true true 6 = false := by decide
```

</details>

> 第二十一条　有关公民、法人或其他组织可以在举行听证会七日前向听证机构提出旁听申请，由听证机构根据举行听证会的具体情况，确定听证会旁听人员，并在举行听证会三日前通知其凭旁听证参加旁听。

[第 21 条 · 旁听申请期限及受理对象 · 查看 Lean 形式化](汕头市人民代表大会常务委员会立法听证条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旁听申请期限及受理对象。有关公民、法人或其他组织可在听证会七日前向听证机构申请旁听。 -/
def observationApplication (toHearingBody : Bool) (daysBefore : Nat) : Bool :=
  toHearingBody && decide (7 ≤ daysBefore)

theorem ObservationApplicationRule (toHearingBody : Bool) : observationApplication toHearingBody 6 = false := by
  simp [observationApplication]

example : observationApplication true 7 = true := by decide
example : observationApplication true 6 = false := by decide
```

</details>

> 第二十七条　陈述人一次发言的时间由主持人确定，陈述人应在规定的时限内完成陈述，但主持人根据情况可以决定适当延长其发言时间。

[第 27 条 · 一次发言时间 · 查看 Lean 形式化](汕头市人民代表大会常务委员会立法听证条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一次发言时间。陈述应在主持人确定的时限内完成，主持人可决定适当延长。 -/
def statementTime (initialLimit authorizedExtension elapsed : Nat) : Bool :=
  decide (elapsed ≤ initialLimit + authorizedExtension)

theorem StatementTimeRule  : statementTime 10 0 11 = false := by
  decide

example : statementTime 10 2 12 = true := by decide
example : statementTime 10 0 11 = false := by decide
```

</details>

### [汕头市人民代表大会常务委员会讨论决定重大事项规定](https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca)

索引公布日 2020-04-03，施行日 2020-05-01。

> 第九条　对提请审议的重大事项的议案，市人大常委会应当在四个月内予以讨论、决定，情形复杂的，经主任会议决定可以适当延长期限；对提请审议的重大事项的报告，市人大常委会一般在两个月内予以讨论，可以提出审议意见、建议。但对于情况紧急的重大事项，市人大常委会应当及时讨论、决定。
> 有关重大事项的决议、决定草案，应当由主任会议、市人民代表大会有关专门委员会提出，并向市人大常委会会议作出说明。

[第 9 条 · 第九条第一款关于非紧急议案的期限规则 · 查看 Lean 形式化](汕头市人民代表大会常务委员会讨论决定重大事项规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条第一款关于非紧急议案的期限规则。普通期限为四个月；情形复杂且经主任会议决定的，可以适当延期。 -/
def motionWithinPeriod (months : Nat) (complex approved : Bool)
    (withinGrantedExtension : Bool) : Bool :=
  decide (months ≤ 4) || (complex && approved && withinGrantedExtension)

theorem afterOrdinaryPeriodRequiresGrantedExtension
    (months : Nat) (late : ¬ months ≤ 4) (complex approved within : Bool) :
    motionWithinPeriod months complex approved within = (complex && approved && within) := by
  simp [motionWithinPeriod, late]

example : motionWithinPeriod 4 false false false = true := by decide
example : motionWithinPeriod 5 true true true = true := by decide
example : motionWithinPeriod 5 true false true = false := by decide
example : motionWithinPeriod 5 true true false = false := by decide
```

</details>

> 第十二条　市人大常委会对重大事项作出的决议、决定，有关机关应当严格执行，并在决议、决定规定的期限内向市人大常委会报告执行情况。执行情况可以在年度工作报告中集中报告，或者在有关专项工作报告中报告，对需要较长时间办理的，可以分阶段报告。
> 市人大常委会讨论重大事项的报告，提出审议意见、建议的，经主任会议决定，由市人大常委会办公室将审议意见、建议转送报告机关。报告机关应当自收到审议意见、建议之日起三个月内向市人大常委会报告办理结果。

[第 12 条 · 第十二条第二款关于收到审议意见、建议后的办理结果报告 · 查看 Lean 形式化](汕头市人民代表大会常务委员会讨论决定重大事项规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第二款关于收到审议意见、建议后的办理结果报告。报告机关自收到转送的审议意见、建议之日起三个月内向市人大常委会报告办理结果。 -/
def resultReportWithinPeriod (received reported : Bool) (monthsSinceReceipt : Nat) : Bool :=
  received && reported && decide (monthsSinceReceipt ≤ 3)

theorem lateResultReportFailsPeriodCheck (months : Nat) (late : ¬ months ≤ 3) :
    resultReportWithinPeriod true true months = false := by
  simp [resultReportWithinPeriod, late]

example : resultReportWithinPeriod true true 3 = true := by decide
example : resultReportWithinPeriod true true 4 = false := by decide
example : resultReportWithinPeriod true false 2 = false := by decide
```

</details>

### [汕头市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a)

索引公布日 2023-08-03，施行日 2023-10-01。

> 第十三条　常务委员会办事机构应当在常务委员会举行会议的七日前，将会议日程和议程草案发送常务委员会组成人员和列席人员，会议有关资料应当提前发送常务委员会组成人员。
> 临时召集的会议不适用前款规定。

[第 13 条 · 会议通知与临时会议例外 · 查看 Lean 形式化](汕头市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议通知与临时会议例外。常规会议的日程和议程草案至少提前七日发送组成人员及列席人员，相关资料提前发送组成人员。 -/
def meetingNoticeComplies (temporary sentToBoth materialsSentEarly : Bool) (daysBefore : Nat) : Bool :=
  temporary || (sentToBoth && decide (7 ≤ daysBefore) && materialsSentEarly)

theorem meetingNoticeCompliesRule (sentToBoth materialsSentEarly : Bool) (daysBefore : Nat) : meetingNoticeComplies true sentToBoth materialsSentEarly daysBefore = true := by
  rfl

example : meetingNoticeComplies false true true 7 = true := by decide
example : meetingNoticeComplies false true true 6 = false := by decide
```

</details>

> 第二十五条　提请批准国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会审查，也可以同时交其他有关专门委员会审查，由财政经济委员会向常务委员会会议提出审查结果的报告。有关专门委员会的审查意见印发常务委员会会议。
> 国民经济和社会发展规划纲要、计划的调整方案应当在常务委员会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查。
> 预算调整初步方案、决算草案应当在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查。

[第 25 条 · 全体会议审查前的财政经济委员会初审期限 · 查看 Lean 形式化](汕头市人民代表大会常务委员会议事规则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全体会议审查前的财政经济委员会初审期限。规划纲要或计划调整方案至少提前四十五日送交初审，预算调整初步方案或决算草案至少提前三十日。 -/
def preliminaryReviewTimely (planAdjustment : Bool) (daysBefore : Nat) : Bool :=
  decide ((if planAdjustment then 45 else 30) ≤ daysBefore)

theorem preliminaryReviewTimelyRule  : preliminaryReviewTimely false 30 = true ∧ preliminaryReviewTimely true 30 = false := by
  decide

example : preliminaryReviewTimely true 45 = true := by decide
example : preliminaryReviewTimely false 29 = false := by decide
```

</details>

> 第二十六条　列入常务委员会会议议程的议案、议案修正案，在交付表决前，提议案人要求撤回的，经主任会议同意，并向常务委员会报告，会议对该议案、议案修正案的审议即行终止。

[第 26 条 · 议案以及议案修正案撤回 · 查看 Lean 形式化](汕头市人民代表大会常务委员会议事规则.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案以及议案修正案撤回。已列入会议议程、尚未交付表决，提议案人请求撤回，经主任会议同意且向常委会报告后，审议终止。 -/
def motionReviewEnds (onAgenda beforeVote requested agreed reported : Bool) : Bool :=
  beforeVote && onAgenda && requested && agreed && reported

theorem motionReviewEndsRule (onAgenda requested agreed reported : Bool) : motionReviewEnds onAgenda false requested agreed reported = false := by
  rfl

example : motionReviewEnds true true true true true = true := by decide
example : motionReviewEnds true true true true false = false := by decide
```

</details>

> 第三十七条　常务委员会听取的专项工作报告、国民经济和社会发展计划执行情况的报告、预算执行情况的报告、审计工作报告、国有资产管理情况报告、执法检查报告、专题调研报告及其审议意见，市人民政府、市监察委员会、市中级人民法院、市人民检察院对审议意见的研究处理情况或者执行决议情况的报告，向市人民代表大会代表通报并向社会公布。

[第 37 条 · 报告及审议意见的通报和公开 · 查看 Lean 形式化](汕头市人民代表大会常务委员会议事规则.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告及审议意见的通报和公开。常委会听取的列举报告及其审议意见，以及四机关办理情况报告，须通报代表并向社会公布 -/
inductive StandingReport where
  | specialWork | plan | budget | audit | stateAssets | enforcementInspection | research

inductive FollowupBody where
  | government | supervisoryCommission | intermediateCourt | procuratorate | other

inductive FollowupSubject where
  | handlingOpinions | implementingResolution | other

inductive DisclosureDocument where
  | report (kind : StandingReport)
  | deliberationOpinion (onReport : StandingReport)
  | followup (body : FollowupBody) (subject : FollowupSubject)

def notifyRepresentativesAndPublish : DisclosureDocument → Bool
  | .report _ | .deliberationOpinion _ => true
  | .followup .other _ | .followup _ .other => false
  | .followup _ _ => true

theorem courtImplementationDisclosed :
    notifyRepresentativesAndPublish (.followup .intermediateCourt .implementingResolution) =
      true := rfl

example : notifyRepresentativesAndPublish (.deliberationOpinion .audit) = true := rfl
example : notifyRepresentativesAndPublish (.followup .other .handlingOpinions) = false := rfl
```

</details>

> 第四十二条　列入常务委员会会议的质询案，在未作出答复前，提质询案人要求撤回的，经主任会议同意，对该质询案的审议即行终止。

[第 42 条 · 质询案撤回 · 查看 Lean 形式化](汕头市人民代表大会常务委员会议事规则.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案撤回。质询案列入会议且未作答复，提质询案人提出撤回并经主任会议同意，审议终止。 -/
def inquiryReviewEnds (listed unanswered requested agreed : Bool) : Bool :=
  agreed && listed && unanswered && requested

theorem inquiryReviewEndsRule (listed unanswered requested : Bool) : inquiryReviewEnds listed unanswered requested false = false := by
  rfl

example : inquiryReviewEnds true true true true = true := by decide
example : inquiryReviewEnds true false true true = false := by decide
```

</details>

### [汕头市城市市容环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e)

索引公布日 2026-10-08，施行日 2026-12-01。

> 第三条　城市市容环境卫生管理工作遵循统一领导、属地管理、分级负责、部门协调、公众参与、社会监督的原则，实行科学化、规范化、精细化的管理。

[第 3 条 · 市容环卫管理原则 · 查看 Lean 形式化](汕头市城市市容环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环卫管理原则。管理应同时遵循六项原则，并实行科学化、规范化、精细化管理。 -/
def sanitationManagement (unified territorial tiered coordinated participation oversight
    scientific standardized refined : Bool) : Bool :=
  unified && territorial && tiered && coordinated && participation && oversight &&
    scientific && standardized && refined

theorem socialOversightRequired (u t l c p s n r : Bool) :
    sanitationManagement u t l c p false s n r = false := by
  simp [sanitationManagement]

example : sanitationManagement true true true true true true true true true = true := rfl
example : sanitationManagement true true true true true true true false true = false := rfl
```

</details>

> 第四十条　本条例自2026年12月1日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [汕头市基础教育投入保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302)

索引公布日 2008-12-22。

> 第五条　基础教育投入来源：
> （一）市、区（县）人民政府的财政拨款，主要包括：年度预算安排的资金，国家、省、市转移支付用于基础教育的资金，教育费附加，地方教育附加费中用于基础教育的部分；
> （二）非义务教育阶段学校依法收取的学杂费、保教费、借读费；
> （三）基础教育学校通过兴办校办产业、开展勤工俭学和社会服务等形式获取的收入（包括校办产业减免的税、费部分）；
> （四）社会组织、企业、华侨、港澳台同胞和其他个人的捐赠；
> （五）法律、法规允许的其他基础教育投入。

[第 5 条 · 基础教育投入来源 · 查看 Lean 形式化](汕头市基础教育投入保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基础教育投入来源。区分前四项列举来源和第五项法律法规允许的其他投入，学校收费须处于非义务教育阶段且依法收取。 -/
inductive EducationFunding
  | fiscalAppropriation
  | schoolFees (nonCompulsory lawful : Bool)
  | schoolActivities
  | donation
  | other (legallyPermitted : Bool)

def isEducationFundingSource : EducationFunding → Bool
  | .fiscalAppropriation | .schoolActivities | .donation => true
  | .schoolFees nonCompulsory lawful => nonCompulsory && lawful
  | .other legallyPermitted => legallyPermitted

theorem compulsoryFeesExcluded (lawful : Bool) :
    isEducationFundingSource (.schoolFees false lawful) = false := rfl

example : isEducationFundingSource (.schoolFees true true) = true := rfl
example : isEducationFundingSource (.other false) = false := rfl
```

</details>

### [汕头市市政设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e)

索引公布日 2006-10-18。

> 第四十九条　本条例下述用语的含义为：
> （一）"市政设施"，包括城市道路、城市排水设施和城市道路照明设施及其他设施；
> （二）"城市道路"，是指城市供车辆、行人通行的具备一定技术条件的道路、桥梁及其附属设施，包括机动车道、非机动车道、人行步道、地下通道、隔离带、绿化带、路肩、路坡、广场、公共停车站场、桥梁（含立交桥、人行天桥、高架桥）、涵洞（箱涵）、隧道等；
> （三）"城市排水设施"，是指接纳、输送城市雨水和污水的市政管网、沟渠、出水口、下水道检查井、雨水井、沟井盖、泵站、启闭器等；
> （四）"城市道路照明设施"，是指用于城市道路（含里巷、住宅小区、桥梁、隧道、广场、公共停车站场）、不售票的公园和公共绿地等处的路灯配电室、变压器、配电箱、灯杆、灯具、地上地下管线、工作井以及照明附属设备等；
> （五）"中心镇"，是指根据省规定标准和程序核准为中心镇的建制镇；
> （六）"以上"、"以下"，均包括本数。

[第 49 条 · 市政设施、中心镇和数量界限的定义 · 查看 Lean 形式化](汕头市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施、中心镇和数量界限的定义。城市道路、城市排水设施和城市道路照明设施纳入市政设施。中心镇须为按省规定标准和程序核准的建制镇。以上、以下均含本数。 -/
inductive Article49Facility where
  | urbanRoad | urbanDrainage | urbanRoadLighting
  | other (qualifies : Bool)

def article49MunicipalFacility : Article49Facility → Bool
  | .urbanRoad | .urbanDrainage | .urbanRoadLighting => true
  | .other qualifies => qualifies

def article49CentralTown (establishedTown provinciallyApproved : Bool) : Bool :=
  establishedTown && provinciallyApproved

def article49AtLeast (value bound : Nat) : Prop := bound ≤ value

def article49AtMost (value bound : Nat) : Prop := value ≤ bound

theorem article49BothBoundsIncludeEndpoint (bound : Nat) :
    article49AtLeast bound bound ∧ article49AtMost bound bound :=
  ⟨Nat.le_refl bound, Nat.le_refl bound⟩

example : article49MunicipalFacility .urbanDrainage = true := rfl
example : article49CentralTown true false = false := rfl
example : ¬ article49AtLeast 4 5 := by
  unfold article49AtLeast
  decide
```

</details>

### [汕头市殡葬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014)

索引公布日 2010-12-15。

> 第十五条　提供殡葬服务收取的运尸费、火化费、骨灰寄存费等应根据实际服务项目收取，并按市、县物价部门核定的标准执行。收费标准应予公布。

[第 15 条 · 殡葬服务收费 · 查看 Lean 形式化](汕头市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 殡葬服务收费。按实际服务项目及市、县物价部门核定标准收费，并公布收费标准。 -/
def serviceChargeComplies (actualService approvedRate ratePublished : Bool) : Bool :=
  ratePublished && actualService && approvedRate

theorem serviceChargeCompliesRule (actualService approvedRate : Bool) : serviceChargeComplies actualService approvedRate false = false := by
  rfl

example : serviceChargeComplies true true true = true := by decide
example : serviceChargeComplies false true true = false := by decide
```

</details>

> 第二十二条　严格限制公墓墓穴的占地面积。埋葬骨灰的单人墓穴或者双人合葬墓穴占地面积不得超过一平方米；埋葬遗体的，单人墓穴占地面积不得超过四平方米，双人合葬墓穴占地面积不得超过六平方米。

[第 22 条 · 公墓墓穴占地面积上限 · 查看 Lean 形式化](汕头市殡葬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公墓墓穴占地面积上限。骨灰单人墓及双人合葬墓均至多一平方米，遗体单人墓至多四平方米，遗体双人合葬墓至多六平方米。面积以平方厘米输入。 -/
def graveAreaComplies (ashes jointGrave : Bool) (areaSqCm : Nat) : Bool :=
  decide (areaSqCm ≤ if ashes then 10000 else if jointGrave then 60000 else 40000)

theorem graveAreaCompliesRule (areaSqCm : Nat) : graveAreaComplies true true areaSqCm = graveAreaComplies true false areaSqCm := by
  rfl

example : graveAreaComplies false true 60000 = true := by decide
example : graveAreaComplies false false 40001 = false := by decide
```

</details>

> 第四十一条　本条例所称的"丧事承办人"，是指死者的继承人或生前所在单位；死者没有继承人的，其遗赠扶养人或者生前所在单位或者临终居住地的居（村）民委员会是其丧事承办人。
> 本条例中所称的"以上"、"以下"罚款，均包括本数。

[第 41 条 · 丧事承办人认定 · 查看 Lean 形式化](汕头市殡葬管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 丧事承办人认定。继承人或死者生前所在单位符合定义；无继承人时，遗赠扶养人和临终居住地居村民委员会也符合。 -/
def isFuneralOrganizer (formerEmployer heir noHeirs supportBenefactor localCommittee : Bool) : Bool :=
  formerEmployer || heir || (noHeirs && (supportBenefactor || localCommittee))

theorem isFuneralOrganizerRule (heir noHeirs supportBenefactor localCommittee : Bool) : isFuneralOrganizer true heir noHeirs supportBenefactor localCommittee = true := by
  rfl

example : isFuneralOrganizer false false true false true = true := by decide
example : isFuneralOrganizer false false false true true = false := by decide
```

</details>

### [汕头市河长制条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第八条　市、区（县）、镇（街道）级河长制工作机构为本级总河长、河长的办事机构，承担河长制工作日常事务。市、区（县）级河长制工作机构设在同级人民政府水行政主管部门。

[第 8 条 · 河长制工作机构设置及分工 · 查看 Lean 形式化](汕头市河长制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长制工作机构设置及分工。三类层级工作机构为同级总河长、河长的办事机构并承担日常事务，市和区县工作机构设在同级政府水行政主管部门。 -/
inductive RiverChiefLevel
  | city | districtCounty | townSubdistrict
  deriving DecidableEq

def riverChiefOfficeScope (level chiefLevel : RiverChiefLevel) (routineAffairs : Bool) : Bool :=
  decide (level = chiefLevel) && routineAffairs

def requiresSameLevelWaterDepartment : RiverChiefLevel → Bool
  | .city | .districtCounty => true
  | .townSubdistrict => false

theorem waterDepartmentPlacementAtCityAndCounty :
    requiresSameLevelWaterDepartment .city = true ∧
      requiresSameLevelWaterDepartment .districtCounty = true := by decide

example : riverChiefOfficeScope .townSubdistrict .townSubdistrict true = true := rfl
example : riverChiefOfficeScope .city .districtCounty true = false := rfl
```

</details>

### [汕头市潮汕菜特色品牌促进条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3)

索引公布日 2023-04-04，施行日 2023-05-01。

> 第一条　为了发挥潮汕菜特色品牌的引领作用，拓宽就业创业渠道，推进乡村振兴和"粤菜师傅"人才培养，促进潮汕菜产业发展，弘扬潮汕优秀饮食文化，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](汕头市潮汕菜特色品牌促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。宗旨包括就业创业、乡村振兴、产业发展及饮食文化传承。 -/
def cuisineObjectives (jobs rural industry heritage : Bool) : Bool :=
  jobs && rural && industry && heritage

theorem CuisineObjectivesRule (rural industry : Bool) : cuisineObjectives true rural industry false = false := by
  simp [cuisineObjectives]

example : cuisineObjectives true true true true = true := by decide
example : cuisineObjectives true false true true = false := by decide
```

</details>

> 第十条　市、区（县）人民政府应当组织农业农村、工业和信息化、商务、文化广电旅游体育等部门，规划建设"菜篮子"基地、预制菜产业园、品牌园区、电子商务产业园、直播带货孵化基地、美食街、文化旅游平台等潮汕菜集聚区，引导和支持潮汕菜经营者创建潮汕菜特色品牌，推动潮汕菜特色品牌集群化发展。

[第 10 条 · 集聚区规划 · 查看 Lean 形式化](汕头市潮汕菜特色品牌促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集聚区规划。市及区县政府承担组织有关部门规划建设潮汕菜集聚区的职责。 -/
def clusterPlanning (municipal districtOrCounty : Bool) : Bool :=
  municipal || districtOrCounty

theorem ClusterPlanningRule (municipal : Bool) : clusterPlanning municipal true = true := by
  simp [clusterPlanning]

example : clusterPlanning false true = true := by decide
example : clusterPlanning false false = false := by decide
```

</details>

### [汕头市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c)

索引公布日 2025-08-02，施行日 2025-09-01。

> 第一条　为了加强新时代爱国卫生工作，改善人居环境，预防控制疾病，提高人民群众健康水平，推进健康汕头建设，根据《中华人民共和国基本医疗卫生与健康促进法》、《中华人民共和国传染病防治法》、《广东省爱国卫生工作条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的人居环境与城市建设 · 查看 Lean 形式化](汕头市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的人居环境与城市建设。改善人居环境、推进健康汕头建设均属列明的宗旨。 -/
def urbanObjectives (livingEnvironment healthyCity : Bool) : Bool :=
  livingEnvironment && healthyCity

theorem UrbanObjectivesRule (healthyCity : Bool) : urbanObjectives false healthyCity = false := by
  simp [urbanObjectives]

example : urbanObjectives true true = true := by decide
example : urbanObjectives false true = false := by decide
```

</details>

> 第十七条　病媒生物预防控制工作实行单位责任制。
> 容易招致或者孳生病媒生物的场所和设施的经营者或者管理者应当指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施。
> 食品生产、加工、销售、仓储和粮食加工、储存以及餐饮服务等场所的经营者或者管理者应当配备防尘、防蝇、防鼠、防虫等相应设施设备，采取措施消除病媒生物及其孳生条件，将病媒生物密度控制在国家规定的标准范围内。

[第 17 条 · 场所经营者或管理者的人员指定 · 查看 Lean 形式化](汕头市爱国卫生条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所经营者或管理者的人员指定。符合条文场所条件时，经营者或管理者承担指定负责人员的义务。 -/
def designateResponsiblePerson (coveredSite operator manager : Bool) : Bool :=
  coveredSite && (operator || manager)

theorem DesignateResponsiblePersonRule (operator : Bool) : designateResponsiblePerson true operator true = true := by
  simp [designateResponsiblePerson]

example : designateResponsiblePerson true false true = true := by decide
example : designateResponsiblePerson false true true = false := by decide
```

</details>

> 第二十一条　违反本条例规定，在禁止吸烟场所或者区域吸烟的，由卫生健康部门或者政府指定的部门责令改正；拒不改正的，给予警告，可以并处五十元罚款。

[第 21 条 · 拒不改正时的警告 · 查看 Lean 形式化](汕头市爱国卫生条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正时的警告。在禁烟场所或区域吸烟且拒不改正，应给予警告。 -/
def smokingWarning (smoked prohibitedPlace refusedCorrection : Bool) : Bool :=
  smoked && prohibitedPlace && refusedCorrection

theorem SmokingWarningRule (smoked prohibitedPlace : Bool) : smokingWarning smoked prohibitedPlace false = false := by
  simp [smokingWarning]

example : smokingWarning true true true = true := by decide
example : smokingWarning true true false = false := by decide
```

</details>

### [汕头市电力设施建设与保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d)

索引公布日 2016-10-14。

> 第十一条　因供电能力不足需要增容改造但无预留公用电力配套设施用地的，经相关权利人同意和城乡规划行政管理部门批准后，由电网经营企业在公共区域增加电力设施布点和电力线路通道。

[第 11 条 · 无预留用地的电力增容 · 查看 Lean 形式化](汕头市电力设施建设与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无预留用地的电力增容。供电不足需要增容改造且未预留用地，经相关权利人同意和规划部门批准后，由电网经营企业在公共区域增设设施布点和线路通道。 -/
def publicGridExpansionAuthorized (approved consent capacityUpgrade noReservedLand : Bool) : Bool :=
  approved && consent && capacityUpgrade && noReservedLand

theorem publicGridExpansionAuthorizedRule (consent capacityUpgrade noReservedLand : Bool) : publicGridExpansionAuthorized false consent capacityUpgrade noReservedLand = false := by
  rfl

example : publicGridExpansionAuthorized true true true true = true := by decide
example : publicGridExpansionAuthorized true false true true = false := by decide
```

</details>

> 第十七条　在依法批准征收并经公告的电力设施用地上或者依法划定的输电线路走廊范围内，任何单位和个人不得抢种作物或者抢建（含扩建、叠建）建（构）筑物；抢种或者抢建的，不予补偿。

[第 17 条 · 电力设施用地及线路走廊内的抢种抢建 · 查看 Lean 形式化](汕头市电力设施建设与保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电力设施用地及线路走廊内的抢种抢建。依法批准征收并公告的用地或者依法划定的线路走廊内，抢种、抢建均不得补偿。 -/
def noCompensationForRushedWork (approvedTaking announced designatedCorridor rushedPlanting rushedBuilding : Bool) : Bool :=
  (designatedCorridor || (approvedTaking && announced)) && (rushedPlanting || rushedBuilding)

theorem noCompensationForRushedWorkRule (approvedTaking announced rushedPlanting rushedBuilding : Bool) : noCompensationForRushedWork approvedTaking announced true rushedPlanting rushedBuilding = (rushedPlanting || rushedBuilding) := by
  rfl

example : noCompensationForRushedWork false false true false true = true := by decide
example : noCompensationForRushedWork true false false true false = false := by decide
```

</details>

> 第二十六条　新建居民住宅建设项目的供配电设施，应当按照城乡规划和电力设施建设规划的要求以及相关标准和规范，与建设项目主体工程同步设计、同步施工、同步投入使用。

[第 26 条 · 新建居民住宅的供配电设施 · 查看 Lean 形式化](汕头市电力设施建设与保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建居民住宅的供配电设施。设施须遵守城乡规划、电力设施建设规划和相关标准规范，并与主体工程同步设计、施工和投入使用。 -/
def residentialGridComplies (commissionedTogether designedTogether builtTogether urbanPlan gridPlan standards : Bool) : Bool :=
  commissionedTogether && designedTogether && builtTogether && urbanPlan && gridPlan && standards

theorem residentialGridCompliesRule (designedTogether builtTogether urbanPlan gridPlan standards : Bool) : residentialGridComplies false designedTogether builtTogether urbanPlan gridPlan standards = false := by
  rfl

example : residentialGridComplies true true true true true true = true := by decide
example : residentialGridComplies false true true true true true = false := by decide
```

</details>

> 第二十九条　架空电力线路的保护区：导线边线向外侧水平延伸并垂直于地面所形成的两平行面内的区域。在一般地区，各级电压等级导线的边线向外侧延伸的距离为：1---10千伏5米、35---110千伏10米、220千伏15米、500千伏20米。
> 在厂矿、城镇等人口密集地区，各电压等级导线的边线在计算导线最大风偏情况下，距离建筑物的最短水平安全距离为：10千伏1.5米、10千伏绝缘线路0.75米、35千伏3.0米、66---110千伏4.0米、154---220千伏5.0米、500千伏8.5米。

[第 29 条 · 架空电力线路保护区及人口密集地区安全距离 · 查看 Lean 形式化](汕头市电力设施建设与保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 架空电力线路保护区及人口密集地区安全距离。一般地区从导线边线向外水平计量，人口密集地区按最大风偏时的建筑物水平距离计量，均以厘米表示 -/
def overheadExtensionCm (kv : Nat) : Option Nat :=
  if 1 ≤ kv ∧ kv ≤ 10 then some 500
  else if 35 ≤ kv ∧ kv ≤ 110 then some 1000
  else if kv = 220 then some 1500
  else if kv = 500 then some 2000
  else none

def denseAreaMinClearanceCm (kv : Nat) (insulated : Bool) : Option Nat :=
  if kv = 10 then some (if insulated then 75 else 150)
  else if kv = 35 then some 300
  else if 66 ≤ kv ∧ kv ≤ 110 then some 400
  else if 154 ≤ kv ∧ kv ≤ 220 then some 500
  else if kv = 500 then some 850
  else none

theorem overheadAt110 : overheadExtensionCm 110 = some 1000 := by decide
example : denseAreaMinClearanceCm 10 true = some 75 := by decide
example : overheadExtensionCm 34 = none := by decide
```

</details>

> 第三十条　电力电缆线路的保护区：
> 1.  地下电缆为电缆线路地面标桩两侧各0．75米所形成的两平行线内的区域；
> 2.  海底电缆一般为线路两侧各500米（海湾等狭窄海域为两侧各100米，海港区内为两侧各50米）所形成的两平行线内的海域；
> 3.  江河电缆一般不小于线路两侧各100米（中、小河流一般不小于各50米）所形成的两平行线内的水域。

[第 30 条 · 地下、海底及江河电缆保护区边界 · 查看 Lean 形式化](汕头市电力设施建设与保护条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下、海底及江河电缆保护区边界。地下以地面标桩计量，海域和江河以线路计量，江河数值为每侧一般下限，均以厘米表示 -/
inductive CableLocation where
  | underground | ordinarySea | narrowSea | harbor | ordinaryRiver | smallOrMediumRiver

def cableSideWidthCm : CableLocation → Nat
  | .underground => 75
  | .ordinarySea => 50000
  | .narrowSea => 10000
  | .harbor => 5000
  | .ordinaryRiver => 10000
  | .smallOrMediumRiver => 5000

def meetsOrdinaryRiverMinimum (smallOrMedium : Bool) (sideWidthCm : Nat) : Bool :=
  decide (cableSideWidthCm (if smallOrMedium then .smallOrMediumRiver else .ordinaryRiver)
    ≤ sideWidthCm)

theorem harborCableWidth : cableSideWidthCm .harbor = 5000 := rfl
example : meetsOrdinaryRiverMinimum true 5000 = true := by decide
example : meetsOrdinaryRiverMinimum false 9999 = false := by decide
```

</details>

> 第三十一条　风力发电设施保护区为合理划定的风场区域。

[第 31 条 · 风电保护区划定范围 · 查看 Lean 形式化](汕头市电力设施建设与保护条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风电保护区划定范围。以合理划定的风场区域为保护区 -/
def inWindProtectionZone (insideWindField reasonablyDelineated : Bool) : Bool :=
  insideWindField && reasonablyDelineated

theorem windZoneRequiresDelineation (inside : Bool) :
    inWindProtectionZone inside false = false := by simp [inWindProtectionZone]

example : inWindProtectionZone true true = true := rfl
example : inWindProtectionZone false true = false := rfl
```

</details>

> 第三十二条　电力设施附属的输水、输油、输煤、排灰、供热、送气管道保护区为发电厂、变电站外专用电力管道侧面向外延伸3米所形成的区域。

[第 32 条 · 电力设施附属专用电力管道保护区 · 查看 Lean 形式化](汕头市电力设施建设与保护条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电力设施附属专用电力管道保护区。发电厂或变电站外的专用电力管道从侧面向外延伸三米 -/
def inAncillaryPipeProtectionZone
    (dedicatedPowerPipe outsidePlantOrStation : Bool) (sideOffsetCm : Nat) : Bool :=
  dedicatedPowerPipe && outsidePlantOrStation && decide (sideOffsetCm ≤ 300)

theorem pipeAtBoundary : inAncillaryPipeProtectionZone true true 300 = true := by decide
example : inAncillaryPipeProtectionZone true true 299 = true := by decide
example : inAncillaryPipeProtectionZone true true 301 = false := by decide
```

</details>

> 第四十六条　符合电力设施安全距离的相邻建（构）筑物及其他设施，因扩建、改建而影响电力设施安全，需采取必要的防护措施或者迁移电力设施的，建设单位应当与电力设施所有人或者其委托的管理人就所需费用等事项达成协议后，方可施工。

[第 46 条 · 改扩建施工前的协议条件 · 查看 Lean 形式化](汕头市电力设施建设与保护条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改扩建施工前的协议条件。相邻设施原符合安全距离，改扩建后影响安全且有必要防护或迁移时，须与所有人或受托管理人就费用等达成协议 -/
def meetsPreWorkAgreementCondition
    (initiallyCompliant expansionOrAlteration safetyAffected protectionOrMoveNeeded
      agreementWithOwnerOrDelegateOnCosts : Bool) : Bool :=
  !(initiallyCompliant && expansionOrAlteration && safetyAffected && protectionOrMoveNeeded) ||
    agreementWithOwnerOrDelegateOnCosts

theorem agreementRequiredBeforeWork :
    meetsPreWorkAgreementCondition true true true true false = false := rfl
example : meetsPreWorkAgreementCondition true true true true true = true := rfl
example : meetsPreWorkAgreementCondition true true false true false = true := rfl
```

</details>

### [汕头市禁止燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4e57e3335c5)

索引公布日 2022-06-06，施行日 2022-08-01。

> 第一条　为了保障公共安全和人身、财产安全，保护生态环境，维护社会秩序，根据《烟花爆竹安全管理条例》等法律、行政法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的中的环境与秩序 · 查看 Lean 形式化](汕头市禁止燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的环境与秩序。保护生态环境和维护社会秩序均为规定宗旨。 -/
def environmentalAndOrderObjectives (environment socialOrder : Bool) : Bool :=
  environment && socialOrder

theorem EnvironmentalAndOrderObjectivesRule (environment : Bool) : environmentalAndOrderObjectives environment false = false := by
  simp [environmentalAndOrderObjectives]

example : environmentalAndOrderObjectives true true = true := by decide
example : environmentalAndOrderObjectives true false = false := by decide
```

</details>

> 第二条　本市行政区域内的金平区、龙湖区、濠江区，汕头华侨经济文化合作试验区直管区（含澄海区所辖区域），禁止燃放烟花爆竹。
> 澄海区、潮阳区、潮南区和南澳县人民政府，应当划定本辖区内禁止燃放烟花爆竹的区域、时间和种类，并向社会公告。
> 本市行政区域内的下列场所，禁止燃放烟花爆竹：
> （一）党政机关办公场所、医疗机构、幼儿园、学校、敬老院；
> （二）博物馆、展览馆、档案馆、图书馆、文物保护单位，历史文化街区、历史建筑保护区内，公墓、烈士陵园；
> （三）燃气管道、油气罐、油气站等易燃、易爆危险物品生产、储存场所、铺设地；
> （四）军事设施，水利设施，输变电设施安全保护区内；
> （五）机场、车站、码头等交通枢纽以及铁路、轨道交通线路安全保护区内；
> （六）桥梁、隧道、地下管道、地下人行道、防空洞、竖井；
> （七）景区、苗圃、公园、绿地以及山林、草原等重点防火区；
> （八）中央商务区、城市综合体、体育场馆、集贸市场、步行街、停车场等人员密集的公共场所；
> （九）所有建筑物、构筑物和上述各类场所以外的其他场所室内，以及其公共走廊、楼梯、电梯、屋顶、阳台、窗口；
> （十）其他具有火灾、爆炸危险的场所和消防安全重点单位。

[第 2 条 · 划定禁放事项的公告义务 · 查看 Lean 形式化](汕头市禁止燃放烟花爆竹规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定禁放事项的公告义务。澄海区、潮阳区、潮南区及南澳县政府须向社会公告其划定的禁放区域、时间和种类。 -/
def designationPublication (chenghai chaoyang chaonan nanao : Bool) : Bool :=
  chenghai || chaoyang || chaonan || nanao

theorem DesignationPublicationRule (chenghai chaoyang nanao : Bool) : designationPublication chenghai chaoyang true nanao = true := by
  simp [designationPublication]

example : designationPublication false false true false = true := by decide
example : designationPublication false false false false = false := by decide
```

</details>

> 第三条　因重大公共活动、重大节日申请举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当依法向市或者区（县）公安部门提出申请，取得《焰火燃放许可证》，并由符合行业标准规定条件的燃放作业单位燃放。
> 前款所称的重大公共活动、重大节日，按照分级管理的原则，由市或者区（县）人民政府组织制定实施细则，并向社会公布。

[第 3 条 · 实施细则的公布 · 查看 Lean 形式化](汕头市禁止燃放烟花爆竹规定.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施细则的公布。重大公共活动、重大节日的实施细则由相应层级政府组织制定并向社会公布。 -/
def eventRulesPublication (rulesFormulated publiclyReleased : Bool) : Bool :=
  rulesFormulated && publiclyReleased

theorem EventRulesPublicationRule  : eventRulesPublication true false = false := by
  simp [eventRulesPublication]

example : eventRulesPublication true true = true := by decide
example : eventRulesPublication true false = false := by decide
```

</details>

> 第六条　任何单位和个人可以通过12345政务服务便民热线、“110”报警电话等途径，举报违法燃放烟花爆竹的行为。受理举报单位应当对举报人予以保密。

[第 6 条 · 举报人保密 · 查看 Lean 形式化](汕头市禁止燃放烟花爆竹规定.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报人保密。受理举报的单位应当对举报人保密。 -/
def reporterConfidentiality (reportAccepted identityDisclosed : Bool) : Bool :=
  !reportAccepted || !identityDisclosed

theorem ReporterConfidentialityRule  : reporterConfidentiality true true = false := by
  simp [reporterConfidentiality]

example : reporterConfidentiality true false = true := by decide
example : reporterConfidentiality true true = false := by decide
```

</details>

### [汕头市立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13)

按索引 2024-12-03 公布版本，2024-12-03 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等通过报纸、网络向社会公布，征求社会公众意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](汕头市立法条例.lean#L13)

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

> 第五十九条　法规解释同法规具有同等法律效力。

[第 59 条 · 全文 · 查看 Lean 形式化](汕头市立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。有权机关的法规解释与所解释法规同等效力。 -/
inductive InterpretationRelation59 where
  | interpretationOfRegulation | unrelatedDocument | guidanceOnly

def sameLegalEffect59 (relation : InterpretationRelation59) : Bool :=
  match relation with
  | .interpretationOfRegulation => true
  | .unrelatedDocument | .guidanceOnly => false

theorem interpretationEquivalent59 : sameLegalEffect59 .interpretationOfRegulation = true := rfl
example : sameLegalEffect59 .interpretationOfRegulation = true := rfl
example : sameLegalEffect59 .guidanceOnly = false := rfl
```

</details>

### [汕头市荣誉市民称号授予办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd)

索引公布日 2001-10-19。

> 第五条　对决定授予荣誉市民称号的华侨、港澳台同胞、外国人士和其他市外人士，由市人民政府举行授予荣誉市民称号仪式，颁发由市长签署的荣誉市民证书。

[第 5 条 · 四类市外人士的授称仪式及证书 · 查看 Lean 形式化](汕头市荣誉市民称号授予办法.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四类市外人士的授称仪式及证书。决定授称后由市政府举行仪式，并颁发市长签署的证书 -/
inductive Recipient where
  | overseasChinese | hongKongMacaoTaiwan | foreign | otherNonlocal | local

def ceremonyAndMayorSignedCertificate (person : Recipient) (awardDecided : Bool) : Bool :=
  match person with
  | .local => false
  | _ => awardDecided

theorem overseasChineseAward : ceremonyAndMayorSignedCertificate .overseasChinese true = true := rfl
example : ceremonyAndMayorSignedCertificate .otherNonlocal true = true := rfl
example : ceremonyAndMayorSignedCertificate .foreign false = false := rfl
```

</details>

> 第六条　荣誉市民在本市可以享受以下待遇：
> （一）应邀列席每年市人民代表大会全体会议；
> （二）应邀参加由市人民政府有关部门组织的考察观光活动；
> （三）应邀参加本市举行的重大庆典活动，并享受贵宾礼遇；
> （四）在本市短期停留期间，有关部门在食宿、交通、就医等方面提供便利；
> （五）进出汕头口岸时，享受贵宾礼遇，各查验单位优先办理相关手续。

[第 6 条 · 第六条第三、四项 · 查看 Lean 形式化](汕头市荣誉市民称号授予办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条第三、四项。获邀参加本市重大庆典时享受贵宾礼遇。在本市短期停留期间，有关部门在食宿、交通、就医等方面提供便利 -/
def eligibleForCeremonyCourtesy (honoraryCitizen invitedToLocalMajorCeremony : Bool) : Bool :=
  honoraryCitizen && invitedToLocalMajorCeremony

def eligibleForShortStayConveniences (honoraryCitizen onLocalShortStay : Bool) : Bool :=
  honoraryCitizen && onLocalShortStay

theorem shortStayConveniencesDoNotRequireCeremonyInvitation :
    eligibleForShortStayConveniences true true = true ∧
    eligibleForCeremonyCourtesy true false = false := by decide

example : eligibleForCeremonyCourtesy true true = true := by decide
example : eligibleForShortStayConveniences false true = false := by decide
```

</details>

> 第八条　有关行政管理部门在依法处理涉及荣誉市民的案件之前，应当及时向市人民政府办公室或市人民政府外事侨务部门、台湾事务部门通报，并将处理意见及时报告市人民政府。

[第 8 条 · 第八条 · 查看 Lean 形式化](汕头市荣誉市民称号授予办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条。有关行政管理部门依法处理涉及荣誉市民的案件时，须事先及时向条文所列部门之一通报，并及时向市人民政府报告处理意见 -/
def satisfiesCaseNoticeAndReport
    (caseInvolvesHonoraryCitizen timelyPriorNoticeToGovernmentOffice
      timelyPriorNoticeToForeignAndOverseasChineseAffairs
      timelyPriorNoticeToTaiwanAffairs timelyOpinionReportToCityGovernment : Bool) : Bool :=
  !caseInvolvesHonoraryCitizen ||
    ((timelyPriorNoticeToGovernmentOffice ||
        timelyPriorNoticeToForeignAndOverseasChineseAffairs ||
        timelyPriorNoticeToTaiwanAffairs) && timelyOpinionReportToCityGovernment)

theorem reportDoesNotCureMissingPriorNotice :
    satisfiesCaseNoticeAndReport true false false false true = false := by decide

example : satisfiesCaseNoticeAndReport true false true false true = true := by decide
example : satisfiesCaseNoticeAndReport true true false false false = false := by decide
```

</details>

### [汕头市防御雷电灾害条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72)

索引公布日 2021-02-01，施行日 2021-03-01。

> 第十条　市、区（县）气象主管机构应当在城乡显著位置、交通枢纽、公共活动场所、户外旅游景点、重点工程所在地、应急避难场所以及雷电灾害易发区域设立明显的雷电防护警示标识，并结合实际设立雷电灾害预警传播设施或者利用现有的传播设施，及时准确传播雷电灾害预报预警信息。

[第 10 条 · 气象主管机构警示标识和预警传播 · 查看 Lean 形式化](汕头市防御雷电灾害条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象主管机构警示标识和预警传播。在所列地点设明显警示标识，结合实际设立或利用传播设施，及时准确传播预报预警。 -/
def lightningWarningComplies (visibleSign newFacility reusedFacility timely accurate : Bool) : Bool :=
  visibleSign && (reusedFacility || newFacility) && timely && accurate

theorem lightningWarningCompliesRule (newFacility : Bool) : lightningWarningComplies true newFacility true true true = true := by
  rfl

example : lightningWarningComplies true false true true true = true := by decide
example : lightningWarningComplies true false true true false = false := by decide
```

</details>

> 第十二条　下列场所或者设施，应当安装符合国家有关防雷标准的雷电防护装置：
> （一）国家《建筑物防雷设计规范》规定的一、二、三类防雷建筑物、构筑物；
> （二）石油、化工、燃气等易燃易爆物资的生产、储运、输送、销售等场所和设施，煤炭、电力主要生产设施和输配电系统；
> （三）邮电通信、广播电视、医疗卫生、金融证券、计算机信息系统等社会公共服务系统的主要设施；
> （四）体育场馆、影剧院、商场、宾馆、医院、学校、车站、机场、露天的大型娱乐、游乐设施等公共服务设施和人员密集场所；
> （五）农村雷电灾害风险等级较高的村民集中居住区和种养殖区；
> （六）其他法律、法规规定应当安装雷电防护装置的场所或者设施。

[第 12 条 · 第（一）、（三）至（六）项的安装义务 · 查看 Lean 形式化](汕头市防御雷电灾害条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）、（三）至（六）项的安装义务。列举场所、设施须安装符合国家防雷标准的防护装置 -/
def requiresStandardProtection
    (classifiedStructure keyPublicServiceFacility publicOrCrowdedSite
      higherRiskRuralSettlementOrFarm otherLegalRequirement : Bool) : Bool :=
  classifiedStructure || keyPublicServiceFacility || publicOrCrowdedSite ||
    higherRiskRuralSettlementOrFarm || otherLegalRequirement

theorem higherRiskVillageRequiresInstallation (classified publicService crowded other : Bool) :
    requiresStandardProtection classified publicService crowded true other = true := by
  simp [requiresStandardProtection]

example : requiresStandardProtection false true false false false = true := rfl
example : requiresStandardProtection false false false false false = false := rfl
```

</details>

> 第十三条　新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。
> 新建、改建、扩建建设工程雷电防护装置的设计、施工，可以由取得相应建设、公路、水路、铁路、民航、水利、电力、核电、通信等专业工程设计、施工资质的单位承担。

[第 13 条 · 雷电防护装置与主体工程同步 · 查看 Lean 形式化](汕头市防御雷电灾害条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 雷电防护装置与主体工程同步。新建、改建、扩建项目的雷电防护装置应与主体工程同时设计、施工及投入使用。 -/
def lightningWorkSynchronized (designedTogether builtTogether commissionedTogether : Bool) : Bool :=
  designedTogether && builtTogether && commissionedTogether

theorem lightningWorkSynchronizedRule (builtTogether commissionedTogether : Bool) : lightningWorkSynchronized false builtTogether commissionedTogether = false := by
  rfl

example : lightningWorkSynchronized true true true = true := by decide
example : lightningWorkSynchronized true true false = false := by decide
```

</details>

> 第十五条　房屋建筑工程和市政基础设施工程雷电防护装置的设计审核和竣工验收，纳入建筑工程施工图审查和竣工验收备案，由住房城乡建设部门依法进行监管。
> 房屋建筑工程和市政基础设施工程中含有油库、气库、弹药库、化学品仓库和烟花爆竹、民用爆炸物品、石化等易燃易爆附属工程的，其主体工程纳入建筑工程施工图审查和竣工验收备案管理，由住房城乡建设主管部门负责；其易燃易爆附属工程雷电防护装置的装置设计审核和竣工验收由气象主管机构负责。
> 公路、水路、铁路、民航、水利、电力、核电、通信等专业建设工程的主管部门，依法负责相应领域内建设工程的防雷管理。

[第 15 条 · 防雷审核验收与监管的部门分工 · 查看 Lean 形式化](汕头市防御雷电灾害条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防雷审核验收与监管的部门分工。房建或市政主体纳入施工图审查及竣工验收备案，由住建部门监管，特定附属工程由气象机构负责，专业工程由相应主管部门管理 -/
inductive LightningProject where
  | buildingOrMunicipalMain | specifiedAnnex | specialized

inductive LightningAuthority where
  | housingAndConstruction | meteorology | sector
  deriving DecidableEq

def lightningAuthority : LightningProject → LightningAuthority
  | .buildingOrMunicipalMain => .housingAndConstruction
  | .specifiedAnnex => .meteorology
  | .specialized => .sector

theorem annexGoesToMeteorology :
    lightningAuthority .specifiedAnnex = .meteorology := rfl

example : lightningAuthority .buildingOrMunicipalMain = .housingAndConstruction := rfl
example : lightningAuthority .specialized ≠ .meteorology := by decide
```

</details>

> 第二十三条　市气象主管机构应当为在本市行政区域内从事雷电防护装置检测活动的机构建立信用档案；对出现失信行为的，依据国家有关规定向社会公布。

[第 23 条 · 本市雷电防护装置检测机构信用档案 · 查看 Lean 形式化](汕头市防御雷电灾害条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市雷电防护装置检测机构信用档案。市气象主管机构应为在本市开展检测的机构建立档案，出现失信行为的按国家规定公开。 -/
def lightningCreditRecordComplies (localActivity lostCredit recordCreated disclosedUnderNationalRules : Bool) : Bool :=
  !localActivity || (recordCreated && (!lostCredit || disclosedUnderNationalRules))

theorem lightningCreditRecordCompliesRule  : lightningCreditRecordComplies true false false false = false := by
  decide

example : lightningCreditRecordComplies true true true true = true := by decide
example : lightningCreditRecordComplies true true true false = false := by decide
```

</details>

### [汕头市青年志愿服务促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4)

索引公布日 2010-06-23。

> 第十九条　青年志愿服务活动的主要范围包括扶弱助残、扶贫济困、支教助学、法律援助、法律政策宣传、科学文化知识普及、环境保护、医疗卫生、社区服务、应急救援、大型社会活动以及其他社会公益活动。

[第 19 条 · 青年志愿服务的主要范围 · 查看 Lean 形式化](汕头市青年志愿服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 青年志愿服务的主要范围。扶弱助残、扶贫济困、支教助学、法律援助、法律政策宣传、科学文化知识普及、环境保护、社区服务、大型社会活动及其他具有社会公益性的活动纳入本模型。 -/
inductive Article19Activity where
  | assistanceForVulnerableAndDisabled
  | povertyAndHardshipRelief
  | teachingAndEducationalAssistance
  | legalAid
  | legalAndPolicyOutreach
  | scienceAndCultureEducation
  | environmentalProtection
  | communityService
  | largeSocialEvent
  | other (socialPublicBenefit : Bool)

def article19Covered : Article19Activity → Bool
  | .assistanceForVulnerableAndDisabled | .povertyAndHardshipRelief
  | .teachingAndEducationalAssistance | .legalAid | .legalAndPolicyOutreach
  | .scienceAndCultureEducation | .environmentalProtection | .communityService
  | .largeSocialEvent => true
  | .other socialPublicBenefit => socialPublicBenefit

theorem article19EnvironmentalAndCommunityCoverage :
    article19Covered .environmentalProtection = true ∧
    article19Covered .communityService = true := ⟨rfl, rfl⟩

example : article19Covered (.other true) = true := rfl
example : article19Covered (.other false) = false := rfl
```

</details>

### [汕头市预防和查处窃电行为条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569)

索引公布日 2006-10-17。

> 第六条　供电企业在电力行政主管部门的监督下，具体承担本供电营业区内预防窃电和用电检查工作，负责向窃电用户追缴窃电电费及违约使用电费，并配合电力行政主管部门和公安、工商、质量技术监督等部门查处窃电案件。

[第 6 条 · 供电企业职责 · 查看 Lean 形式化](汕头市预防和查处窃电行为条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供电企业职责。供电企业受电力行政主管部门监督，承担本营业区预防和用电检查，并负责追缴两项费用及配合查处。 -/
inductive SupplierDuty
  | prevention | inspection | recoverElectricityCharge | recoverBreachCharge | assistInvestigation

def assignedSupplierDuty (underSupervision inServiceArea : Bool) : SupplierDuty → Bool
  | .prevention | .inspection => underSupervision && inServiceArea
  | .recoverElectricityCharge | .recoverBreachCharge | .assistInvestigation => underSupervision

theorem inspectionRequiresServiceArea (supervised : Bool) :
    assignedSupplierDuty supervised false .inspection = false := by
  simp [assignedSupplierDuty]

example : assignedSupplierDuty true true .inspection = true := rfl
example : assignedSupplierDuty false true .inspection = false := rfl
```

</details>

> 第二十二条　窃电电费按照窃电量乘以当时目录电价计算。违约使用电费以窃电电费的一至三倍计算。

[第 22 条 · 费用计算 · 查看 Lean 形式化](汕头市预防和查处窃电行为条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用计算。窃电电费为窃电量乘当时目录电价，违约使用电费为前项费用的一至三倍。以有理数表示数值，按闭区间判断倍数。 -/
def electricityCharge (quantity tariff : Rat) : Rat := quantity * tariff

def validBreachMultiplier (multiplier : Rat) : Bool :=
  decide (1 ≤ multiplier ∧ multiplier ≤ 3)

def breachCharge (quantity tariff multiplier : Rat) : Option Rat :=
  if validBreachMultiplier multiplier then some (electricityCharge quantity tariff * multiplier)
  else none

theorem breachMultiplierEndpoints :
    validBreachMultiplier 1 = true ∧ validBreachMultiplier 3 = true := by decide

example : breachCharge 4 2 (3 / 2) = some 12 := by decide +kernel
example : breachCharge 4 2 4 = none := by decide +kernel
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [汕头市专利保护和促进条例](原文/汕头市专利保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L65) · [第 6 条 · 机构身份与职责记录](条文补录14803.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L69) · [第 8 条 · 禁止](行为规范001.lean#L73) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 10 条 · 日数余量](条文补录001.lean#L14) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 12 条 · 期限余量](数值规则.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L27) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 16 条 · 分句条件禁止](条文补录601.lean#L53) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 18 条 · 前件与履行记录](条文补录10701.lean#L12) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L77) · [第 21 条 · 制定编制主体](条文补录2201.lean#L12) · [第 22 条 · 可选行为记录](条文补录9901.lean#L12) · [第 23 条 · 条件许可行为](条文补录901.lean#L12) · [第 24 条 · 分句条件义务](条文补录601.lean#L66) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L81) · [29](汕头市专利保护和促进条例.lean#L11) · [第 30 条 · 加强工作](条文补录1701.lean#L12) · [第 31 条 · 罚款区间](条文补录001.lean#L27) · [第 32 条 · 罚款区间](条文补录001.lean#L43) · [第 33 条 · 罚款区间](条文补录001.lean#L56) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 36 条 · 何时开始施行](条文补录001.lean#L69) |
| [汕头市人民代表大会常务委员会立法听证条例](原文/汕头市人民代表大会常务委员会立法听证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](汕头市人民代表大会常务委员会立法听证条例.lean#L11) · [3](汕头市人民代表大会常务委员会立法听证条例.lean#L25) · [第 4 条 · 任一情形](条文补录001.lean#L82) · [5](汕头市人民代表大会常务委员会立法听证条例.lean#L45) · [第 6 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 8 条 · 主体许可行为](条文补录901.lean#L25) · [9](汕头市人民代表大会常务委员会立法听证条例.lean#L60) · [第 10 条 · 义务](行为规范001.lean#L88) · [第 11 条 · 义务](行为规范001.lean#L92) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 主体许可行为](条文补录901.lean#L38) · [第 14 条 · 数量下限](条文补录101.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L96) · [16](汕头市人民代表大会常务委员会立法听证条例.lean#L75) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 18 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 19 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L41) · [21](汕头市人民代表大会常务委员会立法听证条例.lean#L89) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 23 条 · 任一情形](条文补录001.lean#L100) · [第 24 条 · 阶段义务](条文补录501.lean#L15) · [第 25 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 26 条 · 可选申请及提议](条文补录3101.lean#L26) · [27](汕头市人民代表大会常务委员会立法听证条例.lean#L103) · [第 28 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 29 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 30 条 · 可选行为记录](条文补录9901.lean#L31) · [第 31 条 · 条件许可行为](条文补录901.lean#L51) · [第 32 条 · 义务](行为规范001.lean#L100) · [第 33 条 · 义务](行为规范001.lean#L104) · [第 34 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 35 条 · 何时开始施行](条文补录001.lean#L116) |
| [汕头市人民代表大会常务委员会讨论决定重大事项规定](原文/汕头市人民代表大会常务委员会讨论决定重大事项规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca) | 15 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 3 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 4 条 · 登记备案要求](条文补录2401.lean#L11) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 6 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 8 条 · 派员职责核对](条文补录2801.lean#L13) · [9](汕头市人民代表大会常务委员会讨论决定重大事项规定.lean#L11) · [第 10 条 · 办理程度核对](条文补录2501.lean#L13) · [第 11 条 · 可选行为记录](条文补录9901.lean#L50) · [12](汕头市人民代表大会常务委员会讨论决定重大事项规定.lean#L31) · [第 13 条 · 可选行为记录](条文补录9901.lean#L69) · [第 14 条 · 逐年办理](条文补录1201.lean#L13) · [第 15 条 · 何时开始施行](条文补录14201.lean#L14) |
| [汕头市人民代表大会常务委员会议事规则](原文/汕头市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 5 条 · 办理程度核对](条文补录2501.lean#L26) · [第 6 条 · 过半数](条文补录101.lean#L26) · [第 7 条 · 及时办理](条文补录1201.lean#L26) · [第 8 条 · 制定编制主体](条文补录2201.lean#L25) · [第 9 条 · 条件义务](条文补录401.lean#L54) · [第 10 条 · 会议信息公开项目核对](条文补录11401.lean#L11) · [第 11 条 · 可选决策程序](条文补录3101.lean#L40) · [第 12 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [13](汕头市人民代表大会常务委员会议事规则.lean#L11) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 18 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 20 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 22 条 · 可选办理方式](条文补录3101.lean#L68) · [第 23 条 · 联名路径人数下限](条文补录11001.lean#L30) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [25](汕头市人民代表大会常务委员会议事规则.lean#L26) · [26](汕头市人民代表大会常务委员会议事规则.lean#L42) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 30 条 · 分句条件义务](条文补录601.lean#L92) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 可选委托记录](条文补录9901.lean#L88) · [第 33 条 · 义务](行为规范001.lean#L111) · [第 34 条 · 义务](行为规范001.lean#L115) · [第 35 条 · 决定审批主体](条文补录2201.lean#L38) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [37](汕头市人民代表大会常务委员会议事规则.lean#L80) · [第 38 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 39 条 · 报告报送要求](条文补录2401.lean#L24) · [第 40 条 · 分句条件义务](条文补录601.lean#L105) · [第 41 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [42](汕头市人民代表大会常务委员会议事规则.lean#L56) · [第 43 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 45 条 · 主体许可行为](条文补录901.lean#L64) · [第 46 条 · 条件义务](条文补录401.lean#L67) · [第 47 条 · 义务](行为规范001.lean#L119) · [第 48 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 49 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 50 条 · 过半数](条文补录101.lean#L43) · [第 51 条 · 修正案优先表决](条文补录18601.lean#L26) · [第 52 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 53 条 · 公告发布主体](条文补录2201.lean#L51) · [第 54 条 · 及时办理](条文补录1201.lean#L39) · [第 55 条 · 何时开始施行](条文补录001.lean#L129) |
| [汕头市城市市容环境卫生管理条例](原文/汕头市城市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [3](汕头市城市市容环境卫生管理条例.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 义务与禁止](条文补录601.lean#L235) · [第 8 条 · 并列义务](条文补录401.lean#L132) · [第 9 条 · 标准规范核对](条文补录1401.lean#L52) · [第 10 条 · 罚款区间](条文补录001.lean#L367) · [第 11 条 · 罚款区间](条文补录001.lean#L382) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 13 条 · 罚款区间](条文补录001.lean#L395) · [第 14 条 · 罚款区间](条文补录001.lean#L409) · [第 15 条 · 义务](行为规范001.lean#L212) · [第 16 条 · 罚款区间](条文补录001.lean#L423) · [第 17 条 · 罚款区间](条文补录001.lean#L437) · [第 18 条 · 罚款区间](条文补录001.lean#L455) · [第 19 条 · 罚款区间](条文补录001.lean#L470) · [第 20 条 · 罚款区间](条文补录001.lean#L483) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 22 条 · 罚款区间](条文补录001.lean#L497) · [第 23 条 · 罚款区间](条文补录001.lean#L517) · [第 24 条 · 罚款区间](条文补录001.lean#L537) · [第 25 条 · 罚款区间](条文补录001.lean#L550) · [第 26 条 · 义务](行为规范001.lean#L216) · [第 27 条 · 罚款区间](条文补录001.lean#L564) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 29 条 · 罚款区间](条文补录001.lean#L579) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 31 条 · 及时办理](条文补录1201.lean#L78) · [第 32 条 · 罚款区间](条文补录001.lean#L594) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 34 条 · 罚款区间](条文补录001.lean#L609) · [第 35 条 · 罚款区间](条文补录001.lean#L624) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 37 条 · 条件义务](条文补录401.lean#L158) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 39 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [40](施行日期.lean#L1) |
| [汕头市基础教育投入保障条例](原文/汕头市基础教育投入保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L62) · [第 3 条 · 职责分工事项](条文补录801.lean#L41) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [5](汕头市基础教育投入保障条例.lean#L11) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 7 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 层级履行核对](条文补录4701.lean#L28) · [第 11 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 12 条 · 并列行为核对](条文补录2301.lean#L54) · [第 13 条 · 分句条件义务](条文补录601.lean#L248) · [第 14 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 16 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 19 条 · 义务](行为规范001.lean#L16) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L24) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 29 条 · 何时开始施行](条文补录14201.lean#L56) |
| [汕头市市政设施管理条例](原文/汕头市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 6 条 · 制定文件](条文补录1601.lean#L77) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 8 条 · 分句条件义务](条文补录601.lean#L261) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L171) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 13 条 · 分句条件义务](条文补录601.lean#L287) · [第 14 条 · 分句条件禁止](条文补录601.lean#L300) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 16 条 · 立即办理](条文补录1201.lean#L91) · [第 17 条 · 禁止行为](条文补录001.lean#L640) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 20 条 · 禁止](行为规范001.lean#L223) · [第 21 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 22 条 · 提前量](条文补录101.lean#L70) · [第 23 条 · 条件义务](条文补录401.lean#L184) · [第 24 条 · 条件义务](条文补录401.lean#L197) · [第 25 条 · 禁止行为](条文补录001.lean#L662) · [第 26 条 · 并列行为核对](条文补录2301.lean#L68) · [第 27 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 29 条 · 禁止行为](条文补录001.lean#L683) · [第 30 条 · 并列行为核对](条文补录2301.lean#L82) · [第 31 条 · 义务](行为规范001.lean#L227) · [第 32 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 33 条 · 罚款区间](条文补录001.lean#L702) · [第 34 条 · 罚款区间](条文补录001.lean#L715) · [第 35 条 · 罚款区间](条文补录001.lean#L728) · [第 36 条 · 罚款区间](条文补录001.lean#L741) · [第 37 条 · 罚款区间](条文补录001.lean#L757) · [第 38 条 · 罚款区间](条文补录001.lean#L770) · [第 39 条 · 罚款区间](条文补录001.lean#L783) · [第 40 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 41 条 · 罚款区间](数值规则.lean#L55) · [第 42 条 · 罚款区间](条文补录001.lean#L796) · [第 43 条 · 罚款区间](条文补录001.lean#L809) · [第 44 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 45 条 · 条件义务](条文补录401.lean#L210) · [第 46 条 · 列举行为行政处分核对](条文补录3401.lean#L54) · [第 47 条 · 条件许可行为](条文补录901.lean#L77) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L117) · [49](汕头市市政设施管理条例.lean#L11) · [第 50 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 51 条 · 何时开始施行](条文补录14201.lean#L70) |
| [汕头市殡葬管理条例](原文/汕头市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 办理程度核对](条文补录2501.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L234) · [第 5 条 · 分项义务](条文补录301.lean#L78) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 7 条 · 条件义务](条文补录401.lean#L249) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 10 条 · 分句条件义务](条文补录601.lean#L313) · [第 11 条 · 完整前件与适用依据分支](条文补录14802.lean#L11) · [第 12 条 · 数量上限](条文补录101.lean#L91) · [第 13 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L91) · [15](汕头市殡葬管理条例.lean#L11) · [第 16 条 · 条件禁止](条文补录401.lean#L262) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 会同办理](条文补录1201.lean#L117) · [第 21 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [22](汕头市殡葬管理条例.lean#L25) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 25 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L238) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 29 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 30 条 · 义务](行为规范001.lean#L242) · [第 31 条 · 罚款区间](条文补录001.lean#L822) · [第 32 条 · 罚款区间](条文补录001.lean#L835) · [第 33 条 · 倍数罚款](条文补录101.lean#L103) · [第 34 条 · 罚款区间](条文补录001.lean#L848) · [第 35 条 · 罚款区间](数值规则.lean#L68) · [第 36 条 · 罚款区间](条文补录001.lean#L861) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 38 条 · 条件许可行为](条文补录901.lean#L90) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 40 条 · 列举行为行政处分核对](条文补录3401.lean#L68) · [41](汕头市殡葬管理条例.lean#L39) · [第 42 条 · 何时开始施行](条文补录14401.lean#L14) |
| [汕头市河长制条例](原文/汕头市河长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 并列行为核对](条文补录2301.lean#L110) · [第 5 条 · 义务](行为规范001.lean#L46) · [第 6 条 · 义务](行为规范001.lean#L50) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L82) · [8](汕头市河长制条例.lean#L11) · [第 9 条 · 并列义务](条文补录401.lean#L275) · [第 10 条 · 数量下限](条文补录101.lean#L118) · [第 11 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 12 条 · 数量下限](条文补录101.lean#L133) · [第 13 条 · 数量下限](条文补录101.lean#L149) · [第 14 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 16 条 · 周期办理](条文补录1201.lean#L130) · [第 17 条 · 条件义务](条文补录401.lean#L288) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 及时办理](条文补录1201.lean#L143) · [第 20 条 · 及时办理](条文补录1201.lean#L156) · [第 21 条 · 条件义务](条文补录401.lean#L301) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 23 条 · 义务](行为规范001.lean#L54) · [第 24 条 · 义务](行为规范001.lean#L58) · [第 25 条 · 主体权利行使](条文补录901.lean#L103) · [第 26 条 · 并列义务](条文补录401.lean#L314) · [第 27 条 · 逐年办理](条文补录1201.lean#L169) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 32 条 · 何时开始施行](条文补录14201.lean#L98) |
| [汕头市潮汕菜特色品牌促进条例](原文/汕头市潮汕菜特色品牌促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3) | 23 | [1](汕头市潮汕菜特色品牌促进条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 3 条 · 并列三项任务](条文补录1101.lean#L39) · [第 4 条 · 义务](行为规范001.lean#L260) · [第 5 条 · 并列两项任务](条文补录1101.lean#L52) · [第 6 条 · 阶段禁止](条文补录501.lean#L67) · [第 7 条 · 主体许可行为](条文补录901.lean#L116) · [第 8 条 · 并列义务](条文补录401.lean#L353) · [第 9 条 · 并列四项任务](条文补录1101.lean#L65) · [10](汕头市潮汕菜特色品牌促进条例.lean#L25) · [第 11 条 · 鼓励支持职责核对](条文补录2801.lean#L39) · [第 12 条 · 义务](行为规范001.lean#L264) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 14 条 · 并列三项任务](条文补录1101.lean#L78) · [第 15 条 · 层级履行核对](条文补录4701.lean#L118) · [第 16 条 · 义务](行为规范001.lean#L268) · [第 17 条 · 义务](行为规范001.lean#L272) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 20 条 · 加强工作](条文补录1701.lean#L51) · [第 21 条 · 并列义务](条文补录401.lean#L366) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 23 条 · 何时开始施行](条文补录001.lean#L887) |
| [汕头市爱国卫生条例](原文/汕头市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c) | 24 | [1](汕头市爱国卫生条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 并列四项任务](条文补录1101.lean#L91) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 并列两项任务](条文补录1101.lean#L104) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 9 条 · 并列两项任务](条文补录1101.lean#L117) · [第 10 条 · 并列三项任务](条文补录1101.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L279) · [第 12 条 · 周期办理](条文补录1201.lean#L182) · [第 13 条 · 组织职责核对](条文补录2801.lean#L52) · [第 14 条 · 条件义务](条文补录401.lean#L379) · [第 15 条 · 组织活动](条文补录1701.lean#L90) · [第 16 条 · 义务](行为规范001.lean#L283) · [17](汕头市爱国卫生条例.lean#L25) · [第 18 条 · 组织开展活动](条文补录1701.lean#L103) · [第 19 条 · 组织开展职责核对](条文补录2801.lean#L65) · [第 20 条 · 并列依据核对](条文补录2301.lean#L138) · [21](汕头市爱国卫生条例.lean#L41) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 23 条 · 责任转致核对](条文补录3301.lean#L26) · [第 24 条 · 何时开始施行](条文补录001.lean#L900) |
| [汕头市电力设施建设与保护条例](原文/汕头市电力设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L146) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L290) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 6 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 7 条 · 实际情况和需要核对](条文补录7401.lean#L71) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 9 条 · 分项义务](条文补录301.lean#L162) · [第 10 条 · 条件义务](条文补录401.lean#L392) · [11](汕头市电力设施建设与保护条例.lean#L11) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 13 条 · 义务](行为规范001.lean#L294) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 15 条 · 规划方案核对](条文补录1401.lean#L78) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L42) · [17](汕头市电力设施建设与保护条例.lean#L25) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 20 条 · 普遍禁止](条文补录701.lean#L40) · [第 21 条 · 条件义务](条文补录401.lean#L405) · [第 22 条 · 完整前件与应办分支](条文补录14802.lean#L28) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 25 条 · 日数余量](条文补录001.lean#L913) · [26](汕头市电力设施建设与保护条例.lean#L39) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [29](汕头市电力设施建设与保护条例.lean#L63) · [30](汕头市电力设施建设与保护条例.lean#L88) · [31](汕头市电力设施建设与保护条例.lean#L115) · [32](汕头市电力设施建设与保护条例.lean#L129) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 35 条 · 禁止](行为规范001.lean#L298) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 37 条 · 禁止](行为规范001.lean#L302) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 39 条 · 禁止](行为规范001.lean#L306) · [第 40 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 41 条 · 清单义务适用](条文补录2001.lean#L27) · [第 42 条 · 分项禁止](条文补录301.lean#L184) · [第 43 条 · 分项禁止](条文补录301.lean#L203) · [第 44 条 · 分项禁止](条文补录301.lean#L223) · [第 45 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [46](汕头市电力设施建设与保护条例.lean#L142) · [第 47 条 · 分句条件义务](条文补录601.lean#L352) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 49 条 · 罚款区间](数值规则.lean#L81) · [第 50 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 51 条 · 罚款区间](条文补录001.lean#L926) · [第 52 条 · 倍数罚款](条文补录101.lean#L165) · [第 53 条 · 分句条件义务](条文补录601.lean#L365) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 56 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 57 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 58 条 · 何时开始施行](条文补录14401.lean#L28) |
| [汕头市禁止燃放烟花爆竹规定](原文/汕头市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4e57e3335c5) | 8 | [1](汕头市禁止燃放烟花爆竹规定.lean#L11) · [2](汕头市禁止燃放烟花爆竹规定.lean#L25) · [3](汕头市禁止燃放烟花爆竹规定.lean#L51) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 分句条件义务](条文补录601.lean#L378) · [6](汕头市禁止燃放烟花爆竹规定.lean#L66) · [第 7 条 · 罚款区间](数值规则.lean#L94) · [第 8 条 · 何时开始施行](条文补录001.lean#L939) |
| [汕头市立法条例](原文/汕头市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 4 条 · 义务](行为规范001.lean#L313) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 6 条 · 法律转致](条文补录1001.lean#L208) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 8 条 · 指定经费与列支范围之本级或同级预算列入核对](条文补录23401.lean#L11) · [第 9 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L317) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 并列行为核对](条文补录2301.lean#L152) · [第 14 条 · 分句条件义务](条文补录601.lean#L391) · [第 15 条 · 组织实施主体](条文补录2201.lean#L103) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 19 条 · 义务](行为规范001.lean#L321) · [第 20 条 · 组织实施主体](条文补录2201.lean#L116) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 23 条 · 派员职责核对](条文补录2801.lean#L78) · [第 24 条 · 过半数](条文补录101.lean#L179) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 27 条 · 决定审批主体](条文补录2201.lean#L129) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 32 条 · 分项义务](条文补录301.lean#L242) · [第 33 条 · 报告报送要求](条文补录2401.lean#L37) · [34](汕头市立法条例.lean#L13) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 36 条 · 阶段义务](条文补录501.lean#L93) · [第 37 条 · 阶段义务](条文补录501.lean#L106) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 39 条 · 决定审批主体](条文补录2201.lean#L142) · [第 40 条 · 派员职责核对](条文补录2801.lean#L91) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L166) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 45 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 46 条 · 暂缓表决记录](条文补录9901.lean#L107) · [第 47 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 48 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 49 条 · 可选决策程序](条文补录3101.lean#L180) · [第 50 条 · 可选办理方式](条文补录3101.lean#L194) · [第 51 条 · 过半数](条文补录101.lean#L193) · [第 52 条 · 首项明确行为的选择办理](条文补录18401.lean#L45) · [第 53 条 · 日数余量](条文补录001.lean#L952) · [第 54 条 · 日数余量](条文补录001.lean#L966) · [第 55 条 · 阶段义务](条文补录501.lean#L119) · [第 56 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 57 条 · 过半数](条文补录101.lean#L207) · [第 58 条 · 条件履责分支核对](条文补录3701.lean#L54) · [59](汕头市立法条例.lean#L44) · [第 60 条 · 日数余量](条文补录001.lean#L979) · [第 61 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 62 条 · 日数余量](条文补录001.lean#L992) · [第 63 条 · 阶段义务](条文补录501.lean#L132) · [第 64 条 · 报告报送要求](条文补录2401.lean#L50) · [第 65 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 66 条 · 明列依据与可选行为核对](条文补录7401.lean#L101) · [第 67 条 · 义务](行为规范001.lean#L325) · [第 68 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 69 条 · 何时开始施行](条文补录14201.lean#L112) |
| [汕头市荣誉市民称号授予办法](原文/汕头市荣誉市民称号授予办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd) | 11 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 2 条 · 择一事由和适用性核对](条文补录7901.lean#L30) · [第 3 条 · 可选申请及提议](条文补录3101.lean#L208) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [5](汕头市荣誉市民称号授予办法.lean#L64) · [6](汕头市荣誉市民称号授予办法.lean#L11) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [8](汕头市荣誉市民称号授予办法.lean#L34) · [第 9 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 10 条 · 司法机关追究分支](条文补录1001.lean#L221) · [第 11 条 · 何时开始施行](条文补录14201.lean#L140) |
| [汕头市防御雷电灾害条例](原文/汕头市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72) | 27 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14801.lean#L25) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 4 条 · 义务](行为规范001.lean#L446) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 层级履行核对](条文补录4701.lean#L133) · [第 7 条 · 并列两项任务](条文补录1101.lean#L169) · [第 8 条 · 义务](行为规范001.lean#L450) · [第 9 条 · 及时办理](条文补录1201.lean#L234) · [10](汕头市防御雷电灾害条例.lean#L11) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L85) · [12](汕头市防御雷电灾害条例.lean#L64) · [13](汕头市防御雷电灾害条例.lean#L25) · [第 14 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L28) · [15](汕头市防御雷电灾害条例.lean#L88) · [第 16 条 · 义务](行为规范001.lean#L454) · [第 17 条 · 并列义务](条文补录401.lean#L470) · [第 18 条 · 期限余量](数值规则.lean#L124) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 20 条 · 条件义务](条文补录401.lean#L483) · [第 21 条 · 义务](行为规范001.lean#L458) · [第 22 条 · 义务](行为规范001.lean#L462) · [23](汕头市防御雷电灾害条例.lean#L40) · [第 24 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 25 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 27 条 · 何时开始施行](条文补录001.lean#L1080) |
| [汕头市青年志愿服务促进条例](原文/汕头市青年志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L222) · [第 7 条 · 条件义务](条文补录401.lean#L496) · [第 8 条 · 义务](行为规范001.lean#L469) · [第 9 条 · 清单义务适用](条文补录2001.lean#L41) · [第 10 条 · 阶段义务](条文补录501.lean#L145) · [第 11 条 · 适应关系核对](条文补录2701.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L473) · [第 13 条 · 义务](行为规范001.lean#L477) · [第 14 条 · 并列行为核对](条文补录2301.lean#L194) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 16 条 · 清单义务适用](条文补录2001.lean#L55) · [第 17 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 18 条 · 分项义务](条文补录301.lean#L264) · [19](汕头市青年志愿服务促进条例.lean#L11) · [第 20 条 · 通知告知要求](条文补录2401.lean#L76) · [第 21 条 · 任一情形](条文补录001.lean#L1093) · [第 22 条 · 清单义务适用](条文补录2001.lean#L69) · [第 23 条 · 义务](行为规范001.lean#L481) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 26 条 · 禁止](行为规范001.lean#L485) · [第 27 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 28 条 · 鼓励事项](条文补录1501.lean#L54) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 30 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 31 条 · 周期办理](条文补录1201.lean#L247) · [第 32 条 · 鼓励事项](条文补录1501.lean#L68) · [第 33 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 34 条 · 义务](行为规范001.lean#L489) · [第 35 条 · 可选办理方式](条文补录3101.lean#L236) · [第 36 条 · 条件许可行为](条文补录901.lean#L142) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 38 条 · 分句条件义务](条文补录601.lean#L443) · [第 39 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 41 条 · 何时开始施行](条文补录14201.lean#L168) |
| [汕头市预防和查处窃电行为条例](原文/汕头市预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L285) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [6](汕头市预防和查处窃电行为条例.lean#L11) · [第 7 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 8 条 · 主体权利行使](条文补录901.lean#L155) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 10 条 · 义务](行为规范001.lean#L496) · [第 11 条 · 并列义务](条文补录401.lean#L509) · [第 12 条 · 及时办理](条文补录1201.lean#L260) · [第 13 条 · 符合要求核对](条文补录3801.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L500) · [第 15 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L522) · [第 17 条 · 日数余量](条文补录001.lean#L1112) · [第 18 条 · 日数余量](条文补录001.lean#L1125) · [第 19 条 · 数量上限](条文补录101.lean#L237) · [第 20 条 · 条件许可行为](条文补录901.lean#L168) · [第 21 条 · 数量上限](条文补录101.lean#L252) · [22](汕头市预防和查处窃电行为条例.lean#L30) · [第 23 条 · 义务](行为规范001.lean#L504) · [第 24 条 · 数量下限](条文补录101.lean#L267) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 27 条 · 罚款区间](数值规则.lean#L138) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 30 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 31 条 · 条件许可行为](条文补录901.lean#L181) · [第 32 条 · 列举行为行政处分核对](条文补录3401.lean#L96) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 34 条 · 何时开始施行](条文补录14201.lean#L182) |
| [汕头市噪声污染防治条例](原文/汕头市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 义务](行为规范001.lean#L126) · [第 5 条 · 并列公开核对](条文补录2301.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L130) · [第 7 条 · 义务](行为规范001.lean#L134) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 标准规范核对](条文补录1401.lean#L13) · [第 11 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 12 条 · 提前量](条文补录101.lean#L58) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 14 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 15 条 · 义务](行为规范001.lean#L138) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 21 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 22 条 · 明示途径核对](条文补录2701.lean#L12) · [第 23 条 · 及时办理](条文补录1201.lean#L52) · [第 24 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 25 条 · 罚款区间](条文补录001.lean#L142) · [第 26 条 · 罚款区间](数值规则.lean#L29) · [第 27 条 · 罚款区间](条文补录001.lean#L157) · [第 28 条 · 任一情形](条文补录001.lean#L170) · [第 29 条 · 法律法规转致](条文补录1001.lean#L39) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [汕头市城市供水用水条例](原文/汕头市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 并列行为核对](条文补录2301.lean#L40) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 分句条件义务](条文补录601.lean#L144) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L157) · [第 12 条 · 符合要求核对](条文补录3801.lean#L12) · [第 13 条 · 办理管理主体](条文补录2201.lean#L64) · [第 14 条 · 义务](行为规范001.lean#L145) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 制定编制主体](条文补录2201.lean#L77) · [第 17 条 · 义务](行为规范001.lean#L149) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 21 条 · 必经手续要求](条文补录3501.lean#L13) · [第 22 条 · 禁止行为](条文补录001.lean#L187) · [第 23 条 · 及时办理](条文补录1201.lean#L65) · [第 24 条 · 义务](行为规范001.lean#L153) · [第 25 条 · 标准规范核对](条文补录1401.lean#L39) · [第 26 条 · 条件义务](条文补录401.lean#L93) · [第 27 条 · 义务](行为规范001.lean#L157) · [第 28 条 · 义务](行为规范001.lean#L161) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 30 条 · 义务](行为规范001.lean#L165) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L169) · [第 34 条 · 签署事项核对](条文补录3001.lean#L25) · [第 35 条 · 期限余量](数值规则.lean#L42) · [第 36 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 37 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 38 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 39 条 · 义务](行为规范001.lean#L173) · [第 40 条 · 义务](行为规范001.lean#L177) · [第 41 条 · 日数余量](条文补录001.lean#L206) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 43 条 · 日数余量](条文补录001.lean#L220) · [第 44 条 · 分句条件禁止](条文补录601.lean#L209) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 46 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 47 条 · 义务](行为规范001.lean#L181) · [第 48 条 · 条件义务](条文补录401.lean#L106) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 50 条 · 加强工作](条文补录1701.lean#L25) · [第 51 条 · 义务](行为规范001.lean#L185) · [第 52 条 · 并列两项任务](条文补录1101.lean#L13) · [第 53 条 · 鼓励事项](条文补录1501.lean#L12) · [第 54 条 · 义务](行为规范001.lean#L189) · [第 55 条 · 义务](行为规范001.lean#L193) · [第 56 条 · 任一情形](条文补录001.lean#L234) · [第 57 条 · 义务](行为规范001.lean#L197) · [第 58 条 · 并列义务](条文补录401.lean#L119) · [第 59 条 · 阶段义务](条文补录501.lean#L41) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 61 条 · 义务](行为规范001.lean#L201) · [第 62 条 · 义务](行为规范001.lean#L205) · [第 63 条 · 罚款区间](条文补录001.lean#L253) · [第 64 条 · 罚款区间](条文补录001.lean#L270) · [第 65 条 · 任一情形](条文补录001.lean#L289) · [第 66 条 · 罚款区间](条文补录001.lean#L306) · [第 67 条 · 任一情形](条文补录001.lean#L319) · [第 68 条 · 罚款区间](条文补录001.lean#L336) · [第 69 条 · 罚款区间](条文补录001.lean#L352) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 71 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 73 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 74 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 75 条 · 何时开始施行](条文补录14201.lean#L42) |
| [汕头市旅游资源保护和开发条例](原文/汕头市旅游资源保护和开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 并列公开核对](条文补录2301.lean#L96) · [第 8 条 · 规划方案核对](条文补录1401.lean#L65) · [第 9 条 · 及时办理](条文补录1201.lean#L104) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L35) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L39) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 18 条 · 条件义务](条文补录401.lean#L223) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 21 条 · 条件义务](条文补录401.lean#L236) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 23 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 24 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 25 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 26 条 · 司法机关追究分支](条文补录1001.lean#L130) · [第 27 条 · 何时开始施行](条文补录14201.lean#L84) |
| [汕头市潮剧保护传承条例](原文/汕头市潮剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L98) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L29) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 并列义务](条文补录401.lean#L327) · [第 6 条 · 层级履行核对](条文补录4701.lean#L43) · [第 7 条 · 机构身份与应办事项记录](条文补录14803.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L249) · [第 9 条 · 制定编制主体](条文补录2201.lean#L90) · [第 10 条 · 普遍禁止](条文补录701.lean#L27) · [第 11 条 · 并列行为核对](条文补录2301.lean#L124) · [第 12 条 · 层级履行核对](条文补录4701.lean#L58) · [第 13 条 · 并列义务](条文补录401.lean#L340) · [第 14 条 · 鼓励支持职责核对](条文补录2801.lean#L26) · [第 15 条 · 可选办理方式](条文补录3101.lean#L96) · [第 16 条 · 义务](行为规范001.lean#L253) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 18 条 · 层级履行核对](条文补录4701.lean#L73) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 层级履行核对](条文补录4701.lean#L88) · [第 21 条 · 并列三项任务](条文补录1101.lean#L26) · [第 22 条 · 层级履行核对](条文补录4701.lean#L103) · [第 23 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 25 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 26 条 · 何时开始施行](条文补录001.lean#L874) |
| [汕头市练江流域水污染防治条例](原文/汕头市练江流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L332) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 7 条 · 义务](行为规范001.lean#L336) · [第 8 条 · 任一情形](条文补录001.lean#L1006) · [第 9 条 · 义务](行为规范001.lean#L340) · [第 10 条 · 义务](行为规范001.lean#L344) · [第 11 条 · 主体权利行使](条文补录901.lean#L129) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 义务](行为规范001.lean#L348) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L352) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 18 条 · 明示途径核对](条文补录2701.lean#L25) · [第 19 条 · 义务](行为规范001.lean#L356) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 21 条 · 分句条件禁止](条文补录601.lean#L404) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 23 条 · 义务](行为规范001.lean#L360) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 25 条 · 义务](行为规范001.lean#L364) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 28 条 · 义务](行为规范001.lean#L368) · [第 29 条 · 义务](行为规范001.lean#L372) · [第 30 条 · 义务](行为规范001.lean#L376) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 32 条 · 义务](行为规范001.lean#L380) · [第 33 条 · 义务](行为规范001.lean#L384) · [第 34 条 · 并列四项任务](条文补录1101.lean#L143) · [第 35 条 · 义务](行为规范001.lean#L388) · [第 36 条 · 义务](行为规范001.lean#L392) · [第 37 条 · 义务](行为规范001.lean#L396) · [第 38 条 · 办理管理主体](条文补录2201.lean#L155) · [第 39 条 · 书面方式](条文补录1201.lean#L195) · [第 40 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 41 条 · 义务](行为规范001.lean#L400) · [第 42 条 · 义务](行为规范001.lean#L404) · [第 43 条 · 义务](行为规范001.lean#L408) · [第 44 条 · 义务](行为规范001.lean#L412) · [第 45 条 · 义务](行为规范001.lean#L416) · [第 46 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 47 条 · 责任转致核对](条文补录3301.lean#L40) · [第 48 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 49 条 · 并列两项任务](条文补录1101.lean#L156) · [第 50 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 51 条 · 何时开始施行](条文补录14201.lean#L126) |
| [汕头市行政执法监督条例](原文/汕头市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 3 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 7 条 · 并列义务](条文补录401.lean#L418) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 9 条 · 分句条件义务](条文补录601.lean#L417) · [第 10 条 · 义务](行为规范001.lean#L423) · [第 11 条 · 周期办理](条文补录1201.lean#L208) · [第 12 条 · 并列行为核对](条文补录2301.lean#L166) · [第 13 条 · 工作日数余量](条文补录001.lean#L1023) · [第 14 条 · 日数余量](条文补录001.lean#L1047) · [第 15 条 · 义务](行为规范001.lean#L427) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 17 条 · 报告报送要求](条文补录2401.lean#L63) · [第 18 条 · 义务](行为规范001.lean#L431) · [第 19 条 · 义务](行为规范001.lean#L435) · [第 20 条 · 及时办理](条文补录1201.lean#L221) · [第 21 条 · 义务](行为规范001.lean#L439) · [第 22 条 · 条件义务](条文补录401.lean#L431) · [第 23 条 · 数量下限](条文补录101.lean#L225) · [第 24 条 · 条件义务](条文补录401.lean#L444) · [第 25 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 28 条 · 条件义务](条文补录401.lean#L457) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 30 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 34 条 · 工作日数余量](条文补录001.lean#L1060) · [第 35 条 · 并列行为核对](条文补录2301.lean#L180) · [第 36 条 · 期限余量](数值规则.lean#L110) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 38 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 39 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 40 条 · 何时开始施行](条文补录14201.lean#L154) |
