import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第三十五条（节选）　集体合同期满或者双方约定的终止条件出现，集体合同即行终止。集体合同期满前3个月内，合同双方均可向对方提出重新签订或续订集体合同的要求。
集体合同届满前提出续订或重签
-/
-- 只核未终止的集体合同距届满尚余一至三整个月时，双方任一方向对方提出重新签订或续订的情形。不处理零头月份和已终止后的请求。
def collectiveContract_c4ae13643224_35 (expired agreedEnd : Bool) (remainingMonths : Nat) (party newOrRenew : Bool) : Bool :=
  !expired && !agreedEnd && party && newOrRenew && decide (1 ≤ remainingMonths ∧ remainingMonths ≤ 3)
theorem rule_c4ae13643224_35 : collectiveContract_c4ae13643224_35 false false 3 true true = true ∧ collectiveContract_c4ae13643224_35 false false 4 true true = false := by decide
example : collectiveContract_c4ae13643224_35 false false 3 true true = true := by decide
example : collectiveContract_c4ae13643224_35 false false 1 true true = true := by decide
example : collectiveContract_c4ae13643224_35 false false 4 true true = false := by decide
example : collectiveContract_c4ae13643224_35 false true 2 true true = false := by decide
example : collectiveContract_c4ae13643224_35 false false 2 false true = false := by decide

end LocalLaw.Supplement
