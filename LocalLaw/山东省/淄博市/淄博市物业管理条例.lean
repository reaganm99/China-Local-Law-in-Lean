import Std

/- 《淄博市物业管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2025-11-24，施行日 2025-11-24
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市物业管理条例»

/- 原文
第八十七条　村民委员会的物业管理职责参照本条例规定的居民委员会职责执行。
-/

/- 参照执行的主体。村民委员会办理物业管理职责，参照居民委员会的条例职责。 -/
def appliesResidentsCommitteeDutiesByReference (villageCommittee propertyManagementDuty : Bool) : Bool :=
  villageCommittee && propertyManagementDuty
theorem villagePropertyManagementReference (villageCommittee propertyManagementDuty : Bool) :
    appliesResidentsCommitteeDutiesByReference villageCommittee propertyManagementDuty = true ↔
    villageCommittee = true ∧ propertyManagementDuty = true := by
  simp [appliesResidentsCommitteeDutiesByReference, Bool.and_eq_true]
example : appliesResidentsCommitteeDutiesByReference true true = true := by decide
example : appliesResidentsCommitteeDutiesByReference true false = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市物业管理条例»
