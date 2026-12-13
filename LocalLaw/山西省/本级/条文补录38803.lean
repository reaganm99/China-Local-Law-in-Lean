import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第九条（节选）　私营企业工会主席、副主席人选与企业主有近亲属关系的应当回避。
私营企业工会候选人回避
-/
-- 限私营企业工会主席和副主席人选，与企业主具有近亲属关系。
def appliesTo_8ebf19f43179_9 (chairCandidate deputyCandidate closeRelativeOfOwner : Bool) : Bool :=
  (chairCandidate || deputyCandidate) && closeRelativeOfOwner
theorem rule_8ebf19f43179_9 : appliesTo_8ebf19f43179_9 false true true = true ∧ appliesTo_8ebf19f43179_9 false false true = false := by decide
example : appliesTo_8ebf19f43179_9 false true true = true := by decide
example : appliesTo_8ebf19f43179_9 true false true = true := by decide
example : appliesTo_8ebf19f43179_9 false false true = false := by decide
example : appliesTo_8ebf19f43179_9 false true false = false := by decide

end LocalLaw.Supplement
