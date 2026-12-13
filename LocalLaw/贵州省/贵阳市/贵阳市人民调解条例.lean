import Std

/- 《贵阳市人民调解条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市人民调解条例»

/- 原文
第四条　建立、完善人民调解、行政调解、司法调解相衔接的工作机制。
-/

/- 三类调解衔接。建立并完善人民调解、行政调解与司法调解相衔接的工作机制 -/
def coordinationCoversRequiredTypes (people administrative judicial : Bool) : Bool :=
  people && administrative && judicial

theorem coordination_requires_judicial_mediation (people administrative : Bool) :
    coordinationCoversRequiredTypes people administrative false = false := by
  simp [coordinationCoversRequiredTypes]

example : coordinationCoversRequiredTypes true true true = true := rfl
example : coordinationCoversRequiredTypes true false true = false := rfl

/- 原文
第五条　人民调解委员会调解民间纠纷不收费。
-/

/- 人民调解免费。人民调解委员会调解民间纠纷不得收费 -/
def violatesMediationFeeRule (byCommittee civilDispute chargedFee : Bool) : Bool :=
  byCommittee && civilDispute && chargedFee

theorem civil_mediation_charge_violates_rule :
    violatesMediationFeeRule true true true = true := rfl

example : violatesMediationFeeRule true true false = false := rfl
example : violatesMediationFeeRule false true true = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市人民调解条例»
