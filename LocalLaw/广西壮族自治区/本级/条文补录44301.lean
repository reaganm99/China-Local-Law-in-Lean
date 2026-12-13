import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十九条（节选）　经检疫合格并取得检疫证明的动物产品到达目的地后，需要转运、分销的，可以凭加盖供应商有效印章的销售单和检疫证明复印件、检疫标志等进行转运或者分销。
转运分销的凭证许可分支
-/
-- 限已经检疫合格且取得证明的动物产品，销售单须有供应商有效印章，仅核对明列凭据路径。
def appliesTo_3e6731c08208_29 (eligibleAnimalProduct arrived redistribution transfer stampedSalesSlip certificateCopy inspectionMark : Bool) : Bool :=
  eligibleAnimalProduct && arrived && (redistribution || transfer) && stampedSalesSlip && certificateCopy && inspectionMark
theorem rule_3e6731c08208_29 : appliesTo_3e6731c08208_29 true true false true true true true = true ∧ appliesTo_3e6731c08208_29 false true false true true true true = false := by decide
example : appliesTo_3e6731c08208_29 true true false true true true true = true := by decide
example : appliesTo_3e6731c08208_29 true true true false true true true = true := by decide
example : appliesTo_3e6731c08208_29 false true false true true true true = false := by decide
example : appliesTo_3e6731c08208_29 true false false true true true true = false := by decide
example : appliesTo_3e6731c08208_29 true true false false true true true = false := by decide
example : appliesTo_3e6731c08208_29 true true false true false true true = false := by decide
example : appliesTo_3e6731c08208_29 true true false true true false true = false := by decide
example : appliesTo_3e6731c08208_29 true true false true true true false = false := by decide

end LocalLaw.Supplement
