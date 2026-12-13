import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第十八条（节选）　在集会、游行、示威过程中，遇有不可预料的情况不能按照许可的集会地点或者行进路线进行时，人民警察现场负责人有权改变集会地点、行进路线或者采取其他必要措施。
现场变更的法定条件
-/
-- 仅译有权调整的主体和适用条件。
def appliesTo_3bc7113b5e5a_18 (unforeseeable cannotUseVenue cannotFollowRoute onSitePoliceLead : Bool) : Bool :=
  unforeseeable && (cannotUseVenue || cannotFollowRoute) && onSitePoliceLead
theorem rule_3bc7113b5e5a_18 : appliesTo_3bc7113b5e5a_18 true false true true = true ∧ appliesTo_3bc7113b5e5a_18 false false true true = false := by decide
example : appliesTo_3bc7113b5e5a_18 true false true true = true := by decide
example : appliesTo_3bc7113b5e5a_18 true true false true = true := by decide
example : appliesTo_3bc7113b5e5a_18 false false true true = false := by decide
example : appliesTo_3bc7113b5e5a_18 true false false true = false := by decide
example : appliesTo_3bc7113b5e5a_18 true false true false = false := by decide

end LocalLaw.Supplement
