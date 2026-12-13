import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第十三条（节选）　商品房现售，除符合本条例第七条第（一）（二）项规定的条件外，还应当符合下列条件：（一）已通过竣工验收并备案；
商品房现售验收备案要求
-/
-- 仅核对第七条两项前提及本条增列第一项，其余条件不得据此省略。
def appliesTo_7ee3cbba4920_13 (articleSevenOne articleSevenTwo completionAccepted filed : Bool) : Bool :=
  articleSevenOne && articleSevenTwo && completionAccepted && filed
theorem rule_7ee3cbba4920_13 : appliesTo_7ee3cbba4920_13 true true true true = true ∧ appliesTo_7ee3cbba4920_13 false true true true = false := by decide
example : appliesTo_7ee3cbba4920_13 true true true true = true := by decide
example : appliesTo_7ee3cbba4920_13 false true true true = false := by decide
example : appliesTo_7ee3cbba4920_13 true false true true = false := by decide
example : appliesTo_7ee3cbba4920_13 true true false true = false := by decide
example : appliesTo_7ee3cbba4920_13 true true true false = false := by decide

end LocalLaw.Supplement
