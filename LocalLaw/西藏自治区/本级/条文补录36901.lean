import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第十六条（节选）　职工代表因履行代表职权而占用工作时间的，其工资福利及其他待遇不受影响。
履职占用工时待遇保障
-/
-- 核对工资福利等受到保障的情形。只计算履行代表职权所占的工作时间。
def repDutyBenefits_573444d651a1_16 (employeeRepresentative exercisingMandate usesWorkTime : Bool) : Bool :=
  employeeRepresentative && exercisingMandate && usesWorkTime
theorem rule_573444d651a1_16 : repDutyBenefits_573444d651a1_16 true true true = true ∧ repDutyBenefits_573444d651a1_16 true false true = false := by decide
example : repDutyBenefits_573444d651a1_16 true true true = true := by decide
example : repDutyBenefits_573444d651a1_16 true false true = false := by decide
example : repDutyBenefits_573444d651a1_16 true true false = false := by decide
example : repDutyBenefits_573444d651a1_16 false true true = false := by decide

end LocalLaw.Supplement
