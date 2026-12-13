import Std

/- 《鹤壁市地方立法条例》
鹤壁市人民代表大会 · 索引公布日 2026-06-23，施行日 2026-06-23
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市地方立法条例»

/- 原文
第五十六条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
-/

/- 地方性法规解释的效力。市人大常委会作出的地方性法规解释与地方性法规具有同等效力。 -/
inductive LocalInstrument
  | localRegulation
  | standingCommitteeInterpretation
  | otherInterpretation

def hasLocalRegulationEffect : LocalInstrument → Bool
  | .localRegulation => true
  | .standingCommitteeInterpretation => true
  | .otherInterpretation => false

theorem standing_committee_interpretation_equal_effect :
    hasLocalRegulationEffect .standingCommitteeInterpretation =
      hasLocalRegulationEffect .localRegulation := by rfl

example : hasLocalRegulationEffect .standingCommitteeInterpretation = true := by decide
example : hasLocalRegulationEffect .otherInterpretation = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市地方立法条例»
