import Std

/- 《兰州市田字型基层治理促进条例》
兰州市人民代表大会常务委员会 · 索引公布日 2026-06-16，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市田字型基层治理促进条例»

/- 原文
第十二条　村（居）民小组在村（居）民委员会的组织下开展活动，并接受村（居）民委员会的指导。
-/

/- 村（居）民小组开展活动的组织与指导。小组活动由村（居）民委员会组织，小组接受该委员会指导。 -/
def groupActivityMeetsRequirements (committeeOrganizes groupAcceptsCommitteeGuidance : Bool) : Bool :=
  committeeOrganizes && groupAcceptsCommitteeGuidance

theorem guidanceAloneDoesNotSatisfyActivityRequirements :
    groupActivityMeetsRequirements false true = false := by decide

example : groupActivityMeetsRequirements true true = true := by decide
example : groupActivityMeetsRequirements true false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市田字型基层治理促进条例»
