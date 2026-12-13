import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第二十四条（节选）　公民在其居住地以外的城市发动、组织当地公民的集会、游行、示威的，公安机关有权予以拘留或者强行遣回原地。
异地组织当地公民活动的分支
-/
-- 仅判断该条明列的适用条件，不推断具体处置。
def appliesTo_3bc7113b5e5a_24 (outsideResidenceCity localParticipants initiated organized listedAssembly : Bool) : Bool :=
  outsideResidenceCity && localParticipants && (initiated || organized) && listedAssembly
theorem rule_3bc7113b5e5a_24 : appliesTo_3bc7113b5e5a_24 true true false true true = true ∧ appliesTo_3bc7113b5e5a_24 false true false true true = false := by decide
example : appliesTo_3bc7113b5e5a_24 true true false true true = true := by decide
example : appliesTo_3bc7113b5e5a_24 true true true false true = true := by decide
example : appliesTo_3bc7113b5e5a_24 false true false true true = false := by decide
example : appliesTo_3bc7113b5e5a_24 true false false true true = false := by decide
example : appliesTo_3bc7113b5e5a_24 true true false false true = false := by decide
example : appliesTo_3bc7113b5e5a_24 true true false true false = false := by decide

end LocalLaw.Supplement
