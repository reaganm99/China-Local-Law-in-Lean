import Std

/- 《资阳市中心城区山体保护条例》
资阳市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
-/

namespace LocalLaw.«四川省».«资阳市».«资阳市中心城区山体保护条例»

/- 原文
第三条　本条例所称山体，是指符合下列条件之一的低山和丘陵：
（一）对城市生态屏障、景观统领、视线通廊起重要作用；
（二）承载城市居民共同历史记忆；
（三）具有防洪排涝、饮用水水源保护、生态修复、生态防护等功能；
（四）具有其他特殊生态、经济、社会或者文化价值确需保护的。
山体保护，是对前款所列山体的地质地貌、自然生态、人文景观等进行保护和修复。
-/

/- 纳入条例定义的山体。山体须是低山或丘陵，同时符合四类条件至少一类。第四类须具有其他特殊价值且确需保护。 -/
def coveredHill (lowMountainOrHill landscape memory function specialValue needsProtection : Bool) : Bool :=
  lowMountainOrHill && (landscape || memory || function || (specialValue && needsProtection))

theorem specialValueAloneInsufficient (landform : Bool) :
    coveredHill landform false false false true false = false := by
  cases landform <;> rfl

example : coveredHill true false true false false false = true := rfl
example : coveredHill false true true true true true = false := rfl

/- 原文
第二十八条　修复治理责任人未予修复治理或者修复治理未达到规定要求的，由自然资源和规划主管部门责令限期修复治理，期满仍未达到规定要求的，由自然资源和规划主管部门代为修复治理，或者委托第三方修复治理，所需费用经第三方按社会公允原则评估认定后由责任人承担。
前款规定的修复治理费用包括制定、实施修复治理方案的费用，修复治理期间的监测、监管费用，修复治理完成后的验收费用、修复治理效果评估费用及其它修复治理所产生的费用。
-/

/- 限期修复、代为修复和费用承担。未修复或未达要求时责令限期修复，期满仍未达要求时可由机关或受托方代为履行。代为修复费用依第三方公允评估后由责任人承担。 -/
def orderRepair (repaired meetsRequirements : Bool) : Bool :=
  !(repaired && meetsRequirements)

def substituteRepair (deadlineExpired meetsRequirements : Bool) : Bool :=
  deadlineExpired && !meetsRequirements

def assignRepairCost (substituted fairlyAssessedByThirdParty : Bool) : Bool :=
  substituted && fairlyAssessedByThirdParty

theorem unassessedCostNotAssigned (substituted : Bool) :
    assignRepairCost substituted false = false := by
  cases substituted <;> rfl

example : orderRepair true false = true := rfl
example : substituteRepair false false = false := rfl
example : assignRepairCost true true = true := rfl

end LocalLaw.«四川省».«资阳市».«资阳市中心城区山体保护条例»
