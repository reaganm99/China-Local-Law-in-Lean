import Std

/- 《汕头市人民代表大会常务委员会立法听证条例》
汕头市人民代表大会常务委员会 · 索引公布日 2003-11-27，施行日 2004-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市人民代表大会常务委员会立法听证条例»

/- 原文
第二条　市人民代表大会常务委员会（以下简称常委会）的立法听证工作，适用本条例。
-/

/- 适用范围。条例适用于市人大常委会的立法听证工作。 -/
def hearingScope (standingCommittee legislativeHearing : Bool) : Bool :=
  standingCommittee && legislativeHearing

theorem HearingScopeRule (standingCommittee : Bool) : hearingScope standingCommittee false = false := by
  simp [hearingScope]

example : hearingScope true true = true := by decide
example : hearingScope true false = false := by decide

/- 原文
第三条　本条例下列用语的含义为：
"听证"，是指常委会、市人民代表大会专门委员会（以下简称专门委员会）、常委会工作委员会（以下简称工作委员会）在立法工作中，按照本条例的规定，以听证会的形式收
集信息、听取意见的活动。
"听证机构"，是指举行听证会的常委会、专门委员会或工作委员会。
"听证人"，是指出席听证会的常委会、专门委员会、工作委员会的人员。
"主持人"，是指听证机构中负责主持听证会议的人员。
"陈述人"，是指参加听证会或者以其他形式陈述与听证事项有关事实、意见和建议的公民、法人或其他组织。
-/

/- 听证机构定义。举行听证会的常委会、专门委员会或工作委员会为听证机构。 -/
def hearingBody (holdsHearing standingCommittee specialCommittee workingCommittee : Bool) : Bool :=
  holdsHearing && (standingCommittee || specialCommittee || workingCommittee)

theorem HearingBodyRule (standingCommittee workingCommittee : Bool) : hearingBody false standingCommittee true workingCommittee = false := by
  simp [hearingBody]

example : hearingBody true false true false = true := by decide
example : hearingBody false false true false = false := by decide

/- 原文
第五条　听证应当遵循客观、平等、公正、公开的原则。
听证活动应当公开进行，新闻媒体可以报道，但依法不予公开的除外。
-/

/- 公开听证。听证原则上公开进行，依法不予公开的除外。 -/
def publicHearingRequired (hearing lawfulNonpublic : Bool) : Bool :=
  hearing && !lawfulNonpublic

theorem PublicHearingRequiredRule (hearing : Bool) : publicHearingRequired hearing true = false := by
  simp [publicHearingRequired]

example : publicHearingRequired true false = true := by decide
example : publicHearingRequired true true = false := by decide

/- 原文
第九条　常委会举行听证会，在常委会组成人员中确定听证人。听证人的人数不得少于常委会组成人员四分之一。
专门委员会、工作委员会举行听证会，在委员会中确定听证人，并可邀请常委会组成人员或有关委员会的负责人作为听证人。
-/

/- 常委会举行听证会的人数下限。常委会举行听证会时，听证人数不得少于其组成人数的四分之一。 -/
def hearingMinimum (members hearers : Nat) : Bool :=
  decide (members ≤ 4 * hearers)

theorem HearingMinimumRule  : hearingMinimum 8 2 = true := by
  decide

example : hearingMinimum 8 2 = true := by decide
example : hearingMinimum 9 2 = false := by decide

/- 原文
第十六条　有关组织和个人对确定的陈述人身份或者利害关系各方陈述人的人数有异议的，可以在举行听证会七日前向听证机构提出，由听证机构决定是否变更。
-/

/- 对陈述人安排提出异议的时间与对象。对确定的陈述人身份或各方陈述人人数有异议，可以在听证会七日前向听证机构提出。 -/
def hearingObjection (eligibleGround toHearingBody : Bool) (daysBefore : Nat) : Bool :=
  eligibleGround && toHearingBody && decide (7 ≤ daysBefore)

theorem HearingObjectionRule (eligibleGround : Bool) (daysBefore : Nat) : hearingObjection eligibleGround false daysBefore = false := by
  simp [hearingObjection]

example : hearingObjection true true 7 = true := by decide
example : hearingObjection true true 6 = false := by decide

/- 原文
第二十一条　有关公民、法人或其他组织可以在举行听证会七日前向听证机构提出旁听申请，由听证机构根据举行听证会的具体情况，确定听证会旁听人员，并在举行听证会三日前通知其凭旁听证参加旁听。
-/

/- 旁听申请期限及受理对象。有关公民、法人或其他组织可在听证会七日前向听证机构申请旁听。 -/
def observationApplication (toHearingBody : Bool) (daysBefore : Nat) : Bool :=
  toHearingBody && decide (7 ≤ daysBefore)

theorem ObservationApplicationRule (toHearingBody : Bool) : observationApplication toHearingBody 6 = false := by
  simp [observationApplication]

example : observationApplication true 7 = true := by decide
example : observationApplication true 6 = false := by decide

/- 原文
第二十七条　陈述人一次发言的时间由主持人确定，陈述人应在规定的时限内完成陈述，但主持人根据情况可以决定适当延长其发言时间。
-/

/- 一次发言时间。陈述应在主持人确定的时限内完成，主持人可决定适当延长。 -/
def statementTime (initialLimit authorizedExtension elapsed : Nat) : Bool :=
  decide (elapsed ≤ initialLimit + authorizedExtension)

theorem StatementTimeRule  : statementTime 10 0 11 = false := by
  decide

example : statementTime 10 2 12 = true := by decide
example : statementTime 10 0 11 = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市人民代表大会常务委员会立法听证条例»
