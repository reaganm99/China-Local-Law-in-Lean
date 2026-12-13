import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第五十九条（节选）　知情不拒绝原则，是指艾滋病检测机构在明确告知公民提供艾滋病检测服务前提下，公民不提出拒绝的，即视为同意接受检测。
分项核对（知情不拒绝）
-/
-- 仅译检测机构明确告知提供该项检测服务且公民没有提出拒绝时视为同意，告知和未拒绝须有明确事实。
def appliesTo_e18947a3f914_59 (explicitNotice byTestingAgency declined : Bool) : Bool :=
  explicitNotice && (byTestingAgency && !declined)
theorem rule_e18947a3f914_59 (explicitNotice byTestingAgency declined : Bool) :
    appliesTo_e18947a3f914_59 explicitNotice byTestingAgency declined = true ↔ explicitNotice = true ∧ (byTestingAgency = true ∧ declined = false) := by
  simp [appliesTo_e18947a3f914_59]
example : appliesTo_e18947a3f914_59 true true false = true := by decide
example : appliesTo_e18947a3f914_59 true true true = false := by decide
example : appliesTo_e18947a3f914_59 true false true = false := by decide
example : appliesTo_e18947a3f914_59 true false false = false := by decide
example : appliesTo_e18947a3f914_59 false true true = false := by decide
example : appliesTo_e18947a3f914_59 false true false = false := by decide

end LocalLaw.Supplement
