import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第二十三条（节选）　施工图审查机构对其审查质量负责，各专业的审查人员承担相应的审查责任。
施工图审查质量责任
-/
-- 分别核对机构审查质量和各专业人员的相应责任范围。
def appliesTo_7dc95508f848_23 (reviewBody ownReviewQuality professionalReviewer correspondingReview : Bool) : Bool :=
  (reviewBody && ownReviewQuality) || (professionalReviewer && correspondingReview)
theorem rule_7dc95508f848_23 : appliesTo_7dc95508f848_23 false false true true = true ∧ appliesTo_7dc95508f848_23 false true false false = false := by decide
example : appliesTo_7dc95508f848_23 false false true true = true := by decide
example : appliesTo_7dc95508f848_23 true true false false = true := by decide
example : appliesTo_7dc95508f848_23 false true false false = false := by decide
example : appliesTo_7dc95508f848_23 true false false false = false := by decide
example : appliesTo_7dc95508f848_23 false false false true = false := by decide
example : appliesTo_7dc95508f848_23 false false true false = false := by decide

end LocalLaw.Supplement
