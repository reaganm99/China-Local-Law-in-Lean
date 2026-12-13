import Std

/- 《辽宁省林木种子管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-07-27
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省林木种子管理条例»

/- 原文
第二十八条　对违反本条例的行为，《种子法》已有处罚规定的，依照其规定予以处罚。
-/

/- 全条。违反本条例的行为已有《种子法》处罚规定时，依照该法处罚。 -/
structure PenaltyCase where
  violatesRegulation : Prop
  seedLawProvidesPenalty : Prop

def mustApplySeedLawPenalty (matter : PenaltyCase) : Prop :=
  matter.violatesRegulation ∧ matter.seedLawProvidesPenalty

theorem statutoryPenaltyReferral (matter : PenaltyCase) :
    mustApplySeedLawPenalty matter ↔
      matter.violatesRegulation ∧ matter.seedLawProvidesPenalty := Iff.rfl

example (matter : PenaltyCase) (violation : matter.violatesRegulation)
    (applicable : matter.seedLawProvidesPenalty) :
    mustApplySeedLawPenalty matter := ⟨violation, applicable⟩

example (matter : PenaltyCase) (absent : ¬ matter.seedLawProvidesPenalty) :
    ¬ mustApplySeedLawPenalty matter := fun duty => absent duty.2

end LocalLaw.«辽宁省».«本级».«辽宁省林木种子管理条例»
