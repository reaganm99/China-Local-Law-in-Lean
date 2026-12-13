import Std

/- 《淄博市基本农田保护办法》
淄博市人民代表大会常务委员会 · 索引公布日 2018-09-25，施行日 2018-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市基本农田保护办法»

/- 原文
第三条　基本农田保护应当贯彻"全面规划、合理利用、用养结合、严格管理"的方针。
-/

/- 基本农田保护方针。基本农田保护并行贯彻全面规划、合理利用、用养结合和严格管理。 -/
def implementsFarmlandPolicy (comprehensivePlanning reasonableUse useAndConservation strictManagement : Bool) : Bool := comprehensivePlanning && reasonableUse && useAndConservation && strictManagement
theorem implementsFarmlandPolicyConditions (comprehensivePlanning reasonableUse useAndConservation strictManagement : Bool) :
    implementsFarmlandPolicy comprehensivePlanning reasonableUse useAndConservation strictManagement = (comprehensivePlanning && reasonableUse && useAndConservation && strictManagement) := rfl
example : implementsFarmlandPolicy true true true true = true := by decide
example : implementsFarmlandPolicy true true true false = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市基本农田保护办法»
