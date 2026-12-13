import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第六十一条（节选）　本条例所称仲裁不包括劳动人事争议仲裁和农业集体经济组织内部的农业承包合同纠纷的仲裁。
本条例仲裁概念排除项
-/
-- 仅核对本条例定义所排除的仲裁范围，不判断能否通过其他程序解决。
def appliesTo_711c07427cd1_61 (laborPersonnelDispute internalAgriculturalCollective agriculturalContractDispute : Bool) : Bool :=
  laborPersonnelDispute || (internalAgriculturalCollective && agriculturalContractDispute)
theorem rule_711c07427cd1_61 : appliesTo_711c07427cd1_61 false true true = true ∧ appliesTo_711c07427cd1_61 false false false = false := by decide
example : appliesTo_711c07427cd1_61 false true true = true := by decide
example : appliesTo_711c07427cd1_61 true false false = true := by decide
example : appliesTo_711c07427cd1_61 false false false = false := by decide
example : appliesTo_711c07427cd1_61 false false true = false := by decide
example : appliesTo_711c07427cd1_61 false true false = false := by decide

end LocalLaw.Supplement
