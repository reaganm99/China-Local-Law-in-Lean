import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第十五条（节选）　个体工商户不得与员工、学徒签订免除或者减轻其对员工、学徒因安全生产事故伤亡依法应当承担责任的协议。
个体工商户生产事故免责约定
-/
-- 判定禁止签订的协议，限生产安全事故伤亡法定责任，不推断其他协议的效力。
def appliesTo_7dfbe8463b86_15 (individualBusiness employee apprentice statutoryAccidentLiability waiver reduction : Bool) : Bool :=
  individualBusiness && (employee || apprentice) && statutoryAccidentLiability && (waiver || reduction)
theorem rule_7dfbe8463b86_15 : appliesTo_7dfbe8463b86_15 true false true true false true = true ∧ appliesTo_7dfbe8463b86_15 false false true true false true = false := by decide
example : appliesTo_7dfbe8463b86_15 true false true true false true = true := by decide
example : appliesTo_7dfbe8463b86_15 true false true true true false = true := by decide
example : appliesTo_7dfbe8463b86_15 true true false true false true = true := by decide
example : appliesTo_7dfbe8463b86_15 true true false true true false = true := by decide
example : appliesTo_7dfbe8463b86_15 false false true true false true = false := by decide
example : appliesTo_7dfbe8463b86_15 true false false true false true = false := by decide
example : appliesTo_7dfbe8463b86_15 true false true false false true = false := by decide
example : appliesTo_7dfbe8463b86_15 true false true true false false = false := by decide

end LocalLaw.Supplement
