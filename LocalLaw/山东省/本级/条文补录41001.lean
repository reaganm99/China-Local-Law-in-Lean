import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第四十二条（节选）　在本省毗邻海域内使用特定海域不足三个月，可能对国防安全、海上交通安全和其他用海活动造成重大影响的排他性用海活动，参照本条例有关规定办理临时海域使用证。
毗邻海域临时使用证
-/
-- 毗邻海域临时使用证。限特定海域排他使用，重大影响可能性由外部核对，以已满月数判断不足三个月。
def temporarySeaUse_26f07fd0c6c7_42 (adjacentWaters exclusiveUse seriousImpactPossible : Bool) (months : Nat) : Bool :=
  adjacentWaters && exclusiveUse && seriousImpactPossible && decide (months < 3)
theorem rule_26f07fd0c6c7_42 : temporarySeaUse_26f07fd0c6c7_42 true true true 2 = true ∧ temporarySeaUse_26f07fd0c6c7_42 true true true 3 = false := by decide
example : temporarySeaUse_26f07fd0c6c7_42 true true true 2 = true := by decide
example : temporarySeaUse_26f07fd0c6c7_42 true true true 3 = false := by decide
example : temporarySeaUse_26f07fd0c6c7_42 true false true 2 = false := by decide
example : temporarySeaUse_26f07fd0c6c7_42 true true false 1 = false := by decide

end LocalLaw.Supplement
