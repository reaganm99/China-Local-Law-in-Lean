import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第十七条（节选）　完善军民科技成果转化协同创新机制，在确保国家秘密安全的前提下，鼓励建立军民共享实验室、试验设施等科研平台，推进重大科技成果军民一体论证、研发和实施。
鼓励科研平台建设的保密前提
-/
-- 只列保密前提下鼓励建设的两种军民共享科研平台，保密状态由外部认定。
def appliesTo_f0cd6d75015f_17 (stateSecretsSecured sharedLaboratory sharedTestFacility : Bool) : Bool :=
  stateSecretsSecured && (sharedLaboratory || sharedTestFacility)
theorem rule_f0cd6d75015f_17 : appliesTo_f0cd6d75015f_17 true false true = true ∧ appliesTo_f0cd6d75015f_17 false false true = false := by decide
example : appliesTo_f0cd6d75015f_17 true false true = true := by decide
example : appliesTo_f0cd6d75015f_17 true true false = true := by decide
example : appliesTo_f0cd6d75015f_17 false false true = false := by decide
example : appliesTo_f0cd6d75015f_17 true false false = false := by decide

end LocalLaw.Supplement
