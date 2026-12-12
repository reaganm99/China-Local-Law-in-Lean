import Std

/- 《广西壮族自治区新型墙体材料促进条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区新型墙体材料促进条例»

/- 原文
第十二条　在国家和自治区禁止使用实心粘土砖的城镇规划区内，除列入文物保护的古建筑修缮工程外，建设单位和个人应当按照国家和自治区规定使用新型墙体材料，不得使用实心粘土砖。
-/

/- 禁用实心粘土砖的城镇规划区建设工程。在规定禁用区域内，列入文物保护的古建筑修缮工程属于例外。 -/
def solidClayBrickBanApplies (inRestrictedPlanningArea protectedHistoricRepair : Bool) : Bool :=
  inRestrictedPlanningArea && !protectedHistoricRepair

theorem protected_repair_exception (inRestrictedPlanningArea : Bool) :
    solidClayBrickBanApplies inRestrictedPlanningArea true = false := by
  cases inRestrictedPlanningArea <;> decide

example : solidClayBrickBanApplies true false = true := by decide
example : solidClayBrickBanApplies true true = false := by decide
example : solidClayBrickBanApplies false false = false := by decide

/- 原文
第二十一条　违反本条例第八条第一款、第二十条第一款规定，建设单位未采用新型墙体材料的，由县级以上住房城乡建设行政主管部门责令改正，无法改正的，按非新型墙体砖使用量，处以每立方米十元罚款。
-/

/- 建设单位违反第八条第一款或第二十条第一款且未采用新型墙体材料。无法改正时按非新型墙体砖使用量每立方米十元计罚。体积取整数立方米。 -/
def wallMaterialFine (coveredViolation uncorrectable : Bool) (volumeM3 : Nat) : Option Nat :=
  if coveredViolation && uncorrectable then some (volumeM3 * 10) else none

theorem wall_material_fine_add_ten (volumeM3 : Nat) :
    wallMaterialFine true true (volumeM3 + 10) = some (volumeM3 * 10 + 100) := by
  simp [wallMaterialFine, Nat.add_mul]

example : wallMaterialFine true true 12 = some 120 := by decide
example : wallMaterialFine true false 12 = none := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区新型墙体材料促进条例»
