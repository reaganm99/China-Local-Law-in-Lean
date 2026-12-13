import Std

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286a72572901
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国野生动物保护法》办法»

/- 原文
第七条　禁止任何单位和个人在自然保护区或者国家、省重点保护野生动物的栖息地、繁殖地排放污水、废气，堆放垃圾，使用有毒、有害药物，制造噪音，捣毁其卵、巢、穴、洞以及实施其他破坏野生动物生息繁衍场所的行为。
-/

/- 保护区域的排污与垃圾堆放。自然保护区或者重点保护野生动物的栖息地、繁殖地内禁止排放污水、废气或堆放垃圾。 -/
def prohibitedDischargeOrDumping (reserve protectedHabitat wastewater exhaust dumping : Bool) : Bool :=
  (reserve || protectedHabitat) && (wastewater || exhaust || dumping)

theorem protectedHabitatDumpingProhibited (wastewater exhaust : Bool) :
    prohibitedDischargeOrDumping false true wastewater exhaust true = true := by
  cases wastewater <;> cases exhaust <;> decide

example : prohibitedDischargeOrDumping false true false false true = true := by decide
example : prohibitedDischargeOrDumping false false false false true = false := by decide

/- 原文
第三十三条　破坏国家或者省重点保护野生动物主要生息繁衍场所的，由野生动物主管部门责令停止破坏行为，限期恢复原状，根据破坏和恢复的程度，可以并处200元至5000元的罚款。
-/

/- 生息繁衍场所破坏的行政处理。对破坏国家或者省重点保护野生动物主要生息繁衍场所的行为，野生动物主管部门责令停止和限期恢复，并可根据破坏和恢复程度并处罚款。 -/
def correctiveOrdersComplete (stopOrder restoreWithDeadline : Bool) : Bool :=
  stopOrder && restoreWithDeadline

def additionalFineAllowed (mainSiteDamaged degreesReviewed : Bool) (amount : Nat) : Prop :=
  mainSiteDamaged = true ∧ degreesReviewed = true ∧ 200 ≤ amount ∧ amount ≤ 5000

theorem additionalFineWithinBounds {damaged reviewed : Bool} {amount : Nat}
    (h : additionalFineAllowed damaged reviewed amount) : 200 ≤ amount ∧ amount ≤ 5000 :=
  h.2.2

example : correctiveOrdersComplete true false = false := rfl
example : correctiveOrdersComplete true true = true := rfl
example : additionalFineAllowed true true 200 := by unfold additionalFineAllowed; decide
example : additionalFineAllowed true true 5000 := by unfold additionalFineAllowed; decide
example : ¬ additionalFineAllowed true true 5001 := by unfold additionalFineAllowed; decide
example : ¬ additionalFineAllowed true true 199 := by unfold additionalFineAllowed; decide
example : ¬ additionalFineAllowed true false 200 := by unfold additionalFineAllowed; decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国野生动物保护法》办法»
