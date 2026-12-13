import Std

/- 《太原市城乡建设档案管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
-/

namespace LocalLaw.«山西省».«太原市».«太原市城乡建设档案管理条例»

/- 原文
第二十条　城乡建设档案管理机构对馆藏的重要珍贵档案应当用复制件代替原件提供利用。载有档案馆签章标识的档案复制件，具有与档案原件同等的效力。
-/

/- 馆藏重要珍贵档案的利用及复制件效力。重要珍贵馆藏档案应以复制件提供利用，载有馆签章标识的复制件与原件效力相同 -/
def substituteRequired (importantPreciousHolding : Bool) : Bool :=
  importantPreciousHolding

def copyHasOriginalEffect (copy bearsArchiveSeal : Bool) : Bool :=
  copy && bearsArchiveSeal

def qualifyingSubstitute (importantPreciousHolding copy bearsArchiveSeal : Bool) : Bool :=
  (substituteRequired importantPreciousHolding && copy) &&
    copyHasOriginalEffect copy bearsArchiveSeal

theorem bothCopyConditions (holding copy marked : Bool) :
    qualifyingSubstitute holding copy marked = true ↔
      holding = true ∧ copy = true ∧ marked = true := by
  cases holding <;> cases copy <;> cases marked <;> decide

example : qualifyingSubstitute true true true = true := rfl
example : qualifyingSubstitute true true false = false := rfl

/- 原文
第二十九条　违反本条例规定，未报送测绘成果或者报送的测绘成果资料不真实，造成地下建筑物、构筑物、管线被损坏的，应当依法承担责任。
-/

/- 违法报送并造成地下设施损坏的责任。未报送或报送不实，且相应行为造成所列地下设施损坏的，应依法承担责任 -/
def reportingLiability (submitted truthful causedCoveredDamage : Bool) : Bool :=
  (!submitted || !truthful) && causedCoveredDamage

theorem submittedRequiresFalseAndDamage (truthful causedDamage : Bool) :
    reportingLiability true truthful causedDamage = true ↔
      truthful = false ∧ causedDamage = true := by
  cases truthful <;> cases causedDamage <;> decide

example : reportingLiability false true true = true := rfl
example : reportingLiability true false false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市城乡建设档案管理条例»
