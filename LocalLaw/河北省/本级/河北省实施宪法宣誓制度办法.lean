import Std

/- 《河北省实施宪法宣誓制度办法》
河北省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-05-31
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164e9b3f91d099e
-/

namespace LocalLaw.«河北省».«本级».«河北省实施宪法宣誓制度办法»

/- 原文
第二条　各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者决定任命、任命的国家工作人员，各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，应当公开进行宪法宣誓。
-/

/- 国家工作人员公开宣誓。区分人大选举任命、县级以上人大常委会选举任命及行政监察审判检察机关任命。 -/
inductive OathAppointer where
  | congress | standingCommittee | government | supervision | court | procuratorate | other
  deriving DecidableEq

inductive OathSelection where
  | election | appointmentDecision | appointment | other
  deriving DecidableEq

def publicOathRequired (appointer : OathAppointer) (selection : OathSelection)
    (countyOrAbove statePersonnel : Bool) : Bool :=
  statePersonnel &&
    (match appointer with
    | .congress => selection != .other
    | .standingCommittee => countyOrAbove && selection != .other
    | .government | .supervision | .court | .procuratorate => selection == .appointment
    | .other => false)

theorem standingCommitteeDecisionRequiresOath :
    publicOathRequired .standingCommittee .appointmentDecision true true = true := by decide

example : publicOathRequired .government .appointment false true = true := by decide
example : publicOathRequired .standingCommittee .appointmentDecision false true = false := by decide

/- 原文
第四条　宣誓的场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
宣誓仪式应当奏唱中华人民共和国国歌。
-/

/- 宣誓场所和仪式。场所须庄重严肃，悬挂国旗或国徽，且仪式须奏唱国歌。 -/
def oathCeremonyComplies (solemn serious flag emblem anthem : Bool) : Bool :=
  solemn && serious && (flag || emblem) && anthem

theorem emblemSufficesWithOtherRequirements :
    oathCeremonyComplies true true false true true = true := by decide

example : oathCeremonyComplies true true true false true = true := by decide
example : oathCeremonyComplies true true true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施宪法宣誓制度办法»
