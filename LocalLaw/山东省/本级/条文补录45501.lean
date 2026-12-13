import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第六条（节选）　女职工到配偶工作地点生育，在生育休假期间，超过五十六天（双生、难产七十天，按我省规定二十五周岁以上实行计划生育者增加产假四周）产假以后，又与配偶继续团聚三十天的，视为探亲假，可准予报销一次往返路费，但两人都不再享受当年的探望配偶待遇。
异地生育休假视为探亲假的分支
-/
-- 须已超过按条文及附加情形确定的产假期且继续团聚三十天，核对视为探亲假的条件，不推定费用获准报销，链接仅取显示文字。
def appliesTo_fab5dfd5c1aa_6 (femaleEmployee atSpouseWorkplace duringChildbirthLeave beyondApplicableMaternityPeriod furtherReunionThirtyDays : Bool) : Bool :=
  femaleEmployee && atSpouseWorkplace && duringChildbirthLeave && beyondApplicableMaternityPeriod && furtherReunionThirtyDays
theorem rule_fab5dfd5c1aa_6 : appliesTo_fab5dfd5c1aa_6 true true true true true = true ∧ appliesTo_fab5dfd5c1aa_6 false true true true true = false := by decide
example : appliesTo_fab5dfd5c1aa_6 true true true true true = true := by decide
example : appliesTo_fab5dfd5c1aa_6 false true true true true = false := by decide
example : appliesTo_fab5dfd5c1aa_6 true false true true true = false := by decide
example : appliesTo_fab5dfd5c1aa_6 true true false true true = false := by decide
example : appliesTo_fab5dfd5c1aa_6 true true true false true = false := by decide
example : appliesTo_fab5dfd5c1aa_6 true true true true false = false := by decide

end LocalLaw.Supplement
