import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第十条（节选）　私营企业工会主席、副主席人选与企业所有人有近亲属关系的应当回避。
私营企业工会人选与所有人回避
-/
-- 仅核对主席副主席人选与企业所有人的近亲属关系。
def appliesTo_7c3127bc424e_10 (chairCandidate deputyCandidate closeRelativeOfOwner : Bool) : Bool :=
  (chairCandidate || deputyCandidate) && closeRelativeOfOwner
theorem rule_7c3127bc424e_10 : appliesTo_7c3127bc424e_10 false true true = true ∧ appliesTo_7c3127bc424e_10 false false true = false := by decide
example : appliesTo_7c3127bc424e_10 false true true = true := by decide
example : appliesTo_7c3127bc424e_10 true false true = true := by decide
example : appliesTo_7c3127bc424e_10 false false true = false := by decide
example : appliesTo_7c3127bc424e_10 false true false = false := by decide

end LocalLaw.Supplement
