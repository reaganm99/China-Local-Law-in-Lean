import Std

/- 《辽源市冰雪产业发展条例》
辽源市人民代表大会常务委员会 · 索引公布日 2025-04-14，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市冰雪产业发展条例»

/- 原文
第九条　市、县（区）体育主管部门和具备条件的学校，可以利用现有体育场馆、场地浇建符合标准的滑冰场，冰场面积、冰层厚度、防护设施、照明设备等应当达到规定标准。
-/

/- 利用现有体育场馆和场地浇建滑冰场。相关体育主管部门或具备条件的学校可以利用现有场地浇建符合规定标准的滑冰场。 -/
def existingRinkConstruction (sportsAuthority eligibleSchool existingVenue
    meetsStandards : Bool) : Prop :=
  (sportsAuthority = true ∨ eligibleSchool = true) ∧
    existingVenue = true ∧ meetsStandards = true
theorem existingRinkConstructionIff (sportsAuthority eligibleSchool meetsStandards : Bool) :
    existingRinkConstruction sportsAuthority eligibleSchool true meetsStandards ↔
      (sportsAuthority = true ∨ eligibleSchool = true) ∧ meetsStandards = true := by
  simp [existingRinkConstruction]
example : existingRinkConstruction false true true true := by
  unfold existingRinkConstruction
  decide
example : ¬ existingRinkConstruction true false true false := by
  unfold existingRinkConstruction
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市冰雪产业发展条例»
