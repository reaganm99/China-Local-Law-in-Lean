import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第十一条（节选）　教师继续教育所需经费，按不低于在职教师工资总额的２％在年度教育事业费中专项列支。
教育专项支出下限
-/
def continuingEducation_9ed8dc006024_11 (annualEducationBudget earmarked : Bool) (activePayroll expenses : Nat) : Bool :=
  annualEducationBudget && earmarked && decide (2 * activePayroll ≤ 100 * expenses)
theorem rule_9ed8dc006024_11 (p e : Nat) :
    continuingEducation_9ed8dc006024_11 true true p e = true ↔ 2*p ≤ 100*e := by simp [continuingEducation_9ed8dc006024_11]
example : continuingEducation_9ed8dc006024_11 true true 10000 200 = true := by decide
example : continuingEducation_9ed8dc006024_11 true true 10001 200 = false := by decide
example : continuingEducation_9ed8dc006024_11 true false 10000 201 = false := by decide

end LocalLaw.Supplement
