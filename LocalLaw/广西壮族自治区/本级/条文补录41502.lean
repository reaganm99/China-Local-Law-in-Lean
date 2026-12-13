import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第十一条（节选）　主管机关认为按照申请的起止时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线。在决定许可时变更举行集会、游行、示威的时间、地点、路线的，应当在决定许可通知书上注明；在决定许可后变更的，应当及时将《集会游行示威变更通知书》送达其负责人。
许可变更的书面程序
-/
-- 限主管机关按首句合法变更的前提，按互斥时点判断注明或及时送达负责人。
def appliesTo_3bc7113b5e5a_11 (changedAtDecision notedInPermit changedLater noticeTimelyDelivered : Bool) : Bool :=
  (changedAtDecision && notedInPermit) || (changedLater && noticeTimelyDelivered)
theorem rule_3bc7113b5e5a_11 : appliesTo_3bc7113b5e5a_11 false false true true = true ∧ appliesTo_3bc7113b5e5a_11 false true false false = false := by decide
example : appliesTo_3bc7113b5e5a_11 false false true true = true := by decide
example : appliesTo_3bc7113b5e5a_11 true true false false = true := by decide
example : appliesTo_3bc7113b5e5a_11 false true false false = false := by decide
example : appliesTo_3bc7113b5e5a_11 true false false false = false := by decide
example : appliesTo_3bc7113b5e5a_11 false false false true = false := by decide
example : appliesTo_3bc7113b5e5a_11 false false true false = false := by decide

end LocalLaw.Supplement
