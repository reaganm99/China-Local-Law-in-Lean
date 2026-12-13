import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817486e57dc
原文节选
第六条（节选）　以常委会组成人员名义参加常委会计划安排以外的检查和视察活动，应当由承办单位以公文的形式报常委会，由常委会常务副主任或者分管副主任审定，重大事项应当经主任会议研究。
计划外检查视察的审定路径
-/
-- 限承办单位以公文报常委会的检查视察，重大事项还须主任会议研究。
def appliesTo_375e6b6ffb18_6 (actingAsMember outsidePlan formalSubmission executiveDeputy responsibleDeputy major directorsDiscussed : Bool) : Bool :=
  actingAsMember && outsidePlan && formalSubmission && (executiveDeputy || responsibleDeputy) && (!major || directorsDiscussed)
theorem rule_375e6b6ffb18_6 : appliesTo_375e6b6ffb18_6 true true true false true false false = true ∧ appliesTo_375e6b6ffb18_6 false true true false true false false = false := by decide
example : appliesTo_375e6b6ffb18_6 true true true false true false false = true := by decide
example : appliesTo_375e6b6ffb18_6 true true true true false false false = true := by decide
example : appliesTo_375e6b6ffb18_6 false true true false true false false = false := by decide
example : appliesTo_375e6b6ffb18_6 true false true false true false false = false := by decide
example : appliesTo_375e6b6ffb18_6 true true false false true false false = false := by decide
example : appliesTo_375e6b6ffb18_6 true true true false false false false = false := by decide
example : appliesTo_375e6b6ffb18_6 true true true false true true false = false := by decide

end LocalLaw.Supplement
