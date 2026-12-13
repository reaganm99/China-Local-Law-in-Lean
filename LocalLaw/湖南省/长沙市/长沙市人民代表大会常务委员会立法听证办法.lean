import Std

/- 《长沙市人民代表大会常务委员会立法听证办法》
长沙市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287ebb183926
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市人民代表大会常务委员会立法听证办法»

/- 原文
第十六条　听证会设书记员若干名，负责听证记录和其他有关事项。
-/

/- 听证会书记员的设置和职责。听证会须设书记员，书记员承担听证记录和其他有关事项。条文未列明具体员额。 -/
def hearingClerkArrangement (clerkCount : Nat) (handlesRecord handlesOtherMatters : Bool) : Bool :=
  decide (0 < clerkCount) && handlesRecord && handlesOtherMatters

theorem missingRecordDutyFails (clerkCount : Nat) :
    hearingClerkArrangement clerkCount false true = false := by
  simp [hearingClerkArrangement]

example : hearingClerkArrangement 2 true true = true := by decide
example : hearingClerkArrangement 0 true true = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市人民代表大会常务委员会立法听证办法»
