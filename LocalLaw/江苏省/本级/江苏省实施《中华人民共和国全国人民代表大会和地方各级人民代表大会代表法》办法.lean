import Std

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2026-01-20，施行日 2026-01-20
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第九条　代表按照人民代表大会会议日程，参加大会全体会议、代表团全体会议、小组会议，审议列入会议议程的各项议案、报告和其他议题。
代表可以被推选或者受邀请列席主席团会议、专门委员会会议，发表意见。
代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言。在大会全体会议上临时要求发言的，经大会执行主席同意始得发言。
代表应当围绕会议议题发表意见，遵守议事规则。
-/

/- 大会全体会议发言程序。会前提出发言要求的须向大会秘书处报名并由执行主席安排，会上临时提出的须经执行主席同意。 -/
def PlenarySpeakingProcedure
    (registeredBeforeMeeting chairScheduled requestedDuringMeeting chairConsented : Prop) : Prop :=
  (registeredBeforeMeeting ∧ chairScheduled) ∨ (requestedDuringMeeting ∧ chairConsented)

theorem withoutConsentNeedsAdvanceRegistration
    {registeredBeforeMeeting chairScheduled requestedDuringMeeting chairConsented : Prop}
    (h : PlenarySpeakingProcedure registeredBeforeMeeting chairScheduled requestedDuringMeeting chairConsented)
    (noConsent : ¬ chairConsented) : registeredBeforeMeeting ∧ chairScheduled :=
  h.resolve_right (fun temporary => noConsent temporary.2)

example : PlenarySpeakingProcedure False False True True := by
  unfold PlenarySpeakingProcedure
  decide

example : ¬ PlenarySpeakingProcedure True False True False := by
  unfold PlenarySpeakingProcedure
  decide

/- 原文
第二十五条　省、设区的市人民代表大会代表开展闭会期间的活动，一般在原选举单位的行政区域内进行；根据履职需要和本级人民代表大会常务委员会的安排，也可以在本行政区域内跨原选举单位进行视察、开展专题调研活动。
-/

/- 省和设区的市人大代表跨原选举单位活动。闭会期间跨原选举单位进行视察或专题调研须有履职需要、本级常委会安排，并在本行政区域内进行。 -/
def CrossElectoralUnitActivity
    (insideJurisdiction dutyNeed arranged inspection targetedResearch : Prop) : Prop :=
  insideJurisdiction ∧ dutyNeed ∧ arranged ∧ (inspection ∨ targetedResearch)

theorem crossElectoralUnitNeedsDutyAndArrangement
    {insideJurisdiction dutyNeed arranged inspection targetedResearch : Prop}
    (h : CrossElectoralUnitActivity insideJurisdiction dutyNeed arranged inspection targetedResearch) :
    dutyNeed ∧ arranged :=
  ⟨h.2.1, h.2.2.1⟩

example : CrossElectoralUnitActivity True True True False True := by
  unfold CrossElectoralUnitActivity
  decide

example : ¬ CrossElectoralUnitActivity True True False True False := by
  unfold CrossElectoralUnitActivity
  decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»
