import Std

/- 《衡水湖保护和治理条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
-/

namespace LocalLaw.«河北省».«本级».«衡水湖保护和治理条例»

/- 原文
第十四条　衡水市、自然保护区内县级人民政府应当根据衡水湖环境承载能力、生态服务功能，对自然保护区内村庄进行环境治理和生态修复。
-/

/- 保护区内村庄治理。衡水市和自然保护区内县级政府应按环境承载能力和生态服务功能实施环境治理与生态修复 -/
def villageGovernanceMet (responsibleGovernment villageInReserve capacityConsidered
    serviceConsidered environmentGoverned ecologyRestored : Bool) : Bool :=
  !(responsibleGovernment && villageInReserve) ||
    (capacityConsidered && serviceConsidered && environmentGoverned && ecologyRestored)

theorem villageGovernanceRequiresAllElements
    (capacity service governance restoration : Bool)
    (met : villageGovernanceMet true true capacity service governance restoration = true) :
    capacity = true ∧ service = true ∧ governance = true ∧ restoration = true := by
  simpa [villageGovernanceMet, Bool.and_eq_true, and_assoc] using met

example : villageGovernanceMet true true true true true true = true := by decide
example : villageGovernanceMet true true true true true false = false := by decide

/- 原文
第五十九条　违反本条例规定，破坏自然保护区鸟类等野生动物栖息地的，由县级以上人民政府有关部门责令停止破坏行为，限期恢复原状。破坏国家或者地方重点保护野生动物主要栖息地的，并处恢复原状所需费用三倍以下的罚款；破坏非国家或者地方重点保护野生动物主要栖息地的，并处恢复原状所需费用二倍以下的罚款。
-/

/- 破坏保护区野生动物栖息地的行政处置。破坏保护区野生动物栖息地，应责令停止并限期恢复；破坏主要栖息地还应受罚，重点保护野生动物适用费用三倍上限，其他野生动物适用二倍上限 -/
def habitatFineCap (primary keyProtected : Bool) (restorationCost : Nat) : Option Nat :=
  if primary then some ((if keyProtected then 3 else 2) * restorationCost) else none

def habitatEnforcement (violation primary keyProtected : Bool) (restorationCost : Nat) :
    Bool × Bool × Option Nat :=
  if violation then (true, true, habitatFineCap primary keyProtected restorationCost)
  else (false, false, none)

theorem primaryHabitatFineCap (cost : Nat) :
    habitatEnforcement true true true cost = (true, true, some (3 * cost)) ∧
    habitatEnforcement true true false cost = (true, true, some (2 * cost)) := by
  constructor <;> rfl

example : habitatEnforcement true true true 100 = (true, true, some 300) := by decide
example : habitatEnforcement true false true 100 = (true, true, none) := by decide

end LocalLaw.«河北省».«本级».«衡水湖保护和治理条例»
